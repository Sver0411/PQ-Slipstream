//! Receipt-gated compact telemetry with commit-before-send and a persistent outbox.
use crate::{
    primitives::{aead_open, aead_seal, ct_eq, hmac_parts, sha256},
    wire::{Error, Key, Peer, Result},
};

pub const QUOTA: u8 = 32;
pub const SAMPLE: usize = 12;
pub const MAX_REPORT: usize = 45;
pub const MAX_RECEIPT: usize = 33;
pub mod journal;

pub const CAPSULE_BYTES: usize = 126;

#[derive(Clone, Copy)]
pub enum Encoding {
    Compact = 1,
    Wide = 2,
}

/// Compare and replace the entire durable image atomically. A successful return
/// means the replacement is durable. Reads and CAS are serialized by the backend.
/// A deployment must keep the lease key and its revision anchor protected.
mod private {
    pub trait Sealed {
        fn durable(&self) -> bool;
    }
}

pub trait Store: private::Sealed {
    fn load(&mut self) -> Result<Snapshot>;
    fn commit(&mut self, expected: u64, new: &Snapshot) -> Result<()>;
}

/// In-memory lease state for one uninterrupted process. Create it once with
/// fresh handshake keys. Persist and recover leases through the encrypted journal.
pub struct VolatileStore(Snapshot);

impl VolatileStore {
    pub fn new(lease: &mut Lease) -> Result<Self> {
        if lease.mode != Mode::New {
            return Err(Error::Phase);
        }
        lease.mode = Mode::Volatile;
        Ok(Self(lease.initial()))
    }
}

impl private::Sealed for VolatileStore {
    fn durable(&self) -> bool {
        false
    }
}
impl Store for VolatileStore {
    fn load(&mut self) -> Result<Snapshot> {
        Ok(self.0)
    }

    fn commit(&mut self, expected: u64, new: &Snapshot) -> Result<()> {
        if expected != self.0.revision
            || expected.checked_add(1) != Some(new.revision)
            || !ct_eq(&new.id, &self.0.id)
        {
            return Err(Error::Replay);
        }
        self.0 = *new;
        Ok(())
    }
}

#[derive(Clone, Copy)]
pub struct Snapshot {
    id: [u8; 16],
    revision: u64,
    next: u8,
    pending: bool,
    outbox: bool,
    report: [u8; MAX_REPORT],
    digest: Key,
    sample: [u8; SAMPLE],
}

impl Snapshot {
    pub const BYTES: usize = 116;

    pub fn revision(&self) -> u64 {
        self.revision
    }

    fn encode(&self) -> [u8; Self::BYTES] {
        let mut out = [0; Self::BYTES];
        out[..16].copy_from_slice(&self.id);
        out[16..24].copy_from_slice(&self.revision.to_be_bytes());
        out[24..27].copy_from_slice(&[self.next, u8::from(self.pending), u8::from(self.outbox)]);
        out[27..72].copy_from_slice(&self.report);
        out[72..104].copy_from_slice(&self.digest);
        out[104..].copy_from_slice(&self.sample);
        out
    }

    /// A storage backend must authenticate the image before using this parser.
    fn decode(data: &[u8; Self::BYTES]) -> Result<Self> {
        if data[24] > QUOTA || data[25] > 1 || data[26] > 1 {
            return Err(Error::Format);
        }
        Ok(Self {
            id: data[..16].try_into().unwrap(),
            revision: u64::from_be_bytes(data[16..24].try_into().unwrap()),
            next: data[24],
            pending: data[25] != 0,
            outbox: data[26] != 0,
            report: data[27..72].try_into().unwrap(),
            digest: data[72..104].try_into().unwrap(),
            sample: data[104..].try_into().unwrap(),
        })
    }

    fn publish(&mut self, store: &mut impl Store) -> Result<()> {
        let old = self.revision;
        self.revision = old.checked_add(1).ok_or(Error::Epoch)?;
        store.commit(old, self)
    }
}

