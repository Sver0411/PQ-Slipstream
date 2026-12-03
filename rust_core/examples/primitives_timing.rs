//! Balanced, randomly interleaved two-class timing probe. Run in release mode.
use pq_slipstream::{mlkem, primitives::*};
use std::{
    fs::File,
    hint::black_box,
    io::{BufWriter, Write},
    time::Instant,
};

const SEED: u64 = 0xeace_2026_1202_1731;
const WARMUP: usize = 1024;
const THRESHOLD: f64 = 4.5;

// This generator schedules public test cases. Protocol code never uses it.
struct Rng(u64);
impl Rng {
    fn next(&mut self) -> u64 {
        self.0 ^= self.0 << 13;
        self.0 ^= self.0 >> 7;
        self.0 ^= self.0 << 17;
        self.0
    }
    fn key(&mut self) -> [u8; 32] {
        let mut out = [0; 32];
        for block in out.as_chunks_mut::<8>().0 {
            *block = self.next().to_le_bytes();
        }
        out
    }
}

#[derive(Default, Clone, Copy)]
struct Moments {
    count: usize,
    mean: f64,
    m2: f64,
}
impl Moments {
    fn add(&mut self, x: f64) {
        self.count += 1;
        let delta = x - self.mean;
        self.mean += delta / self.count as f64;
        self.m2 += delta * (x - self.mean);
    }
    fn variance_of_mean(self) -> f64 {
        self.m2 / ((self.count - 1) as f64 * self.count as f64)
    }
}

struct Audit {
    n: usize,
    rng: Rng,
    raw: Option<BufWriter<File>>,
    expected: bool,
}
impl Audit {
    fn test<T>(
        &mut self,
        name: &str,
        batch: usize,
        control: bool,
        mut make_pair: impl FnMut(&mut Rng) -> [T; 2],
        mut exercise: impl FnMut(&mut T),
    ) {
        let mut stats = [Moments::default(); 2];
        let mut rows = Vec::with_capacity(self.n * 2);
        for i in 0..self.n + WARMUP {
            let mut pair = make_pair(&mut self.rng).map(Some);
            let first = (self.rng.next() & 1) as usize;
            for class in [first, first ^ 1] {
                let mut input = black_box(pair[class].take().unwrap());
                let start = Instant::now();
                for _ in 0..batch {
                    exercise(black_box(&mut input));
                }
                let elapsed = start.elapsed().as_nanos();
                if i >= WARMUP {
                    stats[class].add(elapsed as f64 / batch as f64);
                    rows.push((i - WARMUP, class, elapsed));
                }
            }
        }
        let [a, b] = stats;
        let t = (a.mean - b.mean) / (a.variance_of_mean() + b.variance_of_mean()).sqrt();
        let signal = t.abs() >= THRESHOLD;
        let decision = if !t.is_finite() {
            "inconclusive"
        } else if signal {
            "signal"
        } else {
            "below_threshold"
        };
        println!(
            "{name},{},{batch},{:.3},{:.3},{:.4},{decision}",
            self.n, a.mean, b.mean, t
        );
        self.expected &= t.is_finite() && (!control || signal);
        if let Some(raw) = &mut self.raw {
            for (i, class, ns) in rows {
                writeln!(raw, "{name},{i},{class},{batch},{ns}").unwrap();
            }
        }
    }
}

#[inline(never)]
fn leaky_early_exit(candidate: &[u8; 512]) -> bool {
    for &b in candidate {
        if black_box(b) != 0 {
            return false;
        }
    }
    true
}

fn classes(rng: &mut Rng) -> [[u8; 32]; 2] {
    [[0x55; 32], rng.key()]
}

