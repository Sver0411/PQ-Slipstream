//! Deterministic host harness. The allocator hook counts all calling-thread operations
//! between two snapshots in this single-threaded executable.
use pq_slipstream::{
    handshake::{Client, Server},
    wire::*,
};
use std::{
    alloc::{GlobalAlloc, Layout, System},
    sync::atomic::{AtomicUsize, Ordering},
};
struct Count;
static ALLOCS: AtomicUsize = AtomicUsize::new(0);
unsafe impl GlobalAlloc for Count {
    unsafe fn alloc(&self, l: Layout) -> *mut u8 {
        ALLOCS.fetch_add(1, Ordering::Relaxed);
        unsafe { System.alloc(l) }
    }
    unsafe fn dealloc(&self, p: *mut u8, l: Layout) {
        unsafe { System.dealloc(p, l) }
    }
    unsafe fn realloc(&self, p: *mut u8, l: Layout, n: usize) -> *mut u8 {
        ALLOCS.fetch_add(1, Ordering::Relaxed);
        unsafe { System.realloc(p, l, n) }
    }
}
#[global_allocator]
static ALLOC: Count = Count;

struct Rng(u64);
impl Rng {
    fn u(&mut self) -> u64 {
        self.0 = self.0.wrapping_add(0x9e3779b97f4a7c15);
        let mut x = self.0;
        x = (x ^ (x >> 30)).wrapping_mul(0xbf58476d1ce4e5b9);
        x = (x ^ (x >> 27)).wrapping_mul(0x94d049bb133111eb);
        x ^ (x >> 31)
    }
    fn bytes<const N: usize>(&mut self) -> [u8; N] {
        let mut a = [0; N];
        for c in a.chunks_mut(8) {
            c.copy_from_slice(&self.u().to_le_bytes()[..c.len()]);
        }
        a
    }
    fn pick(&mut self, n: usize) -> usize {
        self.u() as usize % n
    }
}
fn trace(seed: u64) {
    let mut r = Rng(seed);
    let route = Route::new([64, 128, 256][r.pick(3)], r.bytes()).unwrap();
    let mut c = Client::new_legacy(route);
    let mut s = Server::new_legacy();
    let mut g = Guard::new(r.bytes());
    let peer: Peer = r.bytes();
    let psk: Key = r.bytes();
    let ca: Key = r.bytes();
    let d = r.bytes();
    let z = r.bytes();
    let sa = r.bytes();
    let m = r.bytes();
    let mut frame = [0; 256];
    let mut other = [0; 256];
    let tick = (seed as u32).saturating_add(1);
    let hello = c.hello();
    let retry = g.challenge(&peer, tick, &hello).unwrap();
    let open = c.open(&psk, &retry, 0).unwrap();
    let mut bad = open;
    let i = r.pick(61);
    bad[i] ^= 1 << r.pick(8);
    assert!(s.admit(&g, &peer, tick, &psk, &bad, &mut frame).is_err());
    assert!(s
        .admit(&g, &peer, tick + 1, &psk, &open, &mut frame)
        .is_err());
    let mut alien = peer;
    alien[0] ^= 1;
    assert!(s.admit(&g, &alien, tick, &psk, &open, &mut frame).is_err());
    assert!(!s.occupied());
    let n = s.admit(&g, &peer, tick, &psk, &open, &mut frame).unwrap();
    c.ready(&frame[..n], &ca, &d, &z).unwrap();
    assert!(s.channel().is_err());
    for reply in [false, true] {
        let count = route.count(if reply { REPLY_LEN } else { OFFER_LEN });
        let mut order = [0; 32];
        for (i, j) in order[..count].iter_mut().enumerate() {
            *j = i as u8;
        }
        for i in (1..count).rev() {
            order.swap(i, r.pick(i + 1));
        }
        // Omit one body fragment, deliver parity at a random position and duplicate traffic.
        let hole = r.pick(count);
        let parity_at = r.pick(count);
        order[hole] = PARITY;
        order.swap(hole, parity_at);
        for (j, &index) in order[..count].iter().enumerate() {
            let n = if reply {
                s.reply(index, &mut frame)
            } else {
                c.offer(index, &mut frame)
            }
            .unwrap();
            other[..n].copy_from_slice(&frame[..n]);
            other[r.pick(n)] ^= 1 << r.pick(8);
            let mut receive = |p: &[u8]| {
                if reply {
                    c.accept_reply(p)
                } else {
                    s.accept_offer(p, &sa, &m)
                }
            };
            assert!(receive(&other[..n]).is_err());
            assert!(receive(&frame[..r.pick(n)]).is_err());
            assert_eq!(receive(&frame[..n]).unwrap(), j + 1 == count);
            if r.u() & 1 != 0 {
                assert_eq!(receive(&frame[..n]).unwrap(), j + 1 == count);
            }
            let n = if reply {
                c.reply_ack(&mut frame)
            } else {
                s.offer_ack(&mut frame)
            }
            .unwrap();
            let bits = if reply {
                s.reply_ack(&frame[..n])
            } else {
                c.offer_ack(&frame[..n])
            }
            .unwrap();
            assert_eq!(
                bits.count_ones() as usize,
                if j + 1 == count {
                    count
                } else {
                    j + 1 - usize::from(j >= parity_at)
                }
            );
        }
    }
    let finish = c.finish().unwrap();
    let mut bad = finish;
    bad[r.pick(36)] ^= 1;
    assert!(s.accept_finish(&bad).is_err());
    let done = s.accept_finish(&finish).unwrap();
    assert_eq!(done, s.accept_finish(&finish).unwrap());
    assert!(c.accept_done(&finish).is_err());
    assert!(c.channel().is_err());
    c.accept_done(&done).unwrap();
    let (cc, ss) = (c.channel().unwrap(), s.channel().unwrap());
    let msg = r.bytes::<19>();
    for reverse in [false, true] {
        let (tx, rx) = if reverse {
            (&mut *ss, &mut *cc)
        } else {
            (&mut *cc, &mut *ss)
        };
        let n = tx.seal(&msg, &mut frame).unwrap();
        let delayed = frame;
        let n2 = tx.seal(&msg, &mut other).unwrap();
        assert_eq!(rx.open(&mut other[..n2]).unwrap(), msg);
        let i = r.pick(n);
        frame[i] ^= 1;
        assert!(rx.open(&mut frame[..n]).is_err());
        frame = delayed;
        assert_eq!(rx.open(&mut frame[..n]).unwrap(), msg);
        frame = delayed;
        assert_eq!(rx.open(&mut frame[..n]), Err(Error::Replay));
        let old_ack = rx.receipt();
        tx.ratchet().unwrap();
        assert!(tx.ratchet().is_err());
        assert!(tx.acknowledge(&old_ack).is_err());
        let n = tx.seal(&msg, &mut frame).unwrap();
        let newer = frame;
        frame[n - 1] ^= 1;
        assert!(rx.open(&mut frame[..n]).is_err());
        assert_eq!(rx.epochs().1, 0);
        frame = newer;
        assert_eq!(rx.open(&mut frame[..n]).unwrap(), msg);
        frame = delayed;
        assert!(rx.open(&mut frame[..n]).is_err());
        tx.acknowledge(&rx.receipt()).unwrap();
        tx.ratchet().unwrap();
    }
}
fn flood() {
    let mut g = Guard::with_puzzles([42; 32]);
    let mut s = Server::new_legacy();
    let mut out = [0; 256];
    let mut bytes = 0;
    for i in 0u32..10_000 {
        let mut peer = [0; 16];
        peer[..4].copy_from_slice(&i.to_be_bytes());
        let hello = Route::new(64, peer).unwrap().hello();
        let retry = g.challenge(&peer, 1, &hello).unwrap();
        bytes += retry.len();
        assert_eq!(
            retry[24],
            match i {
                0..=31 => 0,
                32..=127 => 4,
                128..=511 => 8,
                _ => 12,
            }
        );
        let mut forged = [0; 61];
        forged[..41].copy_from_slice(&retry);
        forged[0] = OPEN;
        assert!(s.admit(&g, &peer, 1, &[7; 32], &forged, &mut out).is_err());
        assert!(!s.occupied());
    }
    assert_eq!(bytes, 410_000);
    println!("compiled guard: 10000 HELLO, 640000 bytes in, 410000 out; 10000 invalid OPEN, zero admissions");
}
fn main() {
    let traces = std::env::args()
        .nth(1)
        .map(|x| x.parse().unwrap())
        .unwrap_or(20_001u64);
    flood();
    let before = ALLOCS.load(Ordering::Relaxed);
    for i in 0..traces {
        trace(i);
    }
    let delta = ALLOCS.load(Ordering::Relaxed) - before;
    assert_eq!(delta, 0);
    println!("{traces} completed hybrid handshake traces, {delta} heap allocations, 0 invariant failures");
}
