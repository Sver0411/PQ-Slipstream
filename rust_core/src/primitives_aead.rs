use super::{ct_eq, CryptoError};

fn load32(bytes: &[u8]) -> u32 {
    u32::from_le_bytes(bytes[..4].try_into().unwrap())
}

fn quarter_round(s: &mut [u32; 16], a: usize, b: usize, c: usize, d: usize) {
    let (mut x, mut y, mut z, mut w) = (s[a], s[b], s[c], s[d]);
    x = x.wrapping_add(y);
    w = (w ^ x).rotate_left(16);
    z = z.wrapping_add(w);
    y = (y ^ z).rotate_left(12);
    x = x.wrapping_add(y);
    w = (w ^ x).rotate_left(8);
    z = z.wrapping_add(w);
    y = (y ^ z).rotate_left(7);
    (s[a], s[b], s[c], s[d]) = (x, y, z, w);
}

fn chacha_block(key: &[u8; 32], counter: u32, nonce: &[u8; 12]) -> [u8; 64] {
    let mut input = [0u32; 16];
    input[..4].copy_from_slice(&[0x61707865, 0x3320646e, 0x79622d32, 0x6b206574]);
    for (dst, bytes) in input[4..12].iter_mut().zip(key.as_chunks::<4>().0) {
        *dst = u32::from_le_bytes(*bytes);
    }
    input[12] = counter;
    for (dst, bytes) in input[13..].iter_mut().zip(nonce.as_chunks::<4>().0) {
        *dst = u32::from_le_bytes(*bytes);
    }
    let mut s = input;
    for _ in 0..10 {
        quarter_round(&mut s, 0, 4, 8, 12);
        quarter_round(&mut s, 1, 5, 9, 13);
        quarter_round(&mut s, 2, 6, 10, 14);
        quarter_round(&mut s, 3, 7, 11, 15);
        quarter_round(&mut s, 0, 5, 10, 15);
        quarter_round(&mut s, 1, 6, 11, 12);
        quarter_round(&mut s, 2, 7, 8, 13);
        quarter_round(&mut s, 3, 4, 9, 14);
    }
    let mut out = [0; 64];
    for (i, word) in out.as_chunks_mut::<4>().0.iter_mut().enumerate() {
        word.copy_from_slice(&s[i].wrapping_add(input[i]).to_le_bytes());
    }
    out
}

fn xor_stream(key: &[u8; 32], nonce: &[u8; 12], data: &mut [u8]) {
    // The public length guard ensures counter 1..=u32::MAX.
    for (i, chunk) in data.chunks_mut(64).enumerate() {
        let stream = chacha_block(key, i as u32 + 1, nonce);
        for (byte, mask) in chunk.iter_mut().zip(stream) {
            *byte ^= mask;
        }
    }
}

const MASK26: u64 = (1 << 26) - 1;
struct Poly1305 {
    r: [u64; 5],
    h: [u64; 5],
    s: [u8; 16],
}

fn limbs(block: &[u8; 16]) -> [u64; 5] {
    [
        load32(block) as u64 & MASK26,
        (load32(&block[3..]) as u64 >> 2) & MASK26,
        (load32(&block[6..]) as u64 >> 4) & MASK26,
        (load32(&block[9..]) as u64 >> 6) & MASK26,
        load32(&block[12..]) as u64 >> 8,
    ]
}

impl Poly1305 {
    fn new(key: &[u8; 32]) -> Self {
        let mut r: [u8; 16] = key[..16].try_into().unwrap();
        for i in [3, 7, 11, 15] {
            r[i] &= 15;
        }
        for i in [4, 8, 12] {
            r[i] &= 252;
        }
        Self {
            r: limbs(&r),
            h: [0; 5],
            s: key[16..].try_into().unwrap(),
        }
    }