fn main() {
    if cfg!(debug_assertions) {
        eprintln!("Use --release for timing measurements.");
        std::process::exit(2);
    }
    let mut args = std::env::args().skip(1);
    let n = args
        .next()
        .map(|s| s.parse::<usize>().expect("expected samples per class"))
        .unwrap_or(5000);
    assert!(n >= 100, "at least 100 samples per class are required");
    let mut raw = args
        .next()
        .map(|s| BufWriter::new(File::create(s).unwrap()));
    assert!(
        args.next().is_none(),
        "usage: primitives_timing [pairs [raw.csv]]"
    );
    if let Some(file) = &mut raw {
        writeln!(file, "probe,pair,class,batch,total_ns").unwrap();
    }
    let mut audit = Audit {
        n,
        rng: Rng(SEED),
        raw,
        expected: true,
    };
    println!("probe,n_per_class,batch,mean0_ns,mean1_ns,welch_t,decision");
    let mut early = [0u8; 512];
    let mut late = early;
    early[0] = 1;
    late[511] = 1;
    audit.test(
        "leaky_early_exit_first_last",
        128,
        true,
        |_| [early, late],
        |p| {
            black_box(leaky_early_exit(p));
        },
    );
    audit.test(
        "ct_eq_first_last",
        32,
        false,
        |_| [early, late],
        |p| {
            black_box(ct_eq(black_box(&[0; 512]), p));
        },
    );
    audit.test("hmac_fixed_random_key", 8, false, classes, |k| {
        black_box(hmac_sha256(k, black_box(&[0x35; 64])));
    });
    audit.test("x25519_fixed_random_scalar", 1, false, classes, |k| {
        black_box(x25519_public(k));
    });
    audit.test("aead_seal_fixed_random_key", 8, false, classes, |k| {
        let mut buf = [0x95; 64];
        black_box(aead_seal(k, &[0xaa; 12], b"header", &mut buf).unwrap());
        black_box(buf);
    });

    let mut ek = [0; mlkem::PUBLIC_KEY_BYTES];
    let mut dk = [0; mlkem::SECRET_KEY_BYTES];
    mlkem::keygen(&[0x37; 32], &[0xa1; 32], &mut ek, &mut dk);
    let mut pool = [[0; mlkem::CIPHERTEXT_BYTES]; 32];
    for ct in &mut pool {
        mlkem::encaps(&ek, &audit.rng.key(), ct, &mut [0; 32]).unwrap();
    }
    let decaps = |ct: &mut [u8; mlkem::CIPHERTEXT_BYTES]| {
        let mut ss = [0; 32];
        mlkem::decaps(black_box(&dk), ct, &mut ss).unwrap();
        black_box(ss);
    };
    audit.test(
        "mlkem_valid_invalid",
        1,
        false,
        |rng| {
            let valid = pool[rng.next() as usize % pool.len()];
            let mut invalid = valid;
            invalid[0] ^= 1;
            [valid, invalid]
        },
        decaps,
    );
    audit.test(
        "mlkem_invalid_first_last",
        1,
        false,
        |rng| {
            let valid = pool[rng.next() as usize % pool.len()];
            let mut first = valid;
            let mut last = valid;
            first[0] ^= 1;
            last[mlkem::CIPHERTEXT_BYTES - 1] ^= 1;
            [first, last]
        },
        decaps,
    );
    #[cfg(feature = "timing-probes")]
    {
        expanded(&mut audit, &ek, &dk, &pool[0]);
        extended(&mut audit);
    }
    if let Some(raw) = &mut audit.raw {
        raw.flush().unwrap();
    }
    // Preserve the raw samples and row decisions even when a threshold is crossed.
    if !audit.expected {
        std::process::exit(1);
    }
}

