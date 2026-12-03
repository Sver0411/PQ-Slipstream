//! One-step refinement at every reachable bounded ghost state, using the
//! compiled production window (64). The Python model uses width 3 so sequence
//! 0 can age out at top 3. With four sequence numbers the production window
//! retains all current-epoch history; the companion boundary tests exercise
//! ages 63, 64 and 65. Both checks visit 5,572 states and attempt 40,196
//! authentic deliveries. The production width admits 848 additional unseen
//! records at age 3. This check covers one independently keyed direction.
extern crate std;
use self::std::collections::{HashSet, VecDeque};
use super::*;

const EPOCHS: usize = 3;
const SEQS: usize = 4;

#[derive(Copy, Clone, Debug, Hash, PartialEq, Eq, Default)]
struct Ghost {
    tx: usize,
    rx: usize,
    waiting: bool,
    sent: [usize; EPOCHS],
    published: u8,
    seen: u8,
}

impl Ghost {
    fn window(&self) -> Window {
        // Derive the expected concrete window from the untruncated ghost set.
        let top = (0..SEQS)
            .rev()
            .find(|seq| self.seen & (1 << seq) != 0)
            .unwrap_or(0);
        let bits = (0..=top)
            .filter(|seq| self.seen & (1 << seq) != 0)
            .map(|seq| 1u64 << (top - seq))
            .sum();
        Window {
            top: top as u64,
            bits,
        }
    }

    fn delivered(self, epoch: usize, seq: usize) -> Result<Self> {
        if !(self.rx..=self.rx + 1).contains(&epoch) {
            return Err(Error::Epoch);
        }
        let prior = if epoch == self.rx { self.seen } else { 0 };
        if prior & (1 << seq) != 0 {
            return Err(Error::Replay);
        }
        Ok(Self {
            rx: epoch,
            seen: prior | (1 << seq),
            ..self
        })
    }
}

fn payload(epoch: usize, seq: usize) -> [u8; 4] {
    [b'R', epoch as u8, seq as u8, b'!']
}

struct Fixtures {
    keys: [Key; EPOCHS],
    reverse_key: Key,
    packets: [[Frame; SEQS]; EPOCHS],
    receipts: [[u8; 21]; EPOCHS],
}

impl Fixtures {
    fn build() -> Self {
        let master = [0x32; 32];
        let mut keys = [[0; 32]; EPOCHS];
        keys[0] = hmac_parts(&master, &[b"PQS1/c2s"]);
        for e in 1..EPOCHS {
            keys[e] = hmac_parts(&keys[e - 1], &[b"PQS1/next-epoch"]);
        }
        let mut f = Self {
            keys,
            reverse_key: hmac_parts(&master, &[b"PQS1/s2c"]),
            packets: [[[0; FRAME_BYTES]; SEQS]; EPOCHS],
            receipts: [[0; 21]; EPOCHS],
        };
        let (mut tx, mut rx) = endpoints();
        let initial = Ghost::default();
        f.check_sender(&tx, initial);
        f.check_receiver(&rx, initial);
        for e in 0..EPOCHS {
            if e > 0 {
                tx.ratchet().unwrap();
            }
            for j in 0..SEQS {
                let bytes = &mut f.packets[e][j];
                assert_eq!(tx.seal(&payload(e, j), bytes).unwrap(), FRAME_BYTES);
                assert_eq!(bytes[0], RECORD);
                assert_eq!(&bytes[1..5], &(e as u32).to_be_bytes());
                assert_eq!(&bytes[5..13], &(j as u64).to_be_bytes());
            }
            let mut trigger = f.packets[e][0];
            assert_eq!(rx.open(&mut trigger).unwrap(), payload(e, 0));
            f.receipts[e] = rx.receipt();
            tx.acknowledge(&f.receipts[e]).unwrap();
        }
        f
    }

    fn sender(&self, g: Ghost) -> Channel {
        Channel {
            tx: self.keys[g.tx],
            rx: self.reverse_key,
            tx_epoch: g.tx as u32,
            rx_epoch: 0,
            next_sequence: g.sent[g.tx] as u64,
            window: Window::default(),
            waiting: g.waiting,
            mtu: 64,
        }
    }
    fn receiver(&self, g: Ghost) -> Channel {
        Channel {
            tx: self.reverse_key,
            rx: self.keys[g.rx],
            tx_epoch: 0,
            rx_epoch: g.rx as u32,
            next_sequence: 0,
            window: g.window(),
            waiting: false,
            mtu: 64,
        }
    }
    fn check_sender(&self, channel: &Channel, expect: Ghost) {
        let reference = self.sender(expect);
        assert_eq!(tx_snapshot(channel), tx_snapshot(&reference));
        assert_eq!(rx_snapshot(channel), rx_snapshot(&reference));
        assert_eq!(channel.mtu, reference.mtu);
    }
    fn check_receiver(&self, channel: &Channel, expect: Ghost) {
        let reference = self.receiver(expect);
        assert_eq!(rx_snapshot(channel), rx_snapshot(&reference));
        assert_eq!(tx_snapshot(channel), tx_snapshot(&reference));
        assert_eq!(channel.mtu, reference.mtu);
    }
}

#[derive(Default, Debug)]
struct Counts {
    states: usize,
    sends: usize,
    ratchet_attempts: usize,
    publications: usize,
    receipt_attempts: usize,
    record_attempts: usize,
    accepted: usize,
    duplicates: usize,
    rollbacks: usize,
    malformed: usize,
    promotions: usize,
}

