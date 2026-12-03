//! ML-KEM-512 from FIPS 203, with caller-supplied entropy and output buffers.
//! Coefficients use ordinary residues in `[0,3329)`. Matrix expansion, noise
//! sampling, packing and re-encryption comparison consume bounded streams.

#[path = "mlkem_keccak.rs"]
mod keccak;
use keccak::{g, h, rejection_secret, Sponge};

pub const PUBLIC_KEY_BYTES: usize = 800;
pub const SECRET_KEY_BYTES: usize = 1632;
pub const CIPHERTEXT_BYTES: usize = 768;
pub const SHARED_SECRET_BYTES: usize = 32;

#[derive(Clone, Copy, Debug, Eq, PartialEq)]
pub enum Error {
    InvalidPublicKey,
    InvalidSecretKey,
}

// Safe Rust best-effort clearing. The optimization barrier retains the writes
// to explicit buffers; register spills and compiler-created copies need a
// separate target/toolchain review for assured physical zeroization.
fn clear<T: Default + Copy>(data: &mut [T]) {
    data.fill(T::default());
    core::hint::black_box(data);
}

const Q: u16 = 3329;
type Poly = [u16; 256];
const PACKED: usize = 384;
const PKE_KEY: usize = 2 * PACKED;
const EK_END: usize = PKE_KEY + PUBLIC_KEY_BYTES;

// Appendix A powers of 17. Generate both tables at compile time.
const fn twiddles(base_case: bool) -> [u16; 128] {
    let mut table = [0; 128];
    let mut i = 0;
    while i < 128 {
        let rev = (i as u8).reverse_bits() >> 1;
        let exponent = if base_case { 2 * rev + 1 } else { rev };
        let mut power = 1u32;
        let mut j = 0;
        while j < exponent {
            power = power * 17 % (Q as u32);
            j += 1;
        }
        table[i] = power as u16;
        i += 1;
    }
    table
}
const ZETA: [u16; 128] = twiddles(false);
const GAMMA: [u16; 128] = twiddles(true);

// One conditional subtraction, for inputs below 2q.
#[inline]
fn reduce_once(x: u16) -> u16 {
    let d = x.wrapping_sub(Q);
    d.wrapping_add(Q & 0u16.wrapping_sub(d >> 15))
}

#[inline]
fn add(a: u16, b: u16) -> u16 {
    reduce_once(a + b)
}
#[inline]
fn sub(a: u16, b: u16) -> u16 {
    reduce_once(a + Q - b)
}

// For x <= (q-1)^2, flooring x/256 loses <0.077 in the quotient.
// Using floor(2^26/q) loses <0.144 more. Thus the estimate is at most one
// below floor(x/q) and the residual is in [0,2q). All products fit 32 bits.
#[inline]
fn div_rem_estimate(x: u32) -> (u32, u16) {
    let quotient = ((x >> 8) * 20158) >> 18;
    (quotient, (x - quotient * u32::from(Q)) as u16)
}

#[inline]
fn mul(a: u16, b: u16) -> u16 {
    reduce_once(div_rem_estimate(u32::from(a) * u32::from(b)).1)
}

#[inline]
fn compress(x: u16, bits: u8) -> u16 {
    let (approx, rem) = div_rem_estimate((u32::from(x) << bits) + u32::from(Q / 2));
    let ge_q = (Q - 1).wrapping_sub(rem) >> 15;
    ((approx as u16) + ge_q) & ((1 << bits) - 1)
}

#[inline]
fn decompress(x: u16, bits: u8) -> u16 {
    ((u32::from(x) * u32::from(Q) + (1 << (bits - 1))) >> bits) as u16
}

