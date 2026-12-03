//! Canonical wire encoding, address validation and authenticated selective reassembly.
use crate::primitives::{ct_eq, hmac_parts, sha256_parts};

pub const VERSION: u8 = 1;
pub const SUITE: u8 = 1;
pub const HELLO: u8 = 1;
pub const RETRY: u8 = 2;
pub const OPEN: u8 = 3;
pub const READY: u8 = 4;
pub const OFFER: u8 = 5;
pub const REPLY: u8 = 6;
pub const FINISH: u8 = 7;
pub const DONE: u8 = 8;
pub const OFFER_ACK: u8 = 9;
pub const REPLY_ACK: u8 = 10;
pub const OFFER_RANK: u8 = 13;
pub const REPLY_RANK: u8 = 14;
pub const TURN: u8 = 15;
pub const TURN_ACK: u8 = 16;
pub const OFFER_COMPLETE: u8 = 17;
pub const REPLY_COMPLETE: u8 = 18;
pub const FIRST_REPAIR: u8 = 32;
pub const REPAIR_ROWS: u8 = 64;
pub const OVERHEAD: usize = 37;
pub const PARITY: u8 = 255;
pub const OFFER_LEN: usize = 832;
pub const REPLY_LEN: usize = 816;
pub type Key = [u8; 32];
pub type Peer = [u8; 16];
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Error {
    Format,
    Auth,
    Puzzle,
    Busy,
    Phase,
    Replay,
    Epoch,
    Capacity,
    Crypto,
}
pub type Result<T> = core::result::Result<T, Error>;

#[derive(Clone, Copy, PartialEq, Eq)]
pub struct Route {
    code: u8,
    nonce: [u8; 16],
}
impl Route {
    pub fn new(mtu: usize, nonce: [u8; 16]) -> Result<Self> {
        let code = match mtu {
            64 => 0,
            128 => 1,
            256 => 2,
            _ => return Err(Error::Format),
        };
        Ok(Self { code, nonce })
    }
    pub fn mtu(&self) -> usize {
        64 << self.code
    }
    pub fn count(&self, length: usize) -> usize {
        length.div_ceil(self.mtu() - OVERHEAD)
    }
    pub fn header(&self, kind: u8) -> [u8; 20] {
        let mut h = [0; 20];
        h[..4].copy_from_slice(&[kind, VERSION, SUITE, self.code]);
        h[4..].copy_from_slice(&self.nonce);
        h
    }
    fn parse(kind: u8, p: &[u8]) -> Result<Self> {
        if p.len() < 20 || p[0] != kind || p[1] != VERSION || p[2] != SUITE || p[3] > 2 {
            return Err(Error::Format);
        }
        Ok(Self {
            code: p[3],
            nonce: p[4..20].try_into().unwrap(),
        })
    }
    pub fn hello(&self) -> [u8; 64] {
        let mut p = [0; 64];
        p[..20].copy_from_slice(&self.header(HELLO));
        p
    }
}

const COOKIE_DOMAIN: &[u8] = b"PQS1/source-cookie";
fn cookie(key: &Key, peer: &Peer, retry: &[u8]) -> Key {
    hmac_parts(key, &[COOKIE_DOMAIN, peer, retry])
}
fn puzzle(token: &[u8], bits: u8, solution: &[u8]) -> bool {
    if bits == 0 {
        return true;
    }
    let hash = sha256_parts(&[b"PQS1/work", token, solution]);
    u16::from_be_bytes([hash[0], hash[1]]).leading_zeros() >= u32::from(bits)
}
/// The caller supplies a trusted monotonic time bucket and rotates the cookie key on reboot.
pub struct Guard {
    key: Key,
    bucket: u32,
    requests: u16,
    puzzles: bool,
}
impl Guard {
    pub const fn new(key: Key) -> Self {
        Self {
            key,
            bucket: 0,
            requests: 0,
            puzzles: false,
        }
    }
    /// Experimental load-tier control. The normal profile has no client puzzles.
    pub const fn with_puzzles(key: Key) -> Self {
        Self {
            key,
            bucket: 0,
            requests: 0,
            puzzles: true,
        }
    }
    pub fn challenge(&mut self, peer: &Peer, now: u32, hello: &[u8]) -> Result<[u8; 41]> {
        if hello.len() != 64 || hello[20..].iter().any(|&b| b != 0) {
            return Err(Error::Format);
        }
        let route = Route::parse(HELLO, hello)?;
        if now < self.bucket {
            return Err(Error::Epoch);
        }
        if now != self.bucket {
            self.bucket = now;
            self.requests = 0;
        }
        let bits = match self.requests {
            0..=31 => 0,
            32..=127 => 4,
            128..=511 => 8,
            _ => 12,
        };
        self.requests = self.requests.saturating_add(1);
        let mut retry = [0; 41];
        retry[..20].copy_from_slice(&route.header(RETRY));
        retry[20..24].copy_from_slice(&now.to_be_bytes());
        retry[24] = if self.puzzles { bits } else { 0 };
        let mac = cookie(&self.key, peer, &retry[..25]);
        retry[25..].copy_from_slice(&mac[..16]);
        Ok(retry)
    }
    pub fn verify(&self, peer: &Peer, now: u32, psk: &Key, open: &[u8]) -> Result<Admission> {
        if open.len() != 61 {
            return Err(Error::Format);
        }
        let route = Route::parse(OPEN, open)?;
        let issued = u32::from_be_bytes(open[20..24].try_into().unwrap());
        if now < self.bucket || issued != now || !matches!(open[24], 0 | 4 | 8 | 12) {
            return Err(Error::Epoch);
        }
        let mut prefix = [0; 25];
        prefix.copy_from_slice(&open[..25]);
        prefix[0] = RETRY;
        let mac = cookie(&self.key, peer, &prefix);
        if !ct_eq(&mac[..16], &open[25..41]) {
            return Err(Error::Auth);
        }
        if (open[24] == 0 && open[41..45] != [0; 4])
            || !puzzle(&open[25..41], open[24], &open[41..45])
        {
            return Err(Error::Puzzle);
        }
        let auth = hmac_parts(psk, &[b"PQS1/admit", &open[..45]]);
        if !ct_eq(&auth[..16], &open[45..]) {
            return Err(Error::Auth);
        }
        Ok(Admission::derive(route, psk, open))
    }
}
impl Drop for Guard {
    fn drop(&mut self) {
        crate::primitives::wipe(&mut self.key);
    }
}

