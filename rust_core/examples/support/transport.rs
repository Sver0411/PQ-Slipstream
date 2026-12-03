use pq_slipstream::{
    admission::Gateway,
    handshake::Client,
    schedule::{Flight, Policy, BURST},
    wire::{Peer, Route, OFFER_LEN, REPLY_LEN},
};

const RETRIES: usize = 8;
pub const TICK: u32 = 1;
const PEER: Peer = [19; 16];

#[derive(Clone, Copy)]
pub enum Packet {
    Data,
    Rank,
    Complete,
    Control,
    FinalReceipt,
    Telemetry,
}

pub struct Link<'a> {
    tapes: [&'a [u8]; 2],
    pub mtu: usize,
    pub slot: usize,
    pub sent: [usize; 2],
    pub bytes: usize,
    pub repairs: usize,
    pub attempts: [usize; 4],
    pub digest: Option<u64>,
    blackout: usize,
    final_outage: bool,
    complete_blackout: bool,
    flight_start: usize,
}

impl<'a> Link<'a> {
    pub fn new(tapes: [&'a [u8]; 2], mtu: usize, blackout: usize, final_outage: bool) -> Self {
        Self {
            tapes,
            mtu,
            slot: 0,
            sent: [0; 2],
            bytes: 0,
            repairs: 0,
            attempts: [0; 4],
            digest: None,
            blackout,
            final_outage,
            complete_blackout: false,
            flight_start: 0,
        }
    }

    pub fn suppress_completion(&mut self) {
        self.complete_blackout = true;
    }

    pub fn idle(&mut self) {
        if self.slot < self.tapes[0].len() {
            self.slot += 1;
        }
    }

    fn running(&self) -> bool {
        self.slot < self.tapes[0].len()
    }

    pub fn send(&mut self, direction: usize, packet: &[u8], class: Packet) -> bool {
        if !self.running() {
            return false;
        }
        assert!(!packet.is_empty() && packet.len() <= self.mtu);
        if let Some(hash) = &mut self.digest {
            for byte in (self.slot as u32)
                .to_be_bytes()
                .into_iter()
                .chain([direction as u8])
                .chain((packet.len() as u16).to_be_bytes())
                .chain(packet.iter().copied())
            {
                *hash = (*hash ^ u64::from(byte)).wrapping_mul(0x100_0000_01b3);
            }
        }
        let bit = self.tapes[direction][self.slot];
        self.sent[direction] += 1;
        self.bytes += packet.len();
        let suppressed = ((matches!(class, Packet::Rank)
            || self.complete_blackout && matches!(class, Packet::Complete))
            && self.slot - self.flight_start < self.blackout)
            || (matches!(class, Packet::FinalReceipt) && self.final_outage);
        self.idle();
        bit == b'1' && !suppressed
    }
}

pub struct Endpoints {
    route: Route,
    pub peer: Peer,
    pub client: Client,
    pub gateway: Gateway<1>,
    seed: u64,
    secret: Option<[u8; 32]>,
    authenticated_retry: bool,
}

impl Endpoints {
    pub fn new(mtu: usize, seed: u64) -> Self {
        let mut nonce = [0u8; 16];
        nonce[..8].copy_from_slice(&seed.to_be_bytes());
        let route = Route::new(mtu, nonce).unwrap();
        Self {
            route,
            seed,
            secret: None,
            authenticated_retry: false,
            peer: PEER,
            client: Client::new(route),
            gateway: Gateway::new([20; 32], false),
        }
    }

    #[allow(dead_code)]
    pub fn set_secret(&mut self, secret: [u8; 32]) {
        self.secret = Some(secret);
    }

    #[allow(dead_code)]
    pub fn use_authenticated_retry(&mut self) {
        self.authenticated_retry = true;
    }

    // Domain-separated deterministic fixtures. Never use these as real coins.
    fn key(&self, role: u8) -> [u8; 32] {
        if let Some(secret) = self.secret.filter(|_| role != 2) {
            return pq_slipstream::primitives::hmac_parts(&secret, &[b"timing fixture", &[role]]);
        }
        pq_slipstream::primitives::sha256_parts(&[
            b"ranked fixture",
            &self.seed.to_be_bytes(),
            &[role],
        ])
    }