fn ntt(p: &mut Poly) {
    let mut index = 1;
    let mut half = 128;
    while half >= 2 {
        for block in p.chunks_exact_mut(2 * half) {
            let (left, right) = block.split_at_mut(half);
            let zeta = ZETA[index];
            index += 1;
            for (a, b) in left.iter_mut().zip(right) {
                let t = mul(zeta, *b);
                *b = sub(*a, t);
                *a = add(*a, t);
            }
        }
        half /= 2;
    }
}

fn inverse_ntt(p: &mut Poly) {
    let mut index = 127;
    let mut half = 2;
    while half <= 128 {
        for block in p.chunks_exact_mut(2 * half) {
            let (left, right) = block.split_at_mut(half);
            let zeta = ZETA[index];
            index -= 1;
            for (a, b) in left.iter_mut().zip(right) {
                let t = *a;
                *a = add(t, *b);
                *b = mul(zeta, sub(*b, t));
            }
        }
        half *= 2;
    }
    for x in p {
        *x = mul(*x, 3303);
    }
}

// Accumulate one quadratic base-case product (FIPS 203 algorithms 11-12).
#[inline]
fn accum_pair(out: &mut Poly, rhs: &Poly, pair: usize, a: u16, b: u16) {
    let i = 2 * pair;
    let c = rhs[i];
    let d = rhs[i + 1];
    let even = add(mul(a, c), mul(mul(b, d), GAMMA[pair]));
    let odd = add(mul(a, d), mul(b, c));
    out[i] = add(out[i], even);
    out[i + 1] = add(out[i + 1], odd);
}

fn unpack_pair(b0: u8, b1: u8, b2: u8) -> (u16, u16) {
    (
        u16::from(b0) | (u16::from(b1 & 15) << 8),
        u16::from(b1 >> 4) | (u16::from(b2) << 4),
    )
}

fn pack_ntt(p: &Poly, out: &mut [u8]) {
    for (v, b) in p.as_chunks::<2>().0.iter().zip(out.as_chunks_mut::<3>().0) {
        b[0] = v[0] as u8;
        b[1] = ((v[0] >> 8) | (v[1] << 4)) as u8;
        b[2] = (v[1] >> 4) as u8;
    }
}

fn accum_packed(out: &mut Poly, rhs: &Poly, key: &[u8]) {
    for (i, b) in key.as_chunks::<3>().0.iter().enumerate() {
        let (a, b) = unpack_pair(b[0], b[1], b[2]);
        // ByteDecode12 also maps noncanonical expanded-key coefficients mod q.
        accum_pair(out, rhs, i, reduce_once(a), reduce_once(b));
    }
}

fn canonical(key: &[u8]) -> bool {
    key.as_chunks::<3>().0.iter().all(|b| {
        let (a, b) = unpack_pair(b[0], b[1], b[2]);
        a < Q && b < Q
    })
}

// SampleNTT emits adjacent accepted coefficients in the FIPS 203 order.
#[inline(always)]
fn sample_pairs(rho: &[u8], x: u8, y: u8, mut emit: impl FnMut(usize, u16, u16)) {
    let mut sponge = Sponge::new(168);
    sponge.absorb(0x1f, &[rho, &[x, y]]);
    let mut count = 0;
    let mut first = 0;
    while count < 256 {
        let (a, b) = unpack_pair(sponge.byte(), sponge.byte(), sponge.byte());
        for candidate in [a, b] {
            if candidate < Q {
                if count & 1 == 0 {
                    first = candidate;
                } else {
                    emit(count / 2, first, candidate);
                }
                count += 1;
                if count == 256 {
                    return;
                }
            }
        }
    }
}

// Production path: each pair goes straight to the dot product.
#[cfg(not(feature = "materialized-matrix"))]
fn accum_matrix(out: &mut Poly, rhs: &Poly, rho: &[u8], x: u8, y: u8) {
    sample_pairs(rho, x, y, |i, a, b| accum_pair(out, rhs, i, a, b));
}

// Comparison path: sample the whole public matrix on the stack first. A row
// is indexed by destination then source, as in FIPS 203 Algorithm 13.
#[cfg(feature = "materialized-matrix")]
type Matrix = [[Poly; 2]; 2];

