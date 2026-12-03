//! Two-slot encrypted journal. The adapter owns exclusive locking, trusted
//! anchor storage and the durability barriers. Slots may be attacker-controlled.
use super::{Lease, Mode, Snapshot, Store, CAPSULE_BYTES};
use crate::{
    primitives::{aead_open, aead_seal, ct_eq, hmac_parts, sha256, sha256_parts},
    wire::{Error, Key, Peer, Result},
};

const TAG: usize = 16;
pub const IMAGE_BYTES: usize = CAPSULE_BYTES + Snapshot::BYTES + TAG;
pub const ANCHOR_BYTES: usize = 115;

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Binding {
    pub peer: Peer,
    pub client: bool,
    pub generation: u64,
}

#[derive(Clone, Copy, PartialEq, Eq)]
pub struct Anchor {
    binding: Binding,
    id: [u8; 16],
    revision: u64,
    digest: Key,
    secret: Key,
    retired: bool,
}

impl Anchor {
    pub fn revision(&self) -> u64 {
        self.revision
    }

    fn slot(&self) -> usize {
        (self.revision & 1) as usize
    }

    /// Use only inside the protected anchor backend.
    pub fn encode(&self) -> [u8; ANCHOR_BYTES] {
        let mut bytes = [0; ANCHOR_BYTES];
        bytes[..51].copy_from_slice(&self.context());
        bytes[51..83].copy_from_slice(&self.digest);
        bytes[83..].copy_from_slice(&self.secret);
        bytes
    }

    fn context(&self) -> [u8; 51] {
        let mut bytes = [0; 51];
        bytes[0] = 1;
        bytes[1] = u8::from(self.binding.client);
        bytes[2] = u8::from(self.retired);
        bytes[3..19].copy_from_slice(&self.binding.peer);
        bytes[19..27].copy_from_slice(&self.binding.generation.to_be_bytes());
        bytes[27..43].copy_from_slice(&self.id);
        bytes[43..51].copy_from_slice(&self.revision.to_be_bytes());
        bytes
    }

    /// Authenticate the protected value and its physical namespace before decoding.
    pub fn decode(bytes: &[u8; ANCHOR_BYTES]) -> Result<Self> {
        if bytes[0] != 1 || bytes[1] > 1 || bytes[2] > 1 {
            return Err(Error::Format);
        }
        Ok(Self {
            binding: Binding {
                client: bytes[1] == 1,
                peer: bytes[3..19].try_into().unwrap(),
                generation: u64::from_be_bytes(bytes[19..27].try_into().unwrap()),
            },
            retired: bytes[2] == 1,
            id: bytes[27..43].try_into().unwrap(),
            revision: u64::from_be_bytes(bytes[43..51].try_into().unwrap()),
            digest: bytes[51..83].try_into().unwrap(),
            secret: bytes[83..].try_into().unwrap(),
        })
    }
}

pub trait SlotIo {
    /// None means positively identified virgin media. After provisioning, missing
    /// or damaged anchors must fail closed. Retirement is permanent.
    fn anchor(&mut self) -> Result<Option<Anchor>>;
    fn read_slot(&mut self, index: usize, output: &mut [u8; IMAGE_BYTES]) -> Result<()>;
    fn write_slot(&mut self, index: usize, image: &[u8; IMAGE_BYTES]) -> Result<()>;
    fn flush_slot(&mut self, index: usize) -> Result<()>;
    /// Compare the full old value and atomically persist the replacement. Only
    /// genesis (None to revision zero) or an exact one-step advance is allowed.
    /// A failed return may follow publication. Old anchors must be unrecoverable.
    fn replace_anchor(&mut self, old: Option<Anchor>, new: Anchor) -> Result<()>;
}

pub trait Medium {
    type Io: SlotIo;
    /// Serialize every handle for this physical namespace across processes and
    /// interrupts, including the entire write/readback/anchor transaction.
    fn with_exclusive<R>(&self, action: impl FnOnce(&mut Self::Io) -> Result<R>) -> Result<R>;
}

pub struct Journal<'a, M> {
    medium: &'a M,
    binding: Binding,
}

impl<'a, M: Medium> Journal<'a, M> {
    pub fn new(medium: &'a M, binding: Binding) -> Self {
        Self { medium, binding }
    }

    /// Provision one lease in a fresh, dedicated physical anchor namespace.
    /// Supply independent wrapping material and a fresh 256-bit journal seed.
    pub fn provision(&self, lease: &mut Lease, wrapping: &Key, seed: &Key, now: u64) -> Result<()> {
        lease.live(now)?;
        if lease.binding() != self.binding {
            return Err(Error::Auth);
        }
        if lease.mode != Mode::New {
            return Err(Error::Phase);
        }
        // An ambiguous failure must never permit fallback to volatile use.
        lease.mode = Mode::Durable;
        self.medium.with_exclusive(|io| {
            if io.anchor()?.is_some() {
                return Err(Error::Replay);
            }
            let capsule = lease.wrap(wrapping)?;
            let anchor = Anchor {
                binding: self.binding,
                id: lease.id,
                revision: 0,
                digest: [0; 32],
                secret: [0; 32],
                retired: false,
            };
            Self::publish(io, None, anchor, seed, &capsule, &lease.initial())
        })
    }