#[derive(PartialEq, Eq)]
enum Mode {
    New,
    Volatile,
    Durable,
}

pub struct Lease {
    mode: Mode,
    peer: Peer,
    enc: Key,
    ack: Key,
    id: [u8; 16],
    generation: u64,
    expires: u64,
    client: bool,
    encoding: Encoding,
}

#[derive(Debug, PartialEq, Eq)]
pub struct Event {
    /// Unique within the namespace of the authenticated lease.
    pub id: [u8; 16],
    pub sample: [u8; SAMPLE],
}

impl Lease {
    pub(crate) fn new(
        root: &Key,
        peer: &Peer,
        generation: u64,
        expires: u64,
        encoding: Encoding,
        client: bool,
    ) -> Self {
        let mut context = hmac_parts(
            root,
            &[
                b"PQS1/lease",
                peer,
                &generation.to_be_bytes(),
                &expires.to_be_bytes(),
                &[encoding as u8],
            ],
        );
        let role = [u8::from(client)];
        let id = hmac_parts(&context, &[b"PQS1/lease-store", &role])[..16]
            .try_into()
            .unwrap();
        let lease = Self {
            mode: Mode::New,
            peer: *peer,
            enc: hmac_parts(&context, &[b"PQS1/lease/report/c2s"]),
            ack: hmac_parts(&context, &[b"PQS1/lease/receipt/s2c"]),
            id,
            generation,
            expires,
            client,
            encoding,
        };
        crate::primitives::wipe(&mut context);
        lease
    }

    fn capsule_aad(peer: &Peer) -> [u8; 34] {
        let mut aad = [0; 34];
        aad[..18].copy_from_slice(b"PQS1/lease/capsule");
        aad[18..].copy_from_slice(peer);
        aad
    }

    pub fn binding(&self) -> journal::Binding {
        journal::Binding {
            peer: self.peer,
            client: self.client,
            generation: self.generation,
        }
    }

    fn capsule_key(key: &Key, binding: &journal::Binding, id: &[u8; 16]) -> Key {
        hmac_parts(
            key,
            &[
                b"PQS1/capsule/key/v1",
                &binding.peer,
                &[u8::from(binding.client)],
                &binding.generation.to_be_bytes(),
                id,
            ],
        )
    }

    // A lease-specific key makes the fixed nonce unique across distinct lease
    // identities. Retrying the same provision seals the identical capsule.
    fn wrap(&self, wrapping: &Key) -> Result<[u8; CAPSULE_BYTES]> {
        let mut key = Self::capsule_key(wrapping, &self.binding(), &self.id);
        let nonce = &[0; 12];
        let mut capsule = [0; CAPSULE_BYTES];
        capsule[..12].copy_from_slice(nonce);
        let (body, tag) = capsule[12..].split_at_mut(98);
        body[..32].copy_from_slice(&self.enc);
        body[32..64].copy_from_slice(&self.ack);
        body[64..80].copy_from_slice(&self.id);
        body[80..88].copy_from_slice(&self.generation.to_be_bytes());
        body[88..96].copy_from_slice(&self.expires.to_be_bytes());
        body[96] = self.encoding as u8;
        body[97] = u8::from(self.client);
        let result = aead_seal(&key, nonce, &Self::capsule_aad(&self.peer), body);
        crate::primitives::wipe(&mut key);
        tag.copy_from_slice(&result.map_err(|_| Error::Crypto)?);
        Ok(capsule)
    }