#[cfg(feature = "materialized-matrix")]
#[inline(never)]
fn materialize(matrix: &mut Matrix, rho: &[u8]) {
    for (i, row) in matrix.iter_mut().enumerate() {
        for (j, poly) in row.iter_mut().enumerate() {
            sample_pairs(rho, j as u8, i as u8, |p, a, b| {
                poly[2 * p] = a;
                poly[2 * p + 1] = b;
            });
        }
    }
}

#[cfg(feature = "materialized-matrix")]
fn accum_materialized(out: &mut Poly, rhs: &Poly, entry: &Poly) {
    for (i, pair) in entry.as_chunks::<2>().0.iter().enumerate() {
        accum_pair(out, rhs, i, pair[0], pair[1]);
    }
}

// Add samples from CBD(eta) as the PRF emits bytes (algorithms 8 and 13-14).
fn add_noise(out: &mut Poly, seed: &[u8], nonce: u8, eta: u8) {
    let mut sponge = Sponge::new(136);
    sponge.absorb(0x1f, &[seed, &[nonce]]);
    let mask = (1u16 << eta) - 1;
    let mut reservoir = 0u16;
    let mut available = 0;
    for x in out {
        if available < 2 * eta {
            reservoir |= u16::from(sponge.byte()) << available;
            available += 8;
        }
        let a = (reservoir & mask).count_ones() as u16;
        let b = ((reservoir >> eta) & mask).count_ones() as u16;
        *x = add(*x, sub(a, b));
        reservoir >>= 2 * eta;
        available -= 2 * eta;
    }
}

fn sample_ntt_vector(out: &mut [Poly; 2], seed: &[u8]) {
    for (i, p) in out.iter_mut().enumerate() {
        add_noise(p, seed, i as u8, 3);
        ntt(p);
    }
}

/// Generate a key pair from independent uniform secret 32-byte seeds `d` and `z`.
#[inline(never)]
pub fn keygen(
    d: &[u8; 32],
    z: &[u8; 32],
    ek: &mut [u8; PUBLIC_KEY_BYTES],
    dk: &mut [u8; SECRET_KEY_BYTES],
) {
    let mut seeds = g(d, &[2]);
    let (rho, sigma) = seeds.split_at(32);
    keygen_inner(rho, sigma, z, ek, dk);
    clear(&mut seeds);
}

/// A diagnostic entry point for isolating post-expansion work. A production
/// keygen always expands fresh d using FIPS 203's domain separation.
#[cfg(feature = "timing-probes")]
pub fn keygen_expanded(
    rho: &[u8; 32],
    sigma: &[u8; 32],
    z: &[u8; 32],
    ek: &mut [u8; PUBLIC_KEY_BYTES],
    dk: &mut [u8; SECRET_KEY_BYTES],
) {
    keygen_inner(rho, sigma, z, ek, dk);
}

#[cfg(feature = "timing-probes")]
pub mod timing {
    use super::*;

    pub fn forward(p: &mut [u16; 256]) {
        ntt(p);
    }
    pub fn inverse(p: &mut [u16; 256]) {
        inverse_ntt(p);
    }
    pub fn base_multiply(p: &[u16; 256], rhs: &[u16; 256]) -> [u16; 256] {
        let mut out = [0; 256];
        for (pair, values) in p.as_chunks::<2>().0.iter().enumerate() {
            accum_pair(&mut out, rhs, pair, values[0], values[1]);
        }
        out
    }
    pub fn cbd(seed: &[u8; 32]) -> [u16; 256] {
        let mut out = [0; 256];
        add_noise(&mut out, seed, 1, 3);
        out
    }
}

