use super::*;

// NIST ACVP-Server, gen-val/json-files. Fields from prompt.json and
// expectedResults.json are stored as decoded bytes in the order used below.
// https://github.com/usnistgov/ACVP-Server/tree/master/gen-val/json-files/ML-KEM-keyGen-FIPS203
const KEYGEN: &[u8; 2496] = include_bytes!("mlkem_vectors/keygen.bin");
// https://github.com/usnistgov/ACVP-Server/tree/master/gen-val/json-files/ML-KEM-encapDecap-FIPS203
const ENCAPS: &[u8; 1632] = include_bytes!("mlkem_vectors/encaps.bin");
const DECAPS_REJECT: &[u8; 2432] = include_bytes!("mlkem_vectors/decaps76.bin");
const DECAPS_ACCEPT: &[u8; 2432] = include_bytes!("mlkem_vectors/decaps77.bin");

#[test]
fn acvp_keygen_group1_case1() {
    let mut ek = [0; PUBLIC_KEY_BYTES];
    let mut dk = [0; SECRET_KEY_BYTES];
    keygen(
        KEYGEN[..32].try_into().unwrap(),
        KEYGEN[32..64].try_into().unwrap(),
        &mut ek,
        &mut dk,
    );
    assert_eq!(ek, &KEYGEN[64..864]);
    assert_eq!(dk, &KEYGEN[864..]);
}

#[test]
fn acvp_encapsulation_group1_case1() {
    let mut ct = [0; CIPHERTEXT_BYTES];
    let mut ss = [0; SHARED_SECRET_BYTES];
    encaps(
        ENCAPS[..800].try_into().unwrap(),
        ENCAPS[800..832].try_into().unwrap(),
        &mut ct,
        &mut ss,
    )
    .unwrap();
    assert_eq!(ct, &ENCAPS[832..1600]);
    assert_eq!(ss, &ENCAPS[1600..]);
}

#[test]
fn acvp_decapsulation_group4_implicit_rejection_and_acceptance() {
    for vector in [DECAPS_REJECT, DECAPS_ACCEPT] {
        let dk = vector[..1632].try_into().unwrap();
        let ct = vector[1632..2400].try_into().unwrap();
        let mut ss = [0; 32];
        decaps(dk, ct, &mut ss).unwrap();
        assert_eq!(ss, &vector[2400..]);
        let mut fallback = [0; 32];
        rejection_secret(&dk[1600..], ct, &mut fallback);
        assert_eq!(ss == fallback, vector == DECAPS_REJECT);
    }
}

#[test]
fn malformed_keys_leave_outputs_untouched() {
    let mut ek: [u8; PUBLIC_KEY_BYTES] = ENCAPS[..800].try_into().unwrap();
    ek[0] = 1;
    ek[1] = (ek[1] & 0xf0) | 13; // 0xD01 = 3329, the first invalid coefficient.
    let mut ct = [0x49; CIPHERTEXT_BYTES];
    let mut ss = [0x55; 32];
    assert_eq!(
        encaps(&ek, &[0; 32], &mut ct, &mut ss),
        Err(Error::InvalidPublicKey)
    );
    assert_eq!(ct, [0x49; CIPHERTEXT_BYTES]);
    assert_eq!(ss, [0x55; 32]);
    let mut dk: [u8; SECRET_KEY_BYTES] = KEYGEN[864..].try_into().unwrap();
    dk[EK_END] ^= 1;
    assert_eq!(decaps(&dk, &ct, &mut ss), Err(Error::InvalidSecretKey));
    assert_eq!(ss, [0x55; 32]);
}

#[test]
fn compression_matches_integer_rounding_for_all_coefficients() {
    for bits in [1, 4, 10] {
        for value in 0..Q {
            let t = ((u32::from(value) << bits) + u32::from(Q) / 2) / u32::from(Q);
            assert_eq!(compress(value, bits), (t as u16) & ((1 << bits) - 1));
        }
    }
}
