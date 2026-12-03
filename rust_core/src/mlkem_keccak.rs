//! FIPS 202 sponge used by the FIPS 203 hash, PRF and XOF functions.

const ROUND: [u64; 24] = [
    0x0000000000000001,
    0x0000000000008082,
    0x800000000000808a,
    0x8000000080008000,
    0x000000000000808b,
    0x0000000080000001,
    0x8000000080008081,
    0x8000000000008009,
    0x000000000000008a,
    0x0000000000000088,
    0x0000000080008009,
    0x000000008000000a,
    0x000000008000808b,
    0x800000000000008b,
    0x8000000000008089,
    0x8000000000008003,
    0x8000000000008002,
    0x8000000000000080,
    0x000000000000800a,
    0x800000008000000a,
    0x8000000080008081,
    0x8000000000008080,
    0x0000000080000001,
    0x8000000080008008,
];

// Destination lane and rotation for the single rho/pi cycle beginning at lane 1.
const PI: [usize; 24] = [
    10, 7, 11, 17, 18, 3, 5, 16, 8, 21, 24, 4, 15, 23, 19, 13, 12, 2, 20, 14, 22, 9, 6, 1,
];
const RHO: [u32; 24] = [
    1, 3, 6, 10, 15, 21, 28, 36, 45, 55, 2, 14, 27, 41, 56, 8, 25, 43, 62, 18, 39, 61, 20, 44,
];

#[inline(never)]
fn permute(lanes: &mut [u64; 25]) {
    for rc in ROUND {
        let mut parity = [0u64; 5];
        for row in lanes.as_chunks::<5>().0 {
            for x in 0..5 {
                parity[x] ^= row[x];
            }
        }
        for x in 0..5 {
            let d = parity[(x + 4) % 5] ^ parity[(x + 1) % 5].rotate_left(1);
            for y in 0..5 {
                lanes[x + 5 * y] ^= d;
            }
        }
        let mut previous = lanes[1];
        for i in 0..24 {
            previous = core::mem::replace(&mut lanes[PI[i]], previous.rotate_left(RHO[i]));
        }
        for row in lanes.as_chunks_mut::<5>().0 {
            let a0 = row[0];
            let a1 = row[1];
            row[0] ^= !row[1] & row[2];
            row[1] ^= !row[2] & row[3];
            row[2] ^= !row[3] & row[4];
            row[3] ^= !row[4] & a0;
            row[4] ^= !a0 & a1;
        }
        lanes[0] ^= rc;
    }
}

pub(super) struct Sponge {
    lanes: [u64; 25],
    rate: usize,
    offset: usize,
}

impl Sponge {
    pub(super) fn new(rate: usize) -> Self {
        Self {
            lanes: [0; 25],
            rate,
            offset: 0,
        }
    }

    pub(super) fn absorb(&mut self, domain: u8, parts: &[&[u8]]) {
        for part in parts {
            for &byte in *part {
                let off = self.offset;
                self.lanes[off / 8] ^= u64::from(byte) << ((off % 8) * 8);
                self.offset += 1;
                if self.offset == self.rate {
                    permute(&mut self.lanes);
                    self.offset = 0;
                }
            }
        }
        self.lanes[self.offset / 8] ^= u64::from(domain) << (8 * (self.offset % 8));
        self.lanes[(self.rate - 1) / 8] ^= 1 << 63;
        self.offset = self.rate;
    }

    pub(super) fn byte(&mut self) -> u8 {
        if self.offset == self.rate {
            permute(&mut self.lanes);
            self.offset = 0;
        }
        let off = self.offset;
        self.offset += 1;
        (self.lanes[off / 8] >> (8 * (off % 8))) as u8
    }

    fn fill(&mut self, out: &mut [u8]) {
        for b in out {
            *b = self.byte();
        }
    }
}

impl Drop for Sponge {
    fn drop(&mut self) {
        super::clear(&mut self.lanes);
    }
}

pub(super) fn h(input: &[u8]) -> [u8; 32] {
    let mut out = [0; 32];
    let mut sponge = Sponge::new(136);
    sponge.absorb(0x06, &[input]);
    sponge.fill(&mut out);
    out
}

pub(super) fn g(left: &[u8], right: &[u8]) -> [u8; 64] {
    let mut out = [0; 64];
    let mut sponge = Sponge::new(72);
    sponge.absorb(0x06, &[left, right]);
    sponge.fill(&mut out);
    out
}

pub(super) fn rejection_secret(z: &[u8], c: &[u8], out: &mut [u8; 32]) {
    let mut sponge = Sponge::new(136);
    sponge.absorb(0x1f, &[z, c]);
    sponge.fill(out);
}