#[inline(always)]
fn keygen_inner(
    rho: &[u8],
    sigma: &[u8],
    z: &[u8; 32],
    ek: &mut [u8; PUBLIC_KEY_BYTES],
    dk: &mut [u8; SECRET_KEY_BYTES],
) {
    let mut secret = [[0; 256]; 2];
    sample_ntt_vector(&mut secret, sigma);
    #[cfg(feature = "materialized-matrix")]
    let mut matrix = [[[0; 256]; 2]; 2];
    #[cfg(feature = "materialized-matrix")]
    materialize(&mut matrix, rho);
    for (i, p) in secret.iter().enumerate() {
        pack_ntt(p, &mut dk[i * PACKED..(i + 1) * PACKED]);
        let mut t = [0; 256];
        add_noise(&mut t, sigma, i as u8 + 2, 3);
        ntt(&mut t);
        for (j, s) in secret.iter().enumerate() {
            #[cfg(not(feature = "materialized-matrix"))]
            accum_matrix(&mut t, s, rho, j as u8, i as u8);
            #[cfg(feature = "materialized-matrix")]
            accum_materialized(&mut t, s, &matrix[i][j]);
        }
        pack_ntt(&t, &mut ek[i * PACKED..(i + 1) * PACKED]);
    }
    ek[PKE_KEY..].copy_from_slice(rho);
    dk[PKE_KEY..EK_END].copy_from_slice(ek);
    dk[EK_END..EK_END + 32].copy_from_slice(&h(ek));
    dk[EK_END + 32..].copy_from_slice(z);
    for p in &mut secret {
        clear(p);
    }
}

// Re-encryption streams through this sink to avoid a second ciphertext buffer.
enum CipherSink<'a> {
    Write(&'a mut [u8; CIPHERTEXT_BYTES]),
    Compare(&'a [u8; CIPHERTEXT_BYTES], &'a mut u8),
}

impl CipherSink<'_> {
    fn encode(&mut self, mut index: usize, p: &Poly, bits: u8) {
        let mut reservoir = 0u32;
        let mut available = 0;
        for &x in p {
            reservoir |= u32::from(compress(x, bits)) << available;
            available += bits;
            while available >= 8 {
                let byte = reservoir as u8;
                match self {
                    Self::Write(out) => out[index] = byte,
                    Self::Compare(ct, diff) => **diff |= ct[index] ^ byte,
                }
                index += 1;
                reservoir >>= 8;
                available -= 8;
            }
        }
    }
}

#[inline(never)]
fn encrypt(ek: &[u8], m: &[u8; 32], coins: &[u8], mut sink: CipherSink<'_>) {
    let mut y = [[0; 256]; 2];
    sample_ntt_vector(&mut y, coins);
    let rho = &ek[PKE_KEY..];
    #[cfg(feature = "materialized-matrix")]
    let mut matrix = [[[0; 256]; 2]; 2];
    #[cfg(feature = "materialized-matrix")]
    materialize(&mut matrix, rho);
    let mut p = [0; 256];
    for (i, offset) in [0, 320].into_iter().enumerate() {
        p.fill(0);
        for (j, yj) in y.iter().enumerate() {
            #[cfg(not(feature = "materialized-matrix"))]
            accum_matrix(&mut p, yj, rho, i as u8, j as u8);
            #[cfg(feature = "materialized-matrix")]
            accum_materialized(&mut p, yj, &matrix[j][i]);
        }
        inverse_ntt(&mut p);
        add_noise(&mut p, coins, 2 + i as u8, 2);
        sink.encode(offset, &p, 10);
    }
    p.fill(0);
    for (i, yj) in y.iter().enumerate() {
        accum_packed(&mut p, yj, &ek[i * PACKED..(i + 1) * PACKED]);
    }
    inverse_ntt(&mut p);
    add_noise(&mut p, coins, 4, 2);
    for (i, x) in p.iter_mut().enumerate() {
        let bit = (m[i / 8] >> (i % 8)) & 1;
        *x = add(*x, u16::from(bit) * 1665);
    }
    sink.encode(640, &p, 4);
    for poly in &mut y {
        clear(poly);
    }
    clear(&mut p);
}