    fn unwrap(
        wrapping: &Key,
        binding: &journal::Binding,
        id: &[u8; 16],
        capsule: &[u8; CAPSULE_BYTES],
    ) -> Result<Self> {
        if capsule[..12] != [0; 12] {
            return Err(Error::Format);
        }
        let mut key = Self::capsule_key(wrapping, binding, id);
        let mut body: [u8; 98] = capsule[12..110].try_into().unwrap();
        let opened = aead_open(
            &key,
            capsule[..12].try_into().unwrap(),
            &Self::capsule_aad(&binding.peer),
            &mut body,
            capsule[110..].try_into().unwrap(),
        );
        crate::primitives::wipe(&mut key);
        opened.map_err(|_| Error::Auth)?;
        let encoding = match body[96] {
            1 => Encoding::Compact,
            2 => Encoding::Wide,
            _ => {
                crate::primitives::wipe(&mut body);
                return Err(Error::Format);
            }
        };
        if body[97] > 1 {
            crate::primitives::wipe(&mut body);
            return Err(Error::Format);
        }
        let lease = Self {
            mode: Mode::Durable,
            peer: binding.peer,
            enc: body[..32].try_into().unwrap(),
            ack: body[32..64].try_into().unwrap(),
            id: body[64..80].try_into().unwrap(),
            generation: u64::from_be_bytes(body[80..88].try_into().unwrap()),
            expires: u64::from_be_bytes(body[88..96].try_into().unwrap()),
            encoding,
            client: body[97] == 1,
        };
        body.fill(0);
        core::hint::black_box(&body);
        Ok(lease)
    }

    /// Tie the protected revision anchor to this role's authenticated lease.
    pub fn storage_id(&self) -> [u8; 16] {
        self.id
    }

    fn initial(&self) -> Snapshot {
        Snapshot {
            id: self.id,
            revision: 0,
            next: 0,
            pending: false,
            outbox: false,
            report: [0; MAX_REPORT],
            digest: [0; 32],
            sample: [0; SAMPLE],
        }
    }

    fn load(&self, store: &mut impl Store, client: bool) -> Result<Snapshot> {
        if self.client != client
            || self.mode == Mode::New
            || store.durable() != (self.mode == Mode::Durable)
        {
            return Err(Error::Phase);
        }
        let state = store.load()?;
        if !ct_eq(&state.id, &self.id) {
            return Err(Error::Auth);
        }
        Ok(state)
    }

    fn live(&self, now: u64) -> Result<()> {
        if now >= self.expires {
            return Err(Error::Epoch);
        }
        Ok(())
    }

    fn header(&self, receipt: bool, seq: u8, out: &mut [u8]) -> usize {
        match self.encoding {
            Encoding::Compact => {
                out[0] = if receipt { 0xa0 } else { 0x80 } | seq;
                1
            }
            Encoding::Wide => {
                out[0] = if receipt { 0x54 } else { 0x53 };
                out[1..9].copy_from_slice(&self.generation.to_be_bytes());
                out[9..17].copy_from_slice(&u64::from(seq).to_be_bytes());
                17
            }
        }
    }

    fn header_len(&self) -> usize {
        match self.encoding {
            Encoding::Compact => 1,
            Encoding::Wide => 17,
        }
    }

    fn nonce(seq: u8) -> [u8; 12] {
        let mut nonce = [0; 12];
        nonce[11] = seq;
        nonce
    }

    /// If a receipt is pending, resend the exact committed bytes and defer the
    /// new sample. The boolean indicates whether this call staged the sample.
    pub fn report(
        &self,
        store: &mut impl Store,
        now: u64,
        sample: &[u8; SAMPLE],
        out: &mut [u8; MAX_REPORT],
    ) -> Result<(usize, bool)> {
        self.live(now)?;
        let mut state = self.load(store, true)?;
        if state.next >= QUOTA {
            return Err(Error::Epoch);
        }
        let header = self.header_len();
        let n = header + SAMPLE + 16;
        let staging = !state.pending;
        if staging {
            self.header(false, state.next, &mut state.report);
            let (aad, tail) = state.report[..n].split_at_mut(header);
            let (body, tag) = tail.split_at_mut(SAMPLE);
            body.copy_from_slice(sample);
            tag.copy_from_slice(
                &aead_seal(&self.enc, &Self::nonce(state.next), aad, body)
                    .map_err(|_| Error::Crypto)?,
            );
            state.pending = true;
            state.publish(store)?;
        }
        out[..n].copy_from_slice(&state.report[..n]);
        Ok((n, staging))
    }