#[cfg(feature = "timing-probes")]
fn expanded(
    audit: &mut Audit,
    ek: &[u8; mlkem::PUBLIC_KEY_BYTES],
    dk: &[u8; mlkem::SECRET_KEY_BYTES],
    ciphertext: &[u8; mlkem::CIPHERTEXT_BYTES],
) {
    use pq_slipstream::{
        handshake::{Client, Server},
        wire::{Guard, Route, OFFER_LEN},
    };
    audit.test("mlkem_keygen_full", 1, false, classes, |d| {
        let mut ek = [0; mlkem::PUBLIC_KEY_BYTES];
        let mut dk = [0; mlkem::SECRET_KEY_BYTES];
        mlkem::keygen(d, &[0xa1; 32], &mut ek, &mut dk);
        black_box((ek, dk));
    });
    for (name, vary_rho) in [("mlkem_public_rho", true), ("mlkem_secret_sigma", false)] {
        audit.test(name, 1, false, classes, |key| {
            let mut ek = [0; mlkem::PUBLIC_KEY_BYTES];
            let mut dk = [0; mlkem::SECRET_KEY_BYTES];
            let fixed = [0x55; 32];
            let (rho, sigma) = if vary_rho {
                (&*key, &fixed)
            } else {
                (&fixed, &*key)
            };
            mlkem::keygen_expanded(rho, sigma, &[0xa1; 32], &mut ek, &mut dk);
            black_box((ek, dk));
        });
    }
    audit.test(
        "mlkem_encaps_fixed_random_message",
        1,
        false,
        classes,
        |message| {
            let mut ct = [0; mlkem::CIPHERTEXT_BYTES];
            let mut secret = [0; 32];
            mlkem::encaps(ek, message, &mut ct, &mut secret).unwrap();
            black_box((ct, secret));
        },
    );
    let mut invalid = *ciphertext;
    invalid[0] ^= 1;
    audit.test(
        "mlkem_rejection_secret_z",
        1,
        false,
        |rng| {
            let fixed = *dk;
            let mut variable = fixed;
            variable[mlkem::SECRET_KEY_BYTES - 32..].copy_from_slice(&rng.key());
            [fixed, variable]
        },
        |decapsulation_key| {
            let mut ss = [0; 32];
            mlkem::decaps(decapsulation_key, &invalid, &mut ss).unwrap();
            black_box(ss);
        },
    );
    audit.test(
        "mlkem_decaps_secret_sigma",
        1,
        false,
        |rng| {
            classes(rng).map(|sigma| {
                let mut ek = [0; mlkem::PUBLIC_KEY_BYTES];
                let mut dk = [0; mlkem::SECRET_KEY_BYTES];
                mlkem::keygen_expanded(&[0x15; 32], &sigma, &[0xa1; 32], &mut ek, &mut dk);
                let mut ct = [0; mlkem::CIPHERTEXT_BYTES];
                mlkem::encaps(&ek, &[0xc8; 32], &mut ct, &mut [0; 32]).unwrap();
                (dk, ct)
            })
        },
        |(decapsulation_key, ct)| {
            let mut ss = [0; 32];
            mlkem::decaps(decapsulation_key, ct, &mut ss).unwrap();
            black_box(ss);
        },
    );
    audit.test("hkdf_extract_expand_key", 8, false, classes, |key| {
        let mut out = [0; 64];
        hkdf_expand(&hkdf_extract(&[0x35; 32], key), b"probe", &mut out).unwrap();
        black_box(out);
    });
    audit.test(
        "aead_open_valid_keys",
        8,
        false,
        |rng| {
            classes(rng).map(|key| {
                let mut frame = [0x95; 64];
                let tag = aead_seal(&key, &[0xaa; 12], b"header", &mut frame).unwrap();
                (key, frame, tag)
            })
        },
        |(key, frame, tag)| {
            let mut copy = *frame;
            aead_open(key, &[0xaa; 12], b"header", &mut copy, tag).unwrap();
            black_box(copy);
        },
    );
    audit.test(
        "aead_open_invalid_first_last",
        8,
        false,
        |_| {
            let mut frame = [0x95; 64];
            let mut first = aead_seal(&[0x55; 32], &[0xaa; 12], b"header", &mut frame).unwrap();
            let mut last = first;
            first[0] ^= 1;
            last[15] ^= 1;
            [(frame, first), (frame, last)]
        },
        |(frame, tag)| {
            let mut copy = *frame;
            black_box(aead_open(
                &[0x55; 32],
                &[0xaa; 12],
                b"header",
                &mut copy,
                tag,
            ))
            .unwrap_err();
        },
    );
    audit.test(
        "gateway_authenticated_offer_to_reply",
        1,
        false,
        |rng| {
            classes(rng).map(|m| {
                let peer = [4; 16];
                let psk = [10; 32];
                let route = Route::new(256, [22; 16]).unwrap();
                let mut client = Client::new(route);
                let mut server = Server::new_ranked();
                let mut guard = Guard::new([7; 32]);
                let retry = guard.challenge(&peer, 1, &client.hello()).unwrap();
                let open = client.open(&psk, &retry, 0).unwrap();
                let mut frame = [0; 256];
                let n = server
                    .admit(&guard, &peer, 1, &psk, &open, &mut frame)
                    .unwrap();
                client
                    .ready(&frame[..n], &[11; 32], &[12; 32], &[13; 32])
                    .unwrap();
                let count = route.count(OFFER_LEN);
                for i in 0..count - 1 {
                    let n = client.offer(i as u8, &mut frame).unwrap();
                    assert!(!server.accept_offer(&frame[..n], &[51; 32], &m).unwrap());
                }
                let n = client.offer((count - 1) as u8, &mut frame).unwrap();
                (server, frame, n, m)
            })
        },
        |(server, frame, n, m)| {
            black_box(server.accept_offer(&frame[..*n], &[51; 32], m).unwrap());
        },
    );
}

