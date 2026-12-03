//! Directional traffic keys. A receipt from the peer gates the next epoch change.
use crate::primitives::{aead_open, aead_seal, ct_eq, hmac_parts};
use crate::wire::{Error, Key, Result};

const RECORD: u8 = 11;
const RECEIPT: u8 = 12;
pub const RECORD_OVERHEAD: usize = 29;
fn advance(key: &Key) -> Key {
    hmac_parts(key, &[b"PQS1/next-epoch"])
}
fn receipt(key: &Key, epoch: u32) -> [u8; 21] {
    let mut p = [0; 21];
    p[0] = RECEIPT;
    p[1..5].copy_from_slice(&epoch.to_be_bytes());
    let tag = hmac_parts(key, &[b"PQS1/received", &p[..5]]);
    p[5..].copy_from_slice(&tag[..16]);
    p
}
#[derive(Clone, Copy, Default)]
struct Window {
    top: u64,
    bits: u64,
}
impl Window {
    fn insert(self, seq: u64) -> Result<Self> {
        if seq > self.top {
            let d = seq - self.top;
            return Ok(Self {
                top: seq,
                bits: self.bits.checked_shl(d.min(64) as u32).unwrap_or(0) | 1,
            });
        }
        let age = self.top - seq;
        if age >= 64 || self.bits & (1 << age) != 0 {
            return Err(Error::Replay);
        }
        Ok(Self {
            bits: self.bits | (1 << age),
            ..self
        })
    }
}
pub struct Channel {
    tx: Key,
    rx: Key,
    tx_epoch: u32,
    rx_epoch: u32,
    next_sequence: u64,
    window: Window,
    waiting: bool,
    mtu: usize,
}
impl Channel {
    pub(crate) fn new(master: &Key, client: bool, mtu: usize) -> Self {
        let c = hmac_parts(master, &[b"PQS1/c2s"]);
        let s = hmac_parts(master, &[b"PQS1/s2c"]);
        let (tx, rx) = if client { (c, s) } else { (s, c) };
        Self {
            tx,
            rx,
            tx_epoch: 0,
            rx_epoch: 0,
            next_sequence: 0,
            window: Window::default(),
            waiting: false,
            mtu,
        }
    }
    pub(crate) fn lease_eligible(&self) -> Result<()> {
        if self.tx_epoch != 0
            || self.rx_epoch != 0
            || self.next_sequence != 0
            || self.window.bits != 0
        {
            return Err(Error::Epoch);
        }
        Ok(())
    }

    pub(crate) fn into_lease(
        self,
        peer: &crate::wire::Peer,
        generation: u64,
        expires: u64,
        encoding: crate::lease::Encoding,
        client: bool,
    ) -> Result<crate::lease::Lease> {
        self.lease_eligible()?;
        let (c, s) = if client {
            (&self.tx, &self.rx)
        } else {
            (&self.rx, &self.tx)
        };
        let mut root = hmac_parts(c, &[b"PQS1/lease-root", s]);
        let lease = crate::lease::Lease::new(&root, peer, generation, expires, encoding, client);
        crate::primitives::wipe(&mut root);
        Ok(lease)
    }
    pub fn epochs(&self) -> (u32, u32) {
        (self.tx_epoch, self.rx_epoch)
    }
    pub fn ratchet(&mut self) -> Result<()> {
        if self.waiting {
            return Err(Error::Epoch);
        }
        let next = self.tx_epoch.checked_add(1).ok_or(Error::Epoch)?;
        self.tx = advance(&self.tx);
        self.tx_epoch = next;
        self.next_sequence = 0;
        self.waiting = true;
        Ok(())
    }
    pub fn receipt(&self) -> [u8; 21] {
        receipt(&self.rx, self.rx_epoch)
    }
    pub fn acknowledge(&mut self, p: &[u8]) -> Result<()> {
        if !ct_eq(&receipt(&self.tx, self.tx_epoch), p) {
            return Err(Error::Auth);
        }
        self.waiting = false;
        Ok(())
    }
    pub fn seal(&mut self, data: &[u8], out: &mut [u8]) -> Result<usize> {
        let n = data
            .len()
            .checked_add(RECORD_OVERHEAD)
            .ok_or(Error::Capacity)?;
        if n > self.mtu || out.len() < n {
            return Err(Error::Capacity);
        }
        let next = self.next_sequence.checked_add(1).ok_or(Error::Epoch)?;
        let nonce = self.nonce();
        out[0] = RECORD;
        out[1..13].copy_from_slice(&nonce);
        let (aad, rest) = out[..n].split_at_mut(13);
        let (body, tag) = rest.split_at_mut(data.len());
        body.copy_from_slice(data);
        tag.copy_from_slice(&aead_seal(&self.tx, &nonce, aad, body).map_err(|_| Error::Crypto)?);
        self.next_sequence = next;
        Ok(n)
    }
    fn nonce(&self) -> [u8; 12] {
        let mut n = [0; 12];
        n[..4].copy_from_slice(&self.tx_epoch.to_be_bytes());
        n[4..].copy_from_slice(&self.next_sequence.to_be_bytes());
        n
    }
    /// Returns plaintext inside the caller's frame. All changes follow tag verification.
    pub fn open<'a>(&mut self, p: &'a mut [u8]) -> Result<&'a mut [u8]> {
        if p.len() < RECORD_OVERHEAD || p.len() > self.mtu || p[0] != RECORD {
            return Err(Error::Format);
        }
        let epoch = u32::from_be_bytes(p[1..5].try_into().unwrap());
        let seq = u64::from_be_bytes(p[5..13].try_into().unwrap());
        let promoting = epoch != self.rx_epoch;
        if promoting && self.rx_epoch.checked_add(1) != Some(epoch) {
            return Err(Error::Epoch);
        }
        let key = if promoting {
            advance(&self.rx)
        } else {
            self.rx
        };
        let window = if promoting {
            Window::default()
        } else {
            self.window
        };
        let next = window.insert(seq)?;
        let (aad, rest) = p.split_at_mut(13);
        let (body, t) = rest.split_at_mut(rest.len() - 16);
        aead_open(
            &key,
            (&aad[1..]).try_into().unwrap(),
            aad,
            body,
            (&*t).try_into().unwrap(),
        )
        .map_err(|_| Error::Auth)?;
        self.rx = key;
        self.rx_epoch = epoch;
        self.window = next;
        Ok(body)
    }
}

#[cfg(test)]
#[path = "traffic_tests.rs"]
mod tests;

impl Drop for Channel {
    fn drop(&mut self) {
        crate::primitives::wipe(&mut self.tx);
        crate::primitives::wipe(&mut self.rx);
    }
}