/// Only an authenticated OPEN, or its PSK-holding creator, obtains a fragment context.
pub struct Admission {
    pub route: Route,
    pub(crate) key: Key,
    pub(crate) id: Key,
}
impl Admission {
    pub(crate) fn erase_key(&mut self) {
        crate::primitives::wipe(&mut self.key);
    }

    fn derive(route: Route, psk: &Key, open: &[u8]) -> Self {
        let id = sha256_parts(&[b"PQS1/open", open]);
        Self {
            route,
            id,
            key: hmac_parts(psk, &[b"PQS1/fragments", &id]),
        }
    }
    pub(crate) fn validate_retry(route: Route, retry: &[u8], puzzles: bool) -> Result<()> {
        if retry.len() != 41
            || Route::parse(RETRY, retry)? != route
            || !matches!(retry[24], 0 | 4 | 8 | 12)
            || (!puzzles && retry[24] != 0)
        {
            return Err(Error::Format);
        }
        Ok(())
    }

    pub fn make_open(
        route: Route,
        psk: &Key,
        retry: &[u8],
        solution: u32,
    ) -> Result<([u8; 61], Self)> {
        Self::validate_retry(route, retry, true)?;
        if retry[24] == 0 && solution != 0 {
            return Err(Error::Format);
        }
        let s = solution.to_be_bytes();
        if !puzzle(&retry[25..], retry[24], &s) {
            return Err(Error::Puzzle);
        }
        let mut p = [0; 61];
        p[..41].copy_from_slice(retry);
        p[0] = OPEN;
        p[41..45].copy_from_slice(&s);
        let auth = hmac_parts(psk, &[b"PQS1/admit", &p[..45]]);
        p[45..].copy_from_slice(&auth[..16]);
        Ok((p, Self::derive(route, psk, &p)))
    }
    pub fn control(&self, kind: u8, data: &[u8], out: &mut [u8]) -> Result<usize> {
        let n = 20 + data.len() + 16;
        if n > self.route.mtu() || out.len() < n {
            return Err(Error::Capacity);
        }
        out[..20].copy_from_slice(&self.route.header(kind));
        out[20..n - 16].copy_from_slice(data);
        let tag = hmac_parts(&self.key, &[&out[..n - 16]]);
        out[n - 16..n].copy_from_slice(&tag[..16]);
        Ok(n)
    }
    pub fn check<'a>(&self, kind: u8, p: &'a [u8]) -> Result<&'a [u8]> {
        if p.len() < 36 || p.len() > self.route.mtu() || Route::parse(kind, p)? != self.route {
            return Err(Error::Format);
        }
        let (body, tag) = p.split_at(p.len() - 16);
        if !ct_eq(&hmac_parts(&self.key, &[body])[..16], tag) {
            return Err(Error::Auth);
        }
        Ok(&body[20..])
    }
    pub fn fragment(&self, kind: u8, body: &[u8], index: u8, out: &mut [u8]) -> Result<usize> {
        let cap = self.route.mtu() - OVERHEAD;
        if !matches!((kind, body.len()), (OFFER, OFFER_LEN) | (REPLY, REPLY_LEN)) {
            return Err(Error::Format);
        }
        let count = self.route.count(body.len());
        let mut mask = self.coefficients(kind, index, count)?;
        let len = if usize::from(index) < count {
            cap.min(body.len() - usize::from(index) * cap)
        } else {
            cap
        };
        let n = OVERHEAD + len;
        if out.len() < n {
            return Err(Error::Capacity);
        }
        out[..20].copy_from_slice(&self.route.header(kind));
        out[20] = index;
        let encoded = &mut out[21..21 + len];
        encoded.fill(0);
        while mask != 0 {
            let start = mask.trailing_zeros() as usize * cap;
            let end = (start + cap).min(body.len());
            for (dst, src) in encoded.iter_mut().zip(&body[start..end]) {
                *dst ^= src;
            }
            mask &= mask - 1;
        }
        let tag = hmac_parts(&self.key, &[&out[..n - 16]]);
        out[n - 16..n].copy_from_slice(&tag[..16]);
        Ok(n)
    }
    fn coefficients(&self, kind: u8, index: u8, count: usize) -> Result<u32> {
        let full = (1u32 << count) - 1;
        match index {
            i if usize::from(i) < count => Ok(1 << i),
            PARITY => Ok(full),
            i if (FIRST_REPAIR..FIRST_REPAIR + REPAIR_ROWS).contains(&i) => {
                let digest = sha256_parts(&[b"PQS1/repair", &self.id, &[kind, 0, i]]);
                let mask = u32::from_be_bytes(digest[..4].try_into().unwrap()) & full;
                Ok(if mask == 0 {
                    1 << (usize::from(i) % count)
                } else {
                    mask
                })
            }
            _ => Err(Error::Format),
        }
    }
}