    fn receipt(&self, seq: u8, digest: &Key, out: &mut [u8; MAX_RECEIPT]) -> usize {
        let h = self.header(true, seq, out);
        let tag = hmac_parts(&self.ack, &[b"PQS1/lease/received", &out[..h], digest]);
        out[h..h + 16].copy_from_slice(&tag[..16]);
        h + 16
    }

    pub fn receive(
        &self,
        store: &mut impl Store,
        now: u64,
        report: &[u8],
        out: &mut [u8; MAX_RECEIPT],
    ) -> Result<usize> {
        self.live(now)?;
        let mut state = self.load(store, false)?;
        let h = self.header_len();
        if report.len() != h + SAMPLE + 16 {
            return Err(Error::Format);
        }
        let digest = sha256(report);
        if state.next > 0 && ct_eq(&digest, &state.digest) {
            return Ok(self.receipt(state.next - 1, &digest, out));
        }
        if state.outbox {
            return Err(Error::Busy);
        }
        if state.next >= QUOTA {
            return Err(Error::Epoch);
        }
        let mut header = [0; 17];
        self.header(false, state.next, &mut header);
        if !ct_eq(&header[..h], &report[..h]) {
            return Err(Error::Replay);
        }
        state.sample.copy_from_slice(&report[h..h + SAMPLE]);
        aead_open(
            &self.enc,
            &Self::nonce(state.next),
            &report[..h],
            &mut state.sample,
            report[h + SAMPLE..].try_into().unwrap(),
        )
        .map_err(|_| Error::Auth)?;
        state.outbox = true;
        state.digest = digest;
        let seq = state.next;
        state.next += 1;
        state.publish(store)?;
        Ok(self.receipt(seq, &digest, out))
    }

    pub fn acknowledge(&self, store: &mut impl Store, now: u64, packet: &[u8]) -> Result<()> {
        self.live(now)?;
        let mut state = self.load(store, true)?;
        if !state.pending {
            return Err(Error::Phase);
        }
        let mut expected = [0; MAX_RECEIPT];
        let n = self.receipt(
            state.next,
            &sha256(&state.report[..self.header_len() + SAMPLE + 16]),
            &mut expected,
        );
        if !ct_eq(&expected[..n], packet) {
            return Err(Error::Auth);
        }
        state.pending = false;
        state.report.fill(0);
        state.next += 1;
        state.publish(store)
    }

    /// Drain even after wire expiry. The external sink must deduplicate by id,
    /// because a crash between its commit and ours can repeat presentation.
    pub fn event(&self, store: &mut impl Store) -> Result<Option<Event>> {
        let state = self.load(store, false)?;
        Ok(state.outbox.then(|| self.event_for(&state)))
    }

    fn event_for(&self, state: &Snapshot) -> Event {
        let digest = hmac_parts(&self.ack, &[b"PQS1/lease/outbox", &[state.next]]);
        Event {
            id: digest[..16].try_into().unwrap(),
            sample: state.sample,
        }
    }

    pub fn delivered(&self, store: &mut impl Store, id: &[u8; 16]) -> Result<()> {
        let mut state = self.load(store, false)?;
        if !state.outbox || !ct_eq(&self.event_for(&state).id, id) {
            return Err(Error::Replay);
        }
        state.outbox = false;
        state.sample.fill(0);
        state.publish(store)
    }
}

impl Drop for Lease {
    fn drop(&mut self) {
        crate::primitives::wipe(&mut self.enc);
        crate::primitives::wipe(&mut self.ack);
    }
}
