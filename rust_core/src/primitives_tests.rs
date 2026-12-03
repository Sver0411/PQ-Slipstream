use super::*;

fn hex<const N: usize>(s: &str) -> [u8; N] {
    assert_eq!(s.len(), N * 2);
    core::array::from_fn(|i| u8::from_str_radix(&s[2 * i..2 * i + 2], 16).unwrap())
}

#[test]
fn sha_fips180_4_and_fragmentation() {
    assert_eq!(
        sha256(b"abc"),
        hex("ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad")
    );
    assert_eq!(
        sha256(b""),
        hex("e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855")
    );
    let m = b"abcdbcdecdefdefgefghfghighijhijkijkljklmklmnlmnomnopnopq";
    assert_eq!(
        sha256_parts(&[&m[..3], &m[3..55], &[], &m[55..]]),
        hex("248d6a61d20638b8e5c026930c3e6039a33ce45964ff2167f6ecedd419db06c1")
    );
    let mut h = Sha256::new();
    for _ in 0..1000 {
        h.update(&[b'a'; 1000]);
    }
    assert_eq!(
        h.finalize(),
        hex("cdc76e5c9914fb9281a1c7e284d73e67f1809a48a497200e046d39ccc7112cd0")
    );
}

#[test]
fn hmac_rfc4231_cases_1_and_6() {
    assert_eq!(
        hmac_sha256(&[0x0b; 20], b"Hi There"),
        hex("b0344c61d8db38535ca8afceaf0bf12b881dc200c9833da726e9376c2e32cff7")
    );
    assert_eq!(
        hmac_sha256(
            &[0xaa; 131],
            b"Test Using Larger Than Block-Size Key - Hash Key First"
        ),
        hex("60e431591ee0b67f0d8a26aacbf5b77f8e0bc6213728c5140546040f0ee37f54")
    );
}

#[test]
fn hkdf_rfc5869_case_1_and_boundaries() {
    let salt: [u8; 13] = core::array::from_fn(|i| i as u8);
    let info: [u8; 10] = core::array::from_fn(|i| 0xf0 + i as u8);
    let prk = hkdf_extract(&salt, &[0x0b; 22]);
    assert_eq!(
        prk,
        hex("077709362c2e32df0ddc3f0dc47bba6390b6c73bb50f9c3122ec844ad7c2b3e5")
    );
    let mut out = [0; 42];
    hkdf_expand(&prk, &info, &mut out).unwrap();
    assert_eq!(
        out,
        hex("3cb25f25faacd57a90434f64d0362f2a2d2d0a90cf1a5a4c5db02d56ecc4c5bf34007208d5b887185865")
    );
    hkdf_expand(&prk, &info, &mut []).unwrap();
    let mut limit = [0xa5; 255 * 32 + 1];
    assert_eq!(
        hkdf_expand(&prk, &info, &mut limit),
        Err(CryptoError::Length)
    );
    assert!(limit.iter().all(|b| *b == 0xa5));
    hkdf_expand(&prk, &info, &mut limit[..255 * 32]).unwrap();
}

#[test]
fn x25519_rfc7748_section_61_and_low_order() {
    let a = hex("77076d0a7318a57d3c16c17251b26645df4c2f87ebc0992ab177fba51db92c2a");
    let b = hex("5dab087e624a8a4b79e17f8b83800ee66f3bb1292618b6fd1c2f8b27ff88e0eb");
    let a_pub = hex("8520f0098930a754748b7ddcb43ef75a0dbf3a0d26381af4eba4a98eaa9b4e6a");
    let b_pub = hex("de9edb7d7b7dc1b4d35b61c2ece435373f8343c85b78674dadfc7e146f882b4f");
    let shared = hex("4a5d9d5ba4ce2de1728e3bf480350f25e07e21c947d19e3376f09b3c1e161742");
    assert_eq!(x25519_public(&a), a_pub);
    assert_eq!(x25519_public(&b), b_pub);
    assert_eq!(x25519_shared(&a, &b_pub).unwrap(), shared);
    assert_eq!(x25519_shared(&b, &a_pub).unwrap(), shared);
    let mut high = b_pub;
    high[31] |= 0x80;
    assert_eq!(x25519_shared(&a, &high).unwrap(), shared);
    let mut zero = [0; 32];
    for low in [0u8, 1] {
        zero[0] = low;
        assert_eq!(x25519_shared(&a, &zero), Err(CryptoError::LowOrderPoint));
    }
    // p+9 is another allowed encoding of the basepoint u=9.
    let mut alias = [0xff; 32];
    alias[0] = 0xf6;
    alias[31] = 0x7f;
    assert_eq!(x25519(&a, &alias), a_pub);
}

#[test]
fn aead_rfc8439_section_282() {
    let key = core::array::from_fn(|i| 0x80 + i as u8);
    let nonce = hex("070000004041424344454647");
    let aad: [u8; 12] = hex("50515253c0c1c2c3c4c5c6c7");
    let plain = *b"Ladies and Gentlemen of the class of '99: If I could offer you only one tip for the future, sunscreen would be it.";
    let expected = hex(concat!(
        "d31a8d34648e60db7b86afbc53ef7ec2a4aded51296e08fea9e2b5a736ee62d6",
        "3dbea45e8ca9671282fafb69da92728b1a71de0a9e060b2905d6a5b67ecd3b36",
        "92ddbd7f2d778b8c9803aee328091b58fab324e4fad675945585808b4831d7bc",
        "3ff4def08e4b7a9de576d26586cec64b6116"
    ));
    let mut buf = plain;
    let tag = aead_seal(&key, &nonce, &aad, &mut buf).unwrap();
    assert_eq!(buf, expected);
    assert_eq!(tag, hex("1ae10b594f09e26a7e902ecbd0600691"));
    let mut bad_tag = tag;
    for i in 0..16 {
        bad_tag[i] ^= 1;
        assert_eq!(
            aead_open(&key, &nonce, &aad, &mut buf, &bad_tag),
            Err(CryptoError::Authentication)
        );
        assert_eq!(buf, expected);
        bad_tag[i] ^= 1;
    }
    assert!(aead_open(&key, &nonce, &[], &mut buf, &tag).is_err());
    assert_eq!(buf, expected);
    aead_open(&key, &nonce, &aad, &mut buf, &tag).unwrap();
    assert_eq!(buf, plain);
}
