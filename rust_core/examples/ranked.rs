//! Replay packet-slot tapes through the compiled endpoints and the lease core.
#[path = "support/transport.rs"]
mod transport;

use pq_slipstream::{
    lease::{Encoding, Lease, Store, VolatileStore, MAX_RECEIPT, MAX_REPORT},
    schedule::Policy,
};
use std::io::{self, BufRead};
use transport::{Endpoints, Link, Packet, TICK};

fn policy(s: &str) -> Policy {
    match s {
        "retained" => Policy::Retained,
        "xor" => Policy::Xor,
        "fixed" => Policy::Fixed,
        "rateless" => Policy::Rateless,
        _ => panic!("unknown recovery policy"),
    }
}

struct Wake {
    client: Lease,
    server: Lease,
    send: VolatileStore,
    recv: VolatileStore,
    report: [u8; MAX_REPORT],
    receipt: [u8; MAX_RECEIPT],
}
impl Wake {
    fn new(endpoints: &mut Endpoints, generation: u64, encoding: Encoding) -> Self {
        let peer = endpoints.peer;
        let mut client = endpoints
            .client
            .take_lease(&peer, generation, 500, encoding)
            .unwrap();
        let mut server = endpoints
            .gateway
            .session(TICK, &peer)
            .unwrap()
            .take_lease(&peer, generation, 500, encoding)
            .unwrap();
        Self {
            send: VolatileStore::new(&mut client).unwrap(),
            recv: VolatileStore::new(&mut server).unwrap(),
            client,
            server,
            report: [0; MAX_REPORT],
            receipt: [0; MAX_RECEIPT],
        }
    }

    // One event represents a scheduled sample even if its predecessor is pending.
    fn send(&mut self, link: &mut Link, now: u64) -> (bool, bool, usize, bool) {
        let before = self.send.load().unwrap().revision() as usize
            + self.recv.load().unwrap().revision() as usize;
        let (n, staged) = self
            .client
            .report(&mut self.send, now, &[now as u8; 12], &mut self.report)
            .unwrap();
        let mut received = false;
        for _ in 0..4 {
            if link.send(0, &self.report[..n], Packet::Telemetry) {
                let n = self
                    .server
                    .receive(&mut self.recv, now, &self.report[..n], &mut self.receipt)
                    .unwrap();
                if let Some(event) = self.server.event(&mut self.recv).unwrap() {
                    self.server.delivered(&mut self.recv, &event.id).unwrap();
                }
                if link.send(1, &self.receipt[..n], Packet::Telemetry) {
                    self.client
                        .acknowledge(&mut self.send, now, &self.receipt[..n])
                        .unwrap();
                    received = true;
                    break;
                }
            } else {
                link.idle();
            }
        }
        (
            received && staged,
            !staged,
            self.send.load().unwrap().revision() as usize
                + self.recv.load().unwrap().revision() as usize
                - before,
            received,
        )
    }
}

fn wakes(mtu: usize, seed: u64, arm: &str, tapes: [&[u8]; 2]) {
    let mut lease = None;
    let mut generation = 0;
    let quota = match arm {
        "fresh" => 1,
        "compact8" => 8,
        _ => 32,
    };
    let encoding = if arm == "wide" {
        Encoding::Wide
    } else {
        Encoding::Compact
    };
    let recovery = if arm == "coded_resume" {
        Policy::Rateless
    } else {
        Policy::Retained
    };
    let mut admitted = 0;
    let mut acked = 0;
    let mut timely = 0;
    let mut late = 0;
    let mut skipped = 0;
    let mut bytes = 0;
    let mut commits = 0;
    let mut provisioning = 0;
    let mut packets = 0;
    for wake in 0..32 {
        let offset = wake * 256;
        let mut link = Link::new(
            [
                &tapes[0][offset..offset + 256],
                &tapes[1][offset..offset + 256],
            ],
            mtu,
            0,
            false,
        );
        if lease.is_none() {
            let mut endpoints =
                Endpoints::new(mtu, seed.wrapping_mul(32).wrapping_add(wake as u64));
            if endpoints.handshake(&mut link, recovery) == "complete" {
                generation += 1;
                lease = Some(Wake::new(&mut endpoints, generation, encoding));
                admitted += 1;
                provisioning += 2;
                acked = 0;
            }
        }
        if let Some(live) = &mut lease {
            let (on_time, deferred, writes, received) = live.send(&mut link, wake as u64);
            timely += usize::from(on_time);
            late += usize::from(received && !on_time);
            skipped += usize::from(deferred);
            commits += writes;
            acked += usize::from(received);
            if arm == "fresh" || acked == quota {
                lease = None;
            }
        } else {
            skipped += 1;
        }
        bytes += link.bytes;
        packets += link.sent.iter().sum::<usize>();
    }
    println!("{timely},{late},{skipped},{bytes},{packets},{admitted},{commits},{provisioning}");
}

fn main() {
    for line in io::stdin().lock().lines() {
        let line = line.unwrap();
        let fields: Vec<_> = line.split_whitespace().collect();
        let mtu = fields[1].parse().unwrap();
        let seed = fields[2].parse().unwrap();
        let tapes = [fields[5].as_bytes(), fields[6].as_bytes()];
        assert_eq!(tapes[0].len(), tapes[1].len());
        if fields[0] == "wake" {
            wakes(mtu, seed, fields[3], tapes);
            continue;
        }
        let mut link = Link::new(
            tapes,
            mtu,
            fields[4].parse().unwrap(),
            fields[0] == "no_done",
        );
        if fields[0] == "all_feedback" {
            link.suppress_completion();
        }
        if fields.get(7) == Some(&"fingerprint") {
            link.digest = Some(0xcbf2_9ce4_8422_2325);
        }
        let mut endpoints = Endpoints::new(mtu, seed);
        if fields[0] == "auth_retry" {
            endpoints.use_authenticated_retry();
        }
        let terminal = endpoints.handshake(&mut link, policy(fields[3]));
        print!(
            "{terminal},{},{},{},{},{}",
            link.slot, link.sent[0], link.sent[1], link.bytes, link.repairs
        );
        if let Some(hash) = link.digest {
            let [hello, open, turn, finish] = link.attempts;
            let idle = link.slot - link.sent.iter().sum::<usize>();
            print!(",{hello},{open},{turn},{finish},{idle},{hash:016x}");
        }
        println!();
    }
}
