//! Test driver for scripts/mlkem_interop.py. Each input record is d || z || m.
use pq_slipstream::mlkem::*;
use std::io::{self, Read, Write};

fn main() -> io::Result<()> {
    let mut input = Vec::new();
    io::stdin().read_to_end(&mut input)?;
    assert_eq!(input.len() % 96, 0);
    let mut out = io::stdout().lock();
    for coins in input.as_chunks::<96>().0 {
        let mut ek = [0; PUBLIC_KEY_BYTES];
        let mut dk = [0; SECRET_KEY_BYTES];
        let mut ct = [0; CIPHERTEXT_BYTES];
        let mut ss = [0; SHARED_SECRET_BYTES];
        keygen(
            coins[..32].try_into().unwrap(),
            coins[32..64].try_into().unwrap(),
            &mut ek,
            &mut dk,
        );
        encaps(&ek, coins[64..].try_into().unwrap(), &mut ct, &mut ss).unwrap();
        let mut got = [0; SHARED_SECRET_BYTES];
        decaps(&dk, &ct, &mut got).unwrap();
        assert_eq!(got, ss);
        for field in [&ek[..], &dk[..], &ct[..], &ss[..]] {
            out.write_all(field)?;
        }
        ct[0] ^= 1;
        decaps(&dk, &ct, &mut got).unwrap();
        out.write_all(&got)?;
    }
    Ok(())
}