    /// Authenticate the anchor, its selected image, and the exact capsule before
    /// releasing a usable lease. Expired leases can still drain committed events.
    pub fn restore(&self, wrapping: &Key) -> Result<Lease> {
        self.medium.with_exclusive(|io| {
            let (anchor, capsule, _) = self.load_at(io)?;
            let lease = Lease::unwrap(wrapping, &anchor.binding, &anchor.id, &capsule)?;
            if lease.binding() != self.binding || !ct_eq(&lease.id, &anchor.id) {
                return Err(Error::Auth);
            }
            Ok(lease)
        })
    }

    /// Close the namespace permanently after its committed outbox is empty.
    /// Historical slot bytes are encrypted. The adapter must destroy old anchors.
    pub fn retire(&self) -> Result<()> {
        self.medium.with_exclusive(|io| {
            let (old, _, state) = self.load_at(io)?;
            if state.outbox {
                return Err(Error::Busy);
            }
            let retired = Anchor {
                revision: old.revision.checked_add(1).ok_or(Error::Epoch)?,
                digest: [0; 32],
                secret: [0; 32],
                retired: true,
                ..old
            };
            io.replace_anchor(Some(old), retired)
        })
    }

    fn load_at(&self, io: &mut impl SlotIo) -> Result<(Anchor, [u8; CAPSULE_BYTES], Snapshot)> {
        let anchor = io.anchor()?.ok_or(Error::Auth)?;
        if anchor.binding != self.binding || anchor.retired {
            return Err(Error::Auth);
        }
        let mut image = [0; IMAGE_BYTES];
        io.read_slot(anchor.slot(), &mut image)?;
        if !ct_eq(&anchor.digest, &sha256(&image)) {
            return Err(Error::Auth);
        }
        let context = anchor.context();
        let (body, tag) = image.split_at_mut(IMAGE_BYTES - TAG);
        aead_open(
            &anchor.secret,
            &[0; 12],
            &context,
            body,
            (&*tag).try_into().unwrap(),
        )
        .map_err(|_| Error::Auth)?;
        let capsule = body[..CAPSULE_BYTES].try_into().unwrap();
        let state = Snapshot::decode(body[CAPSULE_BYTES..].try_into().unwrap());
        body.fill(0);
        core::hint::black_box(body);
        let state = state?;
        if state.revision != anchor.revision || !ct_eq(&state.id, &anchor.id) {
            return Err(Error::Auth);
        }
        Ok((anchor, capsule, state))
    }

    fn publish(
        io: &mut impl SlotIo,
        old: Option<Anchor>,
        mut next: Anchor,
        parent: &Key,
        capsule: &[u8; CAPSULE_BYTES],
        state: &Snapshot,
    ) -> Result<()> {
        let context = next.context();
        let mut image = [0; IMAGE_BYTES];
        let (body, tag) = image.split_at_mut(IMAGE_BYTES - TAG);
        body[..CAPSULE_BYTES].copy_from_slice(capsule);
        body[CAPSULE_BYTES..].copy_from_slice(&state.encode());
        // Distinct speculative plaintexts at one revision use distinct keys.
        let hash = sha256_parts(&[body]);
        next.secret = hmac_parts(parent, &[b"PQS1/journal/slot/v1", &context, &hash]);
        tag.copy_from_slice(
            &aead_seal(&next.secret, &[0; 12], &context, body).map_err(|_| Error::Crypto)?,
        );
        next.digest = sha256(&image);
        let index = next.slot();
        io.write_slot(index, &image)?;
        io.flush_slot(index)?;
        let mut checked = [0; IMAGE_BYTES];
        io.read_slot(index, &mut checked)?;
        if !ct_eq(&image, &checked) {
            return Err(Error::Auth);
        }
        io.replace_anchor(old, next)
    }
}

impl<M: Medium> super::private::Sealed for Journal<'_, M> {
    fn durable(&self) -> bool {
        true
    }
}
impl<M: Medium> Store for Journal<'_, M> {
    fn load(&mut self) -> Result<Snapshot> {
        self.medium.with_exclusive(|io| Ok(self.load_at(io)?.2))
    }

    fn commit(&mut self, expected: u64, new: &Snapshot) -> Result<()> {
        self.medium.with_exclusive(|io| {
            let (old, capsule, _) = self.load_at(io)?;
            if expected != old.revision
                || expected.checked_add(1) != Some(new.revision)
                || !ct_eq(&new.id, &old.id)
            {
                return Err(Error::Replay);
            }
            let next = Anchor {
                revision: new.revision,
                ..old
            };
            Self::publish(io, Some(old), next, &old.secret, &capsule, new)
        })
    }
}

#[cfg(test)]
mod tests;