    fn flight(
        &mut self,
        link: &mut Link,
        policy: Policy,
        reply: bool,
        rank: &mut [u8; 256],
    ) -> bool {
        let dir = usize::from(reply);
        let count = self.route.count(if reply { REPLY_LEN } else { OFFER_LEN });
        let mut flight = Flight::new(policy, count).unwrap();
        let (scalar, message) = (self.key(4), self.key(5));
        let server = self.gateway.session(TICK, &self.peer).unwrap();
        let mut frame = [0; 256];
        let mut burst = [0; BURST];
        link.flight_start = link.slot;
        while link.running() {
            let n = flight.burst(&mut burst);
            let mut heard = false;
            for &i in &burst[..n] {
                if !link.running() {
                    return false;
                }
                link.repairs += usize::from(usize::from(i) >= count);
                let n = if reply {
                    server.reply(i, &mut frame)
                } else {
                    self.client.offer(i, &mut frame)
                }
                .unwrap();
                if link.send(dir, &frame[..n], Packet::Data) {
                    heard = true;
                    if reply {
                        self.client.accept_reply(&frame[..n]).unwrap();
                    } else {
                        server.accept_offer(&frame[..n], &scalar, &message).unwrap();
                    }
                }
            }
            if !heard {
                link.idle();
                continue;
            }
            let n = if reply {
                self.client.reply_rank(rank)
            } else {
                server.offer_rank(rank)
            }
            .unwrap();
            let class = if n == 36 {
                Packet::Complete
            } else {
                Packet::Rank
            };
            if link.send(1 - dir, &rank[..n], class) {
                flight
                    .feedback(if reply {
                        server.reply_rank(&rank[..n])
                    } else {
                        self.client.offer_rank(&rank[..n])
                    })
                    .unwrap();
                if flight.complete() {
                    return true;
                }
            }
        }
        false
    }

    pub fn handshake(&mut self, link: &mut Link, policy: Policy) -> &'static str {
        let hello = self.client.hello();
        let mut open = None;
        let psk = [50; 32];
        for _ in 0..RETRIES {
            if !link.running() {
                break;
            }
            link.attempts[0] += 1;
            if link.send(0, &hello, Packet::Control) {
                let retry = self.gateway.challenge(TICK, &self.peer, &hello).unwrap();
                let candidate = self
                    .authenticated_retry
                    .then(|| authenticate_retry(&psk, &retry));
                let wire = candidate.as_ref().map_or(&retry[..], |signed| &signed[..]);
                if link.send(1, wire, Packet::Control) {
                    assert!(candidate
                        .as_ref()
                        .is_none_or(|signed| verify_retry(&psk, signed)));
                    open = Some(self.client.open_bounded(&psk, &retry).unwrap().0);
                    break;
                }
            } else {
                link.idle();
            }
        }
        let Some(open) = open else {
            return "hello";
        };
        let mut admitted = false;
        let mut frame = [0; 256];
        for _ in 0..RETRIES {
            if !link.running() {
                break;
            }
            link.attempts[1] += 1;
            if link.send(0, &open, Packet::Control) {
                let size = self
                    .gateway
                    .admit(TICK, &self.peer, &psk, &open, &mut frame)
                    .unwrap();
                if link.send(1, &frame[..size], Packet::Control) {
                    self.client
                        .ready(&frame[..size], &self.key(1), &self.key(2), &self.key(3))
                        .unwrap();
                    admitted = true;
                    break;
                }
            } else {
                link.idle();
            }
        }
        if !admitted {
            return "open";
        }

        let mut rank = [0; 256];
        if !self.flight(link, policy, false, &mut rank) {
            return "offer_rank";
        }
        let mut turn = [0; 256];
        let size = self.client.turn(&rank[..36], &mut turn).unwrap();
        let server = self.gateway.session(TICK, &self.peer).unwrap();
        let mut turned = false;
        for _ in 0..RETRIES {
            if !link.running() {
                break;
            }
            link.attempts[2] += 1;
            if link.send(0, &turn[..size], Packet::Control) {
                let size = server.accept_turn(&turn[..size], &mut frame).unwrap();
                if link.send(1, &frame[..size], Packet::Control) {
                    self.client.accept_turn_ack(&frame[..size]).unwrap();
                    turned = true;
                    break;
                }
            } else {
                link.idle();
            }
        }
        if !turned {
            return "turn";
        }
        if !self.flight(link, policy, true, &mut rank) {
            return "reply_rank";
        }

        let fin = self.client.finish().unwrap();
        let server = self.gateway.session(TICK, &self.peer).unwrap();
        for _ in 0..RETRIES {
            if !link.running() {
                break;
            }
            link.attempts[3] += 1;
            if link.send(0, &fin, Packet::Control) {
                let done = server.accept_finish(&fin).unwrap();
                if link.send(1, &done, Packet::FinalReceipt) {
                    self.client.accept_done(&done).unwrap();
                    return "complete";
                }
            } else {
                link.idle();
            }
        }
        assert!(self.client.channel().is_err());
        "finish"
    }
}

// Optional evaluation format. OPEN still echoes the 41-byte cookie token.
pub fn authenticate_retry(psk: &[u8; 32], retry: &[u8; 41]) -> [u8; 57] {
    let mut signed = [0; 57];
    signed[..41].copy_from_slice(retry);
    let tag = pq_slipstream::primitives::hmac_parts(psk, &[b"PQS1/retry-evaluation", retry]);
    signed[41..].copy_from_slice(&tag[..16]);
    signed
}

pub fn verify_retry(psk: &[u8; 32], challenge: &[u8; 57]) -> bool {
    let expected = authenticate_retry(psk, challenge[..41].try_into().unwrap());
    pq_slipstream::primitives::ct_eq(&challenge[41..], &expected[41..])
}
