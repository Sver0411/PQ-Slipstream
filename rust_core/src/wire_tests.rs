use super::*;
use crate::handshake::Server;

#[test]
fn compiled_reassembly_matches_cardinality_quotient() {
    for mtu in [64, 128, 256] {
        let route = Route::new(mtu, [3; 16]).unwrap();
        let mut g = Guard::new([5; 32]);
        let retry = g.challenge(&[8; 16], 2, &route.hello()).unwrap();
        let (_, a) = Admission::make_open(route, &[4; 32], &retry, 0).unwrap();
        for (kind, len) in [(OFFER, OFFER_LEN), (REPLY, REPLY_LEN)] {
            let n = route.count(len);
            let mut body = [0; OFFER_LEN];
            let mut p = [0; 256];
            for (j, b) in body[..len].iter_mut().enumerate() {
                *b = (j * 31 + j / 256) as u8;
            }
            let body = &body[..len];
            for k in 0..=n {
                // Shift representatives so the short final fragment appears both
                // inside and outside each partially retained set.
                for shift in [0, n - 1] {
                    for parity_first in [false, true] {
                        let mut got = [0; OFFER_LEN];
                        let buf = &mut got[..len];
                        let mut rx = Assembly::new();
                        for j in 0..k {
                            let bytes = a
                                .fragment(kind, body, ((j + shift) % n) as u8, &mut p)
                                .unwrap();
                            assert_eq!(rx.accept(&a, kind, &p[..bytes], buf).unwrap(), j + 1 == n);
                        }
                        if parity_first {
                            let bytes = a.fragment(kind, body, PARITY, &mut p).unwrap();
                            assert_eq!(rx.accept(&a, kind, &p[..bytes], buf).unwrap(), k + 1 >= n);
                        }
                        let index = ((k + shift) % n) as u8;
                        let bytes = a.fragment(kind, body, index, &mut p).unwrap();
                        let complete = k + 1 + usize::from(parity_first) >= n;
                        assert_eq!(rx.accept(&a, kind, &p[..bytes], buf).unwrap(), complete);
                        assert_eq!(rx.accept(&a, kind, &p[..bytes], buf).unwrap(), complete);
                        if complete {
                            assert_eq!(buf, body);
                        }
                    }
                }
            }
        }
    }
}

#[test]
fn admission_binds_source_work_suite_and_psk_before_occupation() {
    let peer = [1; 16];
    let psk = [8; 32];
    let route = Route::new(64, [3; 16]).unwrap();
    let mut g = Guard::with_puzzles([2; 32]);
    let hello = route.hello();
    let mut out = [0; 256];
    let mut s = Server::new_legacy();
    for i in 0..513 {
        let retry = g.challenge(&peer, 3, &hello).unwrap();
        if ![0, 32, 128, 512].contains(&i) {
            continue;
        }
        let (open, _) = (0..u32::MAX)
            .find_map(|counter| Admission::make_open(route, &psk, &retry, counter).ok())
            .unwrap();
        for j in 0..open.len() {
            let mut wrong = open;
            wrong[j] ^= 0x80;
            assert!(s.admit(&g, &peer, 3, &psk, &wrong, &mut out).is_err());
            assert!(!s.occupied());
        }
        assert!(s.admit(&g, &[0; 16], 3, &psk, &open, &mut out).is_err());
        assert!(s.admit(&g, &peer, 4, &psk, &open, &mut out).is_err());
        assert!(s.admit(&g, &peer, 3, &[0; 32], &open, &mut out).is_err());
        assert!(!s.occupied());
        assert!(s.admit(&g, &peer, 3, &psk, &open, &mut []).is_err());
        assert!(!s.occupied());
        assert_eq!(s.admit(&g, &peer, 3, &psk, &open, &mut out), Ok(36));
        assert_eq!(s.peer(), Ok(&peer));
        s = Server::new_legacy();
    }
}
#[test]
fn authenticated_invalid_offer_is_terminal_for_that_slot() {
    let route = Route::new(256, [6; 16]).unwrap();
    let peer = [1; 16];
    let psk = [8; 32];
    let mut g = Guard::new([0; 32]);
    let retry = g.challenge(&peer, 8, &route.hello()).unwrap();
    let (open, a) = Admission::make_open(route, &psk, &retry, 0).unwrap();
    let mut s = Server::new_legacy();
    let mut p = [0; 256];
    s.admit(&g, &peer, 8, &psk, &open, &mut p).unwrap();
    let invalid = [0; OFFER_LEN];
    let n = route.count(OFFER_LEN);
    for i in 0..n {
        let len = a.fragment(OFFER, &invalid, i as u8, &mut p).unwrap();
        let r = s.accept_offer(&p[..len], &[1; 32], &[2; 32]);
        if i + 1 == n {
            assert_eq!(r, Err(Error::Crypto));
            assert_eq!(
                s.accept_offer(&p[..len], &[1; 32], &[2; 32]),
                Err(Error::Phase)
            );
        } else {
            assert_eq!(r, Ok(false));
        }
    }
    assert!(s.channel().is_err());
    assert_eq!(s.offer_ack(&mut p), Err(Error::Phase));
}
