//! Offline conformance driver. One input line contains MTU and two directional
//! success-bit tapes. Packet lengths and authenticated feedback come from the core.
use pq_slipstream::{
    handshake::{Client, Server},
    wire::{Guard, Route, OFFER_LEN, PARITY, REPLY_LEN},
};
use std::io::{self, BufRead};

const ATTEMPTS: usize = 6;

// Fixed test-only secrets. Every case constructs fresh, isolated endpoints.
const PSK: [u8; 32] = [50; 32];
const PEER: [u8; 16] = [18; 16];

struct Link<'a> {
    tapes: [&'a [u8]; 2],
    used: [usize; 2],
    bytes: usize,
    repeats: usize,
    mtu: usize,
}

impl Link<'_> {
    fn deliver(&mut self, direction: usize, packet: &[u8]) -> bool {
        assert!(!packet.is_empty() && packet.len() <= self.mtu);
        let bit = self.tapes[direction][self.used[direction]];
        self.used[direction] += 1;
        self.bytes += packet.len();
        match bit {
            b'1' => true,
            b'0' => false,
            _ => panic!("invalid trace bit"),
        }
    }

    fn round(&mut self, attempt: usize) {
        self.repeats += usize::from(attempt != 0);
    }
}

struct Endpoints {
    route: Route,
    client: Client,
    server: Server,
    guard: Guard,
}

impl Endpoints {
    fn flight(&mut self, link: &mut Link, reply: bool) -> bool {
        let dir = usize::from(reply);
        let count = self.route.count(if reply { REPLY_LEN } else { OFFER_LEN });
        let full = (1u32 << count) - 1;
        let mut pending = full;
        let mut frame = [0u8; 256];
        for attempt in 0..ATTEMPTS {
            link.round(attempt);
            let mut heard = false;
            let data = (0..count)
                .filter(|i| pending & (1 << i) != 0)
                .map(|i| i as u8);
            let parity = (attempt == 0).then_some(PARITY);
            for index in data.chain(parity) {
                let n = if reply {
                    self.server.reply(index, &mut frame)
                } else {
                    self.client.offer(index, &mut frame)
                }
                .unwrap();
                let packet = &frame[..n];
                if link.deliver(dir, packet) {
                    heard = true;
                    if reply {
                        self.client.accept_reply(packet).unwrap();
                    } else {
                        self.server
                            .accept_offer(packet, &[71; 32], &[72; 32])
                            .unwrap();
                    }
                }
            }
            if !heard {
                continue;
            }
            let n = if reply {
                self.client.reply_ack(&mut frame)
            } else {
                self.server.offer_ack(&mut frame)
            }
            .unwrap();
            let ack = &frame[..n];
            if link.deliver(1 - dir, ack) {
                let bitmap = if reply {
                    self.server.reply_ack(ack)
                } else {
                    self.client.offer_ack(ack)
                }
                .unwrap();
                pending = full ^ bitmap;
                if pending == 0 {
                    return true;
                }
            }
        }
        false
    }

    fn handshake(&mut self, link: &mut Link) -> &'static str {
        let hello = self.client.hello();
        let mut open = None;
        for i in 0..ATTEMPTS {
            link.round(i);
            if link.deliver(0, &hello) {
                let retry = self.guard.challenge(&PEER, 1, &hello).unwrap();
                if link.deliver(1, &retry) {
                    open = Some(self.client.open(&PSK, &retry, 0).unwrap());
                    break;
                }
            }
        }
        let Some(open) = open else { return "hello" };
        let mut ready = false;
        let mut frame = [0u8; 256];
        for i in 0..ATTEMPTS {
            link.round(i);
            if link.deliver(0, &open) {
                let n = self
                    .server
                    .admit(&self.guard, &PEER, 1, &PSK, &open, &mut frame)
                    .unwrap();
                if link.deliver(1, &frame[..n]) {
                    self.client
                        .ready(&frame[..n], &[31; 32], &[32; 32], &[33; 32])
                        .unwrap();
                    ready = true;
                    break;
                }
            }
        }
        if !ready {
            return "open";
        }
        if !self.flight(link, false) {
            return "offer";
        }
        if !self.flight(link, true) {
            return "reply";
        }
        let fin = self.client.finish().unwrap();
        for i in 0..ATTEMPTS {
            link.round(i);
            if link.deliver(0, &fin) {
                let done = self.server.accept_finish(&fin).unwrap();
                if link.deliver(1, &done) {
                    self.client.accept_done(&done).unwrap();
                    // Verify agreement on an application record outside measured traffic.
                    let body = b"conformance";
                    let n = self
                        .client
                        .channel()
                        .unwrap()
                        .seal(body, &mut frame)
                        .unwrap();
                    assert_eq!(
                        self.server
                            .channel()
                            .unwrap()
                            .open(&mut frame[..n])
                            .unwrap(),
                        body
                    );
                    return "complete";
                }
            }
        }
        "finish"
    }
}

fn main() {
    for line in io::stdin().lock().lines() {
        let line = line.unwrap();
        let mut fields = line.split_whitespace();
        let mtu: usize = fields.next().unwrap().parse().unwrap();
        let tapes = [
            fields.next().unwrap().as_bytes(),
            fields.next().unwrap().as_bytes(),
        ];
        assert!(fields.next().is_none());
        let mut link = Link {
            tapes,
            used: [0, 0],
            bytes: 0,
            repeats: 0,
            mtu,
        };
        let route = Route::new(mtu, [19; 16]).unwrap();
        let mut endpoints = Endpoints {
            route,
            client: Client::new_legacy(route),
            server: Server::new_legacy(),
            guard: Guard::new([20; 32]),
        };
        let terminal = endpoints.handshake(&mut link);
        println!(
            "{terminal} {} {} {} {}",
            link.used[0], link.used[1], link.bytes, link.repeats
        );
    }
}