// Each pivot row occupies its final position in the object buffer. Only the
// short last row needs supplemental padding; the maximum is 78 bytes.
pub struct Assembly {
    masks: [u32; 31],
    pivots: u32,
    systematic: u32,
    padding: [u8; 78],
}
impl Default for Assembly {
    fn default() -> Self {
        Self::new()
    }
}
impl Assembly {
    pub const fn new() -> Self {
        Self {
            masks: [0; 31],
            pivots: 0,
            systematic: 0,
            padding: [0; 78],
        }
    }
    pub fn bits(&self) -> u32 {
        self.systematic
    }
    pub(crate) fn missing(&self, count: usize) -> u32 {
        ((1u32 << count) - 1) ^ self.pivots
    }
    pub(crate) fn accept(
        &mut self,
        a: &Admission,
        kind: u8,
        frame: &[u8],
        body: &mut [u8],
    ) -> Result<bool> {
        let data = a.check(kind, frame)?;
        let (&index, chunk) = data.split_first().ok_or(Error::Format)?;
        let cap = a.route.mtu() - OVERHEAD;
        let count = a.route.count(body.len());
        let mut mask = a.coefficients(kind, index, count)?;
        let systematic = usize::from(index) < count;
        let length = if systematic {
            cap.min(body.len() - usize::from(index) * cap)
        } else {
            cap
        };
        if chunk.len() != length {
            return Err(Error::Format);
        }
        if self.missing(count) == 0 {
            return Ok(true);
        }
        let mut row = [0; 219];
        row[..length].copy_from_slice(chunk);
        while mask != 0 {
            let pivot = mask.trailing_zeros() as usize;
            let start = pivot * cap;
            let end = (start + cap).min(body.len());
            let width = end - start;
            if self.masks[pivot] == 0 {
                if row[width..cap].iter().any(|&byte| byte != 0) {
                    return Err(Error::Format);
                }
                body[start..end].copy_from_slice(&row[..width]);
                self.padding[..cap - width].copy_from_slice(&row[width..cap]);
                self.masks[pivot] = mask;
                self.pivots |= 1 << pivot;
                break;
            }
            mask ^= self.masks[pivot];
            for (dst, src) in row[..cap]
                .iter_mut()
                .zip(body[start..end].iter().chain(&self.padding[..cap - width]))
            {
                *dst ^= src;
            }
        }
        if mask == 0 && row[..cap].iter().any(|&byte| byte != 0) {
            return Err(Error::Format);
        }
        if systematic {
            self.systematic |= 1 << index;
        }
        if self.missing(count) != 0 {
            return Ok(false);
        }
        for pivot in (0..count).rev() {
            let start = pivot * cap;
            let end = (start + cap).min(body.len());
            let (left, right) = body.split_at_mut(end);
            let mut upper = self.masks[pivot] & !(1 << pivot);
            while upper != 0 {
                let column = upper.trailing_zeros() as usize;
                let offset = column * cap - end;
                for (dst, src) in left[start..]
                    .iter_mut()
                    .zip(&right[offset..][..cap.min(right.len() - offset)])
                {
                    *dst ^= src;
                }
                upper &= upper - 1;
            }
        }
        self.systematic = self.pivots;
        Ok(true)
    }
}

#[cfg(test)]
#[path = "wire_tests.rs"]
mod tests;

impl Drop for Admission {
    fn drop(&mut self) {
        self.erase_key();
    }
}
