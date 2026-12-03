use super::{ct_eq, CryptoError};

// Radix 2^51, little endian. Frame all reductions with public iteration counts.
const MASK: u64 = (1 << 51) - 1;
#[derive(Clone, Copy)]
struct Field([u64; 5]);

impl Field {
    const ONE: Self = Self([1, 0, 0, 0, 0]);
    const ZERO: Self = Self([0; 5]);

    fn decode(s: &[u8; 32]) -> Self {
        let load = |offset: usize| u64::from_le_bytes(s[offset..offset + 8].try_into().unwrap());
        Self([
            load(0) & MASK,
            (load(6) >> 3) & MASK,
            (load(12) >> 6) & MASK,
            (load(19) >> 1) & MASK,
            (load(24) >> 12) & MASK,
        ])
    }

    fn encode(self) -> [u8; 32] {
        // Adding 19 overflows 255 bits iff the normalized value is >= p.
        let mut reduced = [0; 5];
        let mut carry = 19;
        for (r, v) in reduced.iter_mut().zip(self.0) {
            let x = v + carry;
            *r = x & MASK;
            carry = x >> 51;
        }
        let use_reduced = core::hint::black_box(0u64.wrapping_sub(carry));
        let mut out = [0; 32];
        let mut acc = 0u64;
        let mut bits = 0;
        let mut pos = 0;
        for (v, r) in self.0.into_iter().zip(reduced) {
            let limb = v ^ (use_reduced & (r ^ v));
            acc |= limb << bits;
            bits += 51;
            while bits >= 8 {
                out[pos] = acc as u8;
                pos += 1;
                acc >>= 8;
                bits -= 8;
            }
        }
        out[31] = acc as u8;
        out
    }

    fn carry(mut h: [u128; 5]) -> Self {
        // Even for multiplication, initial coefficients are below 2^109.
        // A full carry folds 2^255 back to 19. The next pass normalizes
        // that term; one final pass handles its possible single overflow.
        for _ in 0..3 {
            for i in 0..4 {
                h[i + 1] += h[i] >> 51;
                h[i] &= MASK as u128;
            }
            h[0] += 19 * (h[4] >> 51);
            h[4] &= MASK as u128;
        }
        Self(h.map(|v| v as u64))
    }

    fn add(self, rhs: Self) -> Self {
        Self::carry(core::array::from_fn(|i| (self.0[i] + rhs.0[i]) as u128))
    }

    fn sub(self, rhs: Self) -> Self {
        // Add 2p before subtraction so every coefficient is nonnegative.
        const TWO_P: [u64; 5] = [2 * (MASK - 18), 2 * MASK, 2 * MASK, 2 * MASK, 2 * MASK];
        Self::carry(core::array::from_fn(|i| {
            (TWO_P[i] + self.0[i] - rhs.0[i]) as u128
        }))
    }

    fn mul(self, rhs: Self) -> Self {
        let [a, b, c, d, e] = self.0.map(u128::from);
        let [f, g, h, i, j] = rhs.0.map(u128::from);
        Self::carry([
            a * f + 19 * (b * j + c * i + d * h + e * g),
            a * g + b * f + 19 * (c * j + d * i + e * h),
            a * h + b * g + c * f + 19 * (d * j + e * i),
            a * i + b * h + c * g + d * f + 19 * e * j,
            a * j + b * i + c * h + d * g + e * f,
        ])
    }

    fn square(self) -> Self {
        self.mul(self)
    }

    fn square_n(mut self, n: usize) -> Self {
        for _ in 0..n {
            self = self.square();
        }
        self
    }

    fn invert(self) -> Self {
        // Fermat inversion: build x^(2^k-1) via a fixed addition chain.
        let z2 = self.square();
        let z9 = z2.square_n(2).mul(self);
        let z11 = z9.mul(z2);
        let five = z11.square().mul(z9);
        let ten = five.square_n(5).mul(five);
        let twenty = ten.square_n(10).mul(ten);
        let forty = twenty.square_n(20).mul(twenty);
        let fifty = forty.square_n(10).mul(ten);
        let hundred = fifty.square_n(50).mul(fifty);
        let two_hundred = hundred.square_n(100).mul(hundred);
        let two_fifty = two_hundred.square_n(50).mul(fifty);
        two_fifty.square_n(5).mul(z11)
    }

    fn cswap(first: &mut Self, second: &mut Self, swap: u8) {
        let mask = core::hint::black_box(0u64.wrapping_sub(swap as u64));
        for (a, b) in first.0.iter_mut().zip(&mut second.0) {
            let diff = (*a ^ *b) & mask;
            *a ^= diff;
            *b ^= diff;
        }
    }
}

/// RFC 7748. Accepts noncanonical u-coordinates, masks their high bit,
/// and returns the raw ladder result. Use x25519_shared for agreement.
pub fn x25519(secret: &[u8; 32], peer: &[u8; 32]) -> [u8; 32] {
    let mut scalar = *secret;
    scalar[0] &= 248;
    scalar[31] = (scalar[31] & 127) | 64;
    let x1 = Field::decode(peer);
    let mut x2 = Field::ONE;
    let mut z2 = Field::ZERO;
    let mut x3 = x1;
    let mut z3 = Field::ONE;
    let mut swap = 0;
    for pos in (0..255).rev() {
        let bit = (scalar[pos >> 3] >> (pos & 7)) & 1;
        swap ^= bit;
        Field::cswap(&mut x2, &mut x3, swap);
        Field::cswap(&mut z2, &mut z3, swap);
        swap = bit;
        let a = x2.add(z2);
        let aa = a.square();
        let b = x2.sub(z2);
        let bb = b.square();
        let e = aa.sub(bb);
        let da = x3.sub(z3).mul(a);
        let cb = x3.add(z3).mul(b);
        x3 = da.add(cb).square();
        z3 = x1.mul(da.sub(cb).square());
        x2 = aa.mul(bb);
        z2 = e.mul(aa.add(Field([121665, 0, 0, 0, 0]).mul(e)));
    }
    Field::cswap(&mut x2, &mut x3, swap);
    Field::cswap(&mut z2, &mut z3, swap);
    x2.mul(z2.invert()).encode()
}

pub fn x25519_public(secret: &[u8; 32]) -> [u8; 32] {
    let mut base = [0; 32];
    base[0] = 9;
    x25519(secret, &base)
}

pub fn x25519_shared(secret: &[u8; 32], peer: &[u8; 32]) -> Result<[u8; 32], CryptoError> {
    let result = x25519(secret, peer);
    if ct_eq(&result, &[0; 32]) {
        Err(CryptoError::LowOrderPoint)
    } else {
        Ok(result)
    }
}

#[cfg(feature = "timing-probes")]
pub fn x25519_reduction(limbs: [u64; 5]) -> [u8; 32] {
    Field::carry(limbs.map(u128::from)).encode()
}