#[cfg(feature = "timing-probes")]
#[allow(dead_code)]
#[path = "support/transport.rs"]
mod transport;

#[cfg(feature = "timing-probes")]
fn extended(audit: &mut Audit) {
    use pq_slipstream::{
        schedule::Policy,
        wire::{Admission, Guard, Route, OFFER, OFFER_LEN, OFFER_RANK, READY, TURN},
    };
    let poly_pair = |rng: &mut Rng| {
        [
            [1664; 256],
            core::array::from_fn(|_| (rng.next() % 3329) as u16),
        ]
    };
    for (name, transform) in [
        ("ntt", mlkem::timing::forward as fn(&mut [u16; 256])),
        ("inverse_ntt", mlkem::timing::inverse),
    ] {
        audit.test(name, 8, false, poly_pair, |input| {
            let mut work = *input;
            transform(&mut work);
            black_box(work);
        });
    }
    audit.test("base_multiply", 8, false, poly_pair, |input| {
        black_box(mlkem::timing::base_multiply(input, black_box(&[13; 256])));
    });
    audit.test("cbd_eta3", 8, false, classes, |key| {
        black_box(mlkem::timing::cbd(key));
    });
    audit.test(
        "poly1305_reduction",
        32,
        false,
        |rng| {
            [
                [0x3ff_ffff; 5],
                core::array::from_fn(|_| rng.next() & 0x3ff_ffff),
            ]
        },
        |limbs| {
            black_box(poly1305_reduction(*limbs));
        },
    );
    audit.test(
        "x25519_reduction",
        32,
        false,
        |rng| {
            [
                [(1 << 51) - 1; 5],
                core::array::from_fn(|_| rng.next() & ((1 << 51) - 1)),
            ]
        },
        |limbs| {
            black_box(x25519_reduction(*limbs));
        },
    );
    let route = Route::new(64, [44; 16]).unwrap();
    let peer = [45; 16];
    let retry = Guard::new([46; 32])
        .challenge(&peer, 1, &route.hello())
        .unwrap();
    audit.test(
        "cookie_open",
        8,
        false,
        |rng| {
            classes(rng).map(|key| {
                let guard = Guard::new(key);
                let retry = Guard::new(key).challenge(&peer, 1, &route.hello()).unwrap();
                let (open, _) = Admission::make_open(route, &key, &retry, 0).unwrap();
                (guard, key, open)
            })
        },
        |(g, key, open)| {
            assert!(black_box(g.verify(&peer, 1, key, open)).is_ok());
        },
    );
    for (name, kind, payload) in [
        ("ready_tag", READY, &[][..]),
        ("rank_tag", OFFER_RANK, &[0, 0, 0, 9][..]),
        ("turn_tag", TURN, &[][..]),
    ] {
        audit.test(
            name,
            16,
            false,
            |rng| {
                classes(rng).map(|key| {
                    let (_, context) = Admission::make_open(route, &key, &retry, 0).unwrap();
                    let mut frame = [0; 64];
                    let n = context.control(kind, payload, &mut frame).unwrap();
                    (context, frame, n)
                })
            },
            |(context, frame, n)| {
                black_box(context.check(kind, &frame[..*n]).unwrap());
            },
        );
    }
    audit.test(
        "fragment_tag",
        8,
        false,
        |rng| classes(rng).map(|key| Admission::make_open(route, &key, &retry, 0).unwrap().1),
        |context| {
            let mut frame = [0; 64];
            let n = context
                .fragment(OFFER, &[23; OFFER_LEN], 0, &mut frame)
                .unwrap();
            black_box(&frame[..n]);
        },
    );
    let bits = [b'1'; 256];
    let full = |key| {
        let mut endpoints = transport::Endpoints::new(64, 712);
        endpoints.set_secret(key);
        (
            endpoints,
            transport::Link::new([&bits, &bits], 64, 0, false),
        )
    };
    audit.test(
        "full_ranked_scheduler",
        1,
        false,
        |rng| classes(rng).map(full),
        |(endpoints, link)| {
            assert_eq!(
                black_box(endpoints.handshake(link, Policy::Rateless)),
                "complete"
            )
        },
    );
    audit.test(
        "traffic_receipt",
        1,
        false,
        |rng| {
            classes(rng).map(|key| {
                let (mut endpoints, mut link) = full(key);
                assert_eq!(endpoints.handshake(&mut link, Policy::Rateless), "complete");
                let channel = endpoints.client.channel().unwrap();
                channel.ratchet().unwrap();
                let mut record = [0; 64];
                let n = channel.seal(b"fixed payload", &mut record).unwrap();
                let back = endpoints
                    .gateway
                    .session(transport::TICK, &endpoints.peer)
                    .unwrap()
                    .channel()
                    .unwrap();
                back.open(&mut record[..n]).unwrap();
                (endpoints, record)
            })
        },
        |(endpoints, _)| {
            let receipt = endpoints
                .gateway
                .session(transport::TICK, &endpoints.peer)
                .unwrap()
                .channel()
                .unwrap()
                .receipt();
            endpoints
                .client
                .channel()
                .unwrap()
                .acknowledge(black_box(&receipt))
                .unwrap();
        },
    );
    audit.test(
        "lease_receipt",
        1,
        false,
        |rng| {
            classes(rng).map(|key| {
                use pq_slipstream::lease::{Encoding, VolatileStore, MAX_RECEIPT, MAX_REPORT};
                let (mut ep, mut link) = full(key);
                assert_eq!(ep.handshake(&mut link, Policy::Rateless), "complete");
                let mut client = ep
                    .client
                    .take_lease(&ep.peer, 31, 50, Encoding::Compact)
                    .unwrap();
                let mut server = ep
                    .gateway
                    .session(transport::TICK, &ep.peer)
                    .unwrap()
                    .take_lease(&ep.peer, 31, 50, Encoding::Compact)
                    .unwrap();
                let mut tx = VolatileStore::new(&mut client).unwrap();
                let mut rx = VolatileStore::new(&mut server).unwrap();
                let mut report = [0; MAX_REPORT];
                let mut receipt = [0; MAX_RECEIPT];
                let (n, _) = client.report(&mut tx, 1, &[6; 12], &mut report).unwrap();
                let n = server
                    .receive(&mut rx, 1, &report[..n], &mut receipt)
                    .unwrap();
                (client, tx, receipt, n)
            })
        },
        |(client, tx, receipt, n)| {
            client
                .acknowledge(tx, 1, black_box(&receipt[..*n]))
                .unwrap();
        },
    );
    audit.test(
        "confirmation_tag",
        32,
        false,
        |rng| {
            classes(rng).map(|key| {
                let (mut ep, mut link) = full(key);
                assert_eq!(ep.handshake(&mut link, Policy::Rateless), "complete");
                let finish = ep.client.finish().unwrap();
                (ep, finish)
            })
        },
        |(endpoints, finish)| {
            let server = endpoints
                .gateway
                .session(transport::TICK, &endpoints.peer)
                .unwrap();
            black_box(server.accept_finish(black_box(finish)).unwrap());
        },
    );
}
