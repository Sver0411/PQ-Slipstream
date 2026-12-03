//! Allocation-free protocol primitives. All lengths and counters are public.
#[path = "primitives_aead.rs"]
mod aead;
#[path = "primitives_x25519.rs"]
mod curve;
#[path = "primitives_sha.rs"]
mod hash;

pub use aead::{aead_open, aead_seal};
pub use curve::{x25519, x25519_public, x25519_shared};
pub use hash::{hkdf_expand, hkdf_extract, hmac_parts, hmac_sha256, sha256, sha256_parts, Sha256};

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum CryptoError {
    Length,
    Authentication,
    LowOrderPoint,
}

/// Compare all bytes of equal-length slices. Lengths are public.
pub fn ct_eq(a: &[u8], b: &[u8]) -> bool {
    if a.len() != b.len() {
        return false;
    }
    let mut diff = 0u8;
    for (&x, &y) in a.iter().zip(b) {
        diff |= x ^ y;
    }
    core::hint::black_box(diff) == 0
}

pub(crate) fn wipe(bytes: &mut [u8]) {
    bytes.fill(0);
    core::hint::black_box(bytes);
}

#[cfg(test)]
#[path = "primitives_tests.rs"]
mod tests;

#[cfg(feature = "timing-probes")]
pub use {aead::poly1305_reduction, curve::x25519_reduction};
