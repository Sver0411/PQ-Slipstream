//! Emit compact binary test records for the independent OpenSSL EVP reader.
use pq_slipstream::primitives::*;
use std::io::{self, Write};

fn main() -> io::Result<()> {
    let mut out = io::BufWriter::new(io::stdout().lock());
    let lengths = [
        0u16, 1, 15, 16, 17, 31, 32, 55, 56, 63, 64, 65, 127, 128, 129, 1024,
    ];
    for (i, &length) in lengths.iter().enumerate() {
        let label = i as u8;
        let key = sha256(&[label, 0]);
        let peer = sha256(&[label, 1]);
        let point = x25519_public(&peer);
        let shared = x25519_shared(&key, &point).unwrap();
        let salt: [u8; 13] = core::array::from_fn(|k| label.wrapping_add(k as u8));
        let nonce: [u8; 12] = sha256(&[label, 2])[..12].try_into().unwrap();
        let aad_len = lengths[(i + 5) % lengths.len()];
        let aad: Vec<_> = (0..aad_len).map(|n| (n as u8).wrapping_mul(7)).collect();
        let plain: Vec<_> = (0..length)
            .map(|n| (n as u8).wrapping_mul(29) ^ label)
            .collect();
        let mut ct = plain.clone();
        let tag = aead_seal(&key, &nonce, &aad, &mut ct).unwrap();
        let prk = hkdf_extract(&salt, &key);
        let mut okm = [0; 42];
        hkdf_expand(&prk, &aad, &mut okm).unwrap();
        for field in [
            &length.to_le_bytes()[..],
            &aad_len.to_le_bytes(),
            &key,
            &peer,
            &point,
            &shared,
            &salt,
            &nonce,
            &aad,
            &plain,
            &sha256(&plain),
            &hmac_sha256(&key, &plain),
            &okm,
            &ct,
            &tag,
        ] {
            out.write_all(field)?;
        }
    }
    out.flush()
}