    fn block(&mut self, bytes: &[u8; 16], high_bit: u64) {
        let mut msg = limbs(bytes);
        msg[4] |= high_bit;
        let [a, b, c, d, e] = core::array::from_fn(|i| self.h[i] + msg[i]);
        let [f, g, h, i, j] = self.r;
        // 2^130 = 5 mod (2^130-5). Even pre-carry sums fit in u64.
        let mut v = [
            a * f + 5 * (b * j + c * i + d * h + e * g),
            a * g + b * f + 5 * (c * j + d * i + e * h),
            a * h + b * g + c * f + 5 * (d * j + e * i),
            a * i + b * h + c * g + d * f + 5 * e * j,
            a * j + b * i + c * h + d * g + e * f,
        ];
        for _ in 0..3 {
            for n in 0..4 {
                v[n + 1] += v[n] >> 26;
                v[n] &= MASK26;
            }
            v[0] += 5 * (v[4] >> 26);
            v[4] &= MASK26;
        }
        self.h = v;
    }

    fn padded(&mut self, bytes: &[u8]) {
        // RFC 8439 appends zero octets to each variable-length AEAD field.
        let (blocks, tail) = bytes.as_chunks::<16>();
        for block in blocks {
            self.block(block, 1 << 24);
        }
        if !tail.is_empty() {
            let mut padded = [0; 16];
            padded[..tail.len()].copy_from_slice(tail);
            self.block(&padded, 1 << 24);
        }
    }

    fn finalize(self) -> [u8; 16] {
        let mut reduced = [0u64; 5];
        let mut carry = 5;
        for (r, v) in reduced.iter_mut().zip(self.h) {
            let tmp = v + carry;
            *r = tmp & MASK26;
            carry = tmp >> 26;
        }
        let mask = core::hint::black_box(0u64.wrapping_sub(carry));
        let mut low = 0u128;
        for (idx, (&h, r)) in self.h.iter().zip(reduced).enumerate() {
            let v = h ^ (mask & (r ^ h));
            low |= (v as u128) << (26 * idx);
        }
        low.wrapping_add(u128::from_le_bytes(self.s)).to_le_bytes()
    }
}

fn tag(key: &[u8; 32], nonce: &[u8; 12], aad: &[u8], ciphertext: &[u8]) -> [u8; 16] {
    let stream = chacha_block(key, 0, nonce);
    let mut mac = Poly1305::new(stream[..32].try_into().unwrap());
    mac.padded(aad);
    mac.padded(ciphertext);
    let mut lens = [0; 16];
    lens[..8].copy_from_slice(&(aad.len() as u64).to_le_bytes());
    lens[8..].copy_from_slice(&(ciphertext.len() as u64).to_le_bytes());
    mac.block(&lens, 1 << 24);
    mac.finalize()
}

fn check_length(n: usize) -> Result<(), CryptoError> {
    if n as u64 > u32::MAX as u64 * 64 {
        Err(CryptoError::Length)
    } else {
        Ok(())
    }
}

/// In-place IETF ChaCha20-Poly1305. The caller supplies a unique nonce per key.
pub fn aead_seal(
    key: &[u8; 32],
    nonce: &[u8; 12],
    aad: &[u8],
    data: &mut [u8],
) -> Result<[u8; 16], CryptoError> {
    check_length(data.len())?;
    xor_stream(key, nonce, data);
    Ok(tag(key, nonce, aad, data))
}

/// Authenticate the ciphertext and AAD before decrypting any bytes.
pub fn aead_open(
    key: &[u8; 32],
    nonce: &[u8; 12],
    aad: &[u8],
    data: &mut [u8],
    expected: &[u8; 16],
) -> Result<(), CryptoError> {
    check_length(data.len())?;
    if !ct_eq(&tag(key, nonce, aad, data), expected) {
        return Err(CryptoError::Authentication);
    }
    xor_stream(key, nonce, data);
    Ok(())
}

#[cfg(feature = "timing-probes")]
pub fn poly1305_reduction(accumulator: [u64; 5]) -> [u8; 16] {
    let mut poly = Poly1305::new(&[3; 32]);
    poly.h = accumulator;
    poly.finalize()
}