fn decode_compressed(out: &mut Poly, ct: &[u8], bits: u8) {
    let mut reservoir = 0u32;
    let mut available = 0;
    let mut index = 0;
    let mask = (1u16 << bits) - 1;
    for x in out {
        while available < bits {
            reservoir |= u32::from(ct[index]) << available;
            index += 1;
            available += 8;
        }
        *x = decompress((reservoir as u16) & mask, bits);
        reservoir >>= bits;
        available -= bits;
    }
}

#[inline(never)]
fn decrypt(dk: &[u8], ct: &[u8; CIPHERTEXT_BYTES]) -> [u8; 32] {
    let mut dot = [0; 256];
    let mut term = [0; 256];
    for i in 0..2 {
        decode_compressed(&mut term, &ct[i * 320..(i + 1) * 320], 10);
        ntt(&mut term);
        accum_packed(&mut dot, &term, &dk[i * PACKED..(i + 1) * PACKED]);
    }
    inverse_ntt(&mut dot);
    decode_compressed(&mut term, &ct[640..], 4);
    let mut message = [0; 32];
    for i in 0..256 {
        let bit = compress(sub(term[i], dot[i]), 1) as u8;
        message[i / 8] |= bit << (i % 8);
    }
    clear(&mut dot);
    clear(&mut term);
    message
}

/// Encapsulate with a fresh uniform secret 32-byte message `m` (FIPS 203 §6.2).
/// Checks all serialized public coefficients before writing either output.
pub fn encaps(
    ek: &[u8; PUBLIC_KEY_BYTES],
    m: &[u8; 32],
    ct: &mut [u8; CIPHERTEXT_BYTES],
    ss: &mut [u8; SHARED_SECRET_BYTES],
) -> Result<(), Error> {
    if !canonical(&ek[..PKE_KEY]) {
        return Err(Error::InvalidPublicKey);
    }
    let mut kr = g(m, &h(ek));
    encrypt(ek, m, &kr[32..], CipherSink::Write(ct));
    ss.copy_from_slice(&kr[..32]);
    clear(&mut kr);
    Ok(())
}

/// Decapsulate with implicit rejection (FIPS 203 §6.3). A ciphertext mismatch
/// selects J(z || c). An inconsistent expanded key returns `InvalidSecretKey`.
pub fn decaps(
    dk: &[u8; SECRET_KEY_BYTES],
    ct: &[u8; CIPHERTEXT_BYTES],
    ss: &mut [u8; SHARED_SECRET_BYTES],
) -> Result<(), Error> {
    let ek = &dk[PKE_KEY..EK_END];
    let stored = &dk[EK_END..EK_END + 32];
    if h(ek) != stored {
        return Err(Error::InvalidSecretKey);
    }
    let mut message = decrypt(&dk[..PKE_KEY], ct);
    let mut kr = g(&message, stored);
    rejection_secret(&dk[EK_END + 32..], ct, ss);
    let mut different = 0u8;
    encrypt(
        ek,
        &message,
        &kr[32..],
        CipherSink::Compare(ct, &mut different),
    );
    clear(&mut message);
    let mask = ((u16::from(different).wrapping_sub(1)) >> 8) as u8;
    // Obscure the selector's value to prevent optimization into a conditional
    // copy. Inspect generated code for the selected target and toolchain.
    let mut mask = core::hint::black_box(mask);
    for (out, &candidate) in ss.iter_mut().zip(&kr[..32]) {
        *out ^= mask & (*out ^ candidate);
    }
    clear(&mut kr);
    clear(core::slice::from_mut(&mut different));
    clear(core::slice::from_mut(&mut mask));
    Ok(())
}

#[cfg(test)]
#[path = "mlkem_tests.rs"]
mod tests;