#[test]
fn bounded_traffic_refines_production_transitions() {
    let f = Fixtures::build();
    let initial = Ghost::default();
    let mut visited = HashSet::from([initial]);
    let mut work = VecDeque::from([initial]);
    let mut counts = Counts::default();
    let mut malformed_rx = HashSet::new();
    let mut malformed_tx = HashSet::new();
    while let Some(s) = work.pop_front() {
        counts.states += 1;
        let mut enqueue = |next: Ghost| {
            assert!(next.rx <= next.tx && next.tx - next.rx <= 1);
            assert!(next.rx == next.tx || next.waiting);
            if visited.insert(next) {
                work.push_back(next);
            }
        };

        if s.sent[s.tx] < SEQS {
            counts.sends += 1;
            let seq = s.sent[s.tx];
            let mut next = s;
            next.sent[s.tx] += 1;
            let mut tx = f.sender(s);
            let mut data = [0; FRAME_BYTES];
            assert_eq!(
                tx.seal(&payload(s.tx, seq), &mut data).unwrap(),
                FRAME_BYTES
            );
            assert_eq!(data, f.packets[s.tx][seq]);
            f.check_sender(&tx, next);
            enqueue(next);
        }
        if s.waiting || s.tx + 1 < EPOCHS {
            counts.ratchet_attempts += 1;
            let mut tx = f.sender(s);
            if s.waiting {
                assert_eq!(tx.ratchet(), Err(Error::Epoch));
                f.check_sender(&tx, s);
            } else {
                tx.ratchet().unwrap();
                let next = Ghost {
                    tx: s.tx + 1,
                    waiting: true,
                    ..s
                };
                f.check_sender(&tx, next);
                enqueue(next);
            }
        }

        // Re-publishing the same receipt emits the same bytes and is a network self-loop.
        let rx = f.receiver(s);
        counts.publications += 1;
        assert_eq!(rx.receipt(), f.receipts[s.rx]);
        f.check_receiver(&rx, s);
        enqueue(Ghost {
            published: s.published | (1 << s.rx),
            ..s
        });

        for e in 0..EPOCHS {
            if s.published & (1 << e) != 0 {
                counts.receipt_attempts += 1;
                let mut tx = f.sender(s);
                if e == s.tx {
                    assert_eq!(s.rx, e);
                    tx.acknowledge(&f.receipts[e]).unwrap();
                    let next = Ghost {
                        waiting: false,
                        ..s
                    };
                    f.check_sender(&tx, next);
                    enqueue(next);
                } else {
                    assert_eq!(tx.acknowledge(&f.receipts[e]), Err(Error::Auth));
                    f.check_sender(&tx, s);
                }
                // Rejected receipt transitions factor through sender epoch/key and waiting bit.
                if malformed_tx.insert((s.tx, s.waiting, e)) {
                    for field in [0, 4, 20] {
                        let mut bad = f.receipts[e];
                        bad[field] ^= 1;
                        let mut sender = f.sender(s);
                        assert_eq!(sender.acknowledge(&bad), Err(Error::Auth));
                        f.check_sender(&sender, s);
                        counts.malformed += 1;
                    }
                }
            }

            for seq in 0..s.sent[e] {
                counts.record_attempts += 1;
                let expected = s.delivered(e, seq);
                let mut receiver = f.receiver(s);
                let mut frame = f.packets[e][seq];
                match expected {
                    Ok(next) => {
                        counts.accepted += 1;
                        counts.promotions += usize::from(e > s.rx);
                        assert_eq!(receiver.open(&mut frame).unwrap(), payload(e, seq));
                        f.check_receiver(&receiver, next);
                        enqueue(next);
                    }
                    Err(reason) => {
                        counts.duplicates += usize::from(reason == Error::Replay);
                        counts.rollbacks += usize::from(reason == Error::Epoch);
                        assert_eq!(receiver.open(&mut frame), Err(reason));
                        assert_eq!(frame, f.packets[e][seq]);
                        f.check_receiver(&receiver, s);
                    }
                }
                // Packet rejection reads only the receiver key/epoch and the window;
                // other states with the same projection give the same concrete call.
                if malformed_rx.insert((s.rx, s.seen, e, seq)) {
                    for field in [0, 4, 12, 13, FRAME_BYTES - 1] {
                        let mut malformed = f.packets[e][seq];
                        malformed[field] ^= 1;
                        let saved = malformed;
                        let mut receiver = f.receiver(s);
                        // The epoch and replay filters run before AEAD authentication.
                        let reason = match field {
                            0 => Error::Format,
                            4 => s.delivered(e ^ 1, seq).err().unwrap_or(Error::Auth),
                            12 => s.delivered(e, seq ^ 1).err().unwrap_or(Error::Auth),
                            _ => expected.err().unwrap_or(Error::Auth),
                        };
                        assert_eq!(receiver.open(&mut malformed), Err(reason));
                        assert_eq!(malformed, saved);
                        f.check_receiver(&receiver, s);
                        counts.malformed += 1;
                    }
                }
            }
        }
    }
    assert_eq!(counts.states, 5572);
    assert_eq!(counts.record_attempts, 40196);
    assert_eq!(counts.receipt_attempts, 9806);
    assert!(counts.duplicates > 0 && counts.rollbacks > 0 && counts.promotions > 0);
    assert_eq!(
        counts.record_attempts,
        counts.accepted + counts.duplicates + counts.rollbacks
    );
    std::println!("production traffic refinement {counts:?}");
}
