//! Single-session endpoints. Retransmissions reproduce an existing flight.
use crate::{
    mlkem,
    primitives::{
        ct_eq, hkdf_expand, hkdf_extract, hmac_parts, sha256_parts, wipe, x25519_public,
        x25519_shared,
    },
    traffic::Channel,
    wire::*,
};

fn secrets(
    a: &Admission,
    offer: &[u8; OFFER_LEN],
    reply_prefix: &[u8],
    dh: &Key,
    pq: &Key,
) -> Result<(Key, Key)> {
    let transcript = sha256_parts(&[b"PQS1/transcript", &a.id, offer, reply_prefix]);
    let mut salt = hmac_parts(&a.key, &[b"PQS1/hybrid-salt", &transcript]);
    let mut ikm = [0; 64];
    ikm[..32].copy_from_slice(dh);
    ikm[32..].copy_from_slice(pq);
    let mut prk = hkdf_extract(&salt, &ikm);
    let mut master = [0; 32];
    let expanded = hkdf_expand(&prk, b"PQS1/master", &mut master);
    wipe(&mut ikm);
    wipe(&mut salt);
    wipe(&mut prk);
    expanded.map_err(|_| Error::Crypto)?;
    let proof = hmac_parts(&master, &[b"PQS1/server-finished", &transcript]);
    Ok((master, proof))
}
fn confirm(a: &Admission, master: &Key, kind: u8) -> [u8; 36] {
    let mut p = [0; 36];
    p[..20].copy_from_slice(&a.route.header(kind));
    let tag = hmac_parts(master, &[b"PQS1/confirmation", &p[..20]]);
    p[20..].copy_from_slice(&tag[..16]);
    p
}
fn bitmap(a: &Admission, kind: u8, bits: u32, out: &mut [u8]) -> Result<usize> {
    a.control(kind, &bits.to_be_bytes(), out)
}
fn check_bitmap(a: &Admission, kind: u8, p: &[u8], len: usize) -> Result<u32> {
    let bytes = a.check(kind, p)?;
    let bits = u32::from_be_bytes(bytes.try_into().map_err(|_| Error::Format)?);
    if bits >> a.route.count(len) != 0 {
        return Err(Error::Format);
    }
    Ok(bits)
}
fn rank(a: &Admission, kind: u8, complete: u8, missing: u32, out: &mut [u8]) -> Result<usize> {
    if missing == 0 {
        a.control(complete, &[], out)
    } else {
        bitmap(a, kind, missing, out)
    }
}
fn check_rank(a: &Admission, kind: u8, complete: u8, p: &[u8], len: usize) -> Result<u32> {
    if p.first() == Some(&complete) {
        return if a.check(complete, p)?.is_empty() {
            Ok(0)
        } else {
            Err(Error::Format)
        };
    }
    let missing = check_bitmap(a, kind, p, len)?;
    if missing == 0 {
        Err(Error::Format)
    } else {
        Ok(missing)
    }
}
#[derive(Clone, Copy, PartialEq, Eq)]
enum Phase {
    Empty,
    Opening,
    Gathering,
    AwaitOfferComplete,
    AwaitTurnAck,
    ReceivingReply,
    OfferComplete,
    AwaitTurn,
    Confirming,
    Live,
    Failed,
}
pub struct Client {
    route: Route,
    phase: Phase,
    bounded_retry_used: bool,
    ranked: bool,
    puzzles: bool,
    a: Option<Admission>,
    scalar: Key,
    dk: [u8; 1632],
    offer: [u8; OFFER_LEN],
    reply: [u8; REPLY_LEN],
    assembly: Assembly,
    finish: [u8; 36],
    done: [u8; 36],
    channel: Option<Channel>,
}
impl Client {
    pub fn new(route: Route) -> Self {
        Self {
            route,
            phase: Phase::Empty,
            bounded_retry_used: false,
            ranked: true,
            puzzles: false,
            a: None,
            scalar: [0; 32],
            dk: [0; 1632],
            offer: [0; OFFER_LEN],
            reply: [0; REPLY_LEN],
            assembly: Assembly::new(),
            finish: [0; 36],
            done: [0; 36],
            channel: None,
        }
    }
    /// Unranked endpoint for the legacy interoperability baseline.
    pub fn new_legacy(route: Route) -> Self {
        let mut client = Self::new(route);
        client.ranked = false;
        client
    }

    /// Opt in to the experimental puzzle-bearing RETRY profile.
    pub fn with_puzzles(route: Route) -> Self {
        let mut client = Self::new(route);
        client.puzzles = true;
        client
    }

    pub fn hello(&self) -> [u8; 64] {
        self.route.hello()
    }
    pub fn open(&mut self, psk: &Key, retry: &[u8], solution: u32) -> Result<[u8; 61]> {
        if !matches!(self.phase, Phase::Empty | Phase::Opening) {
            return Err(Error::Phase);
        }
        Admission::validate_retry(self.route, retry, self.puzzles)?;
        let (p, a) = Admission::make_open(self.route, psk, retry, solution)?;
        self.a = Some(a);
        self.phase = Phase::Opening;
        Ok(p)
    }
    /// Try at most 64 counters for an unauthenticated challenge in this attempt.
    /// A fresh locally scheduled handshake is required before trying another RETRY.
    pub fn open_bounded(&mut self, psk: &Key, retry: &[u8]) -> Result<([u8; 61], u8)> {
        if self.bounded_retry_used || self.phase != Phase::Empty {
            return Err(Error::Phase);
        }
        Admission::validate_retry(self.route, retry, self.puzzles)?;
        self.bounded_retry_used = true;
        for counter in 0..64 {
            match self.open(psk, retry, counter) {
                Ok(frame) => return Ok((frame, counter as u8 + 1)),
                Err(Error::Puzzle) => {}
                Err(error) => return Err(error),
            }
        }
        Err(Error::Puzzle)
    }
    /// d and z are independent uniform ML-KEM seeds. scalar is a fresh X25519 secret.
    pub fn ready(&mut self, p: &[u8], scalar: &Key, d: &Key, z: &Key) -> Result<()> {
        let a = self.a.as_ref().ok_or(Error::Phase)?;
        if !a.check(READY, p)?.is_empty() {
            return Err(Error::Format);
        }
        if matches!(
            self.phase,
            Phase::Gathering
                | Phase::AwaitOfferComplete
                | Phase::AwaitTurnAck
                | Phase::ReceivingReply
                | Phase::Confirming
                | Phase::Live
        ) {
            return Ok(());
        }
        if self.phase != Phase::Opening {
            return Err(Error::Phase);
        }
        self.scalar = *scalar;
        self.offer[..32].copy_from_slice(&x25519_public(scalar));
        mlkem::keygen(
            d,
            z,
            (&mut self.offer[32..]).try_into().unwrap(),
            &mut self.dk,
        );
        self.phase = if self.ranked {
            Phase::AwaitOfferComplete
        } else {
            Phase::Gathering
        };
        Ok(())
    }
    pub fn offer(&self, i: u8, out: &mut [u8]) -> Result<usize> {
        if !matches!(self.phase, Phase::Gathering | Phase::AwaitOfferComplete) {
            return Err(Error::Phase);
        }
        self.a
            .as_ref()
            .unwrap()
            .fragment(OFFER, &self.offer, i, out)
    }
    pub fn offer_ack(&self, p: &[u8]) -> Result<u32> {
        check_bitmap(
            self.a.as_ref().ok_or(Error::Phase)?,
            OFFER_ACK,
            p,
            OFFER_LEN,
        )
    }
    pub fn accept_reply(&mut self, p: &[u8]) -> Result<bool> {
        if !matches!(
            self.phase,
            Phase::Gathering | Phase::ReceivingReply | Phase::Confirming | Phase::Live
        ) {
            return Err(Error::Phase);
        }
        let a = self.a.as_ref().unwrap();
        if !self.assembly.accept(a, REPLY, p, &mut self.reply)? {
            return Ok(false);
        }
        if !matches!(self.phase, Phase::Gathering | Phase::ReceivingReply) {
            return Ok(true);
        }
        self.phase = Phase::Failed; // A fully authenticated but invalid flight is terminal.
        let dh = x25519_shared(&self.scalar, self.reply[..32].try_into().unwrap());
        wipe(&mut self.scalar);
        let result = dh.map_err(|_| Error::Crypto).and_then(|mut dh| {
            let mut pq = [0; 32];
            let material =
                mlkem::decaps(&self.dk, self.reply[32..800].try_into().unwrap(), &mut pq)
                    .map_err(|_| Error::Crypto)
                    .and_then(|()| secrets(a, &self.offer, &self.reply[..800], &dh, &pq));
            wipe(&mut dh);
            wipe(&mut pq);
            material
        });
        wipe(&mut self.dk);
        let (mut master, mut proof) = match result {
            Ok(material) => material,
            Err(error) => {
                self.a = None;
                return Err(error);
            }
        };
        let valid = ct_eq(&proof[..16], &self.reply[800..]);
        wipe(&mut proof);
        if !valid {
            wipe(&mut master);
            self.a = None;
            return Err(Error::Auth);
        }
        self.finish = confirm(a, &master, FINISH);
        self.done = confirm(a, &master, DONE);
        self.channel = Some(Channel::new(&master, true, self.route.mtu()));
        wipe(&mut master);
        self.phase = Phase::Confirming;
        Ok(true)
    }
    pub fn reply_ack(&self, out: &mut [u8]) -> Result<usize> {
        if !matches!(
            self.phase,
            Phase::Gathering | Phase::ReceivingReply | Phase::Confirming | Phase::Live
        ) {
            return Err(Error::Phase);
        }
        bitmap(
            self.a.as_ref().ok_or(Error::Phase)?,
            REPLY_ACK,
            self.assembly.bits(),
            out,
        )
    }
    pub fn reply_rank(&self, out: &mut [u8]) -> Result<usize> {
        if !matches!(
            self.phase,
            Phase::Gathering | Phase::ReceivingReply | Phase::Confirming | Phase::Live
        ) {
            return Err(Error::Phase);
        }
        rank(
            self.a.as_ref().ok_or(Error::Phase)?,
            REPLY_RANK,
            REPLY_COMPLETE,
            self.assembly.missing(self.route.count(REPLY_LEN)),
            out,
        )
    }
    pub fn offer_rank(&self, p: &[u8]) -> Result<u32> {
        check_rank(
            self.a.as_ref().ok_or(Error::Phase)?,
            OFFER_RANK,
            OFFER_COMPLETE,
            p,
            OFFER_LEN,
        )
    }
    pub fn turn(&mut self, rank: &[u8], out: &mut [u8]) -> Result<usize> {
        if !matches!(
            self.phase,
            Phase::AwaitOfferComplete
                | Phase::AwaitTurnAck
                | Phase::ReceivingReply
                | Phase::Confirming
                | Phase::Live
        ) || !self.ranked
            || self.offer_rank(rank)? != 0
        {
            return Err(Error::Phase);
        }
        let n = self
            .a
            .as_ref()
            .ok_or(Error::Phase)?
            .control(TURN, &[], out)?;
        if self.phase == Phase::AwaitOfferComplete {
            self.phase = Phase::AwaitTurnAck;
        }
        Ok(n)
    }
    pub fn accept_turn_ack(&mut self, packet: &[u8]) -> Result<()> {
        if !self.ranked
            || !matches!(
                self.phase,
                Phase::AwaitTurnAck | Phase::ReceivingReply | Phase::Confirming | Phase::Live
            )
        {
            return Err(Error::Phase);
        }
        if !self
            .a
            .as_ref()
            .ok_or(Error::Phase)?
            .check(TURN_ACK, packet)?
            .is_empty()
        {
            return Err(Error::Format);
        }
        if self.phase == Phase::AwaitTurnAck {
            self.phase = Phase::ReceivingReply;
        }
        Ok(())
    }
    pub fn finish(&self) -> Result<[u8; 36]> {
        if !matches!(self.phase, Phase::Confirming | Phase::Live) {
            return Err(Error::Phase);
        }
        Ok(self.finish)
    }
    pub fn accept_done(&mut self, p: &[u8]) -> Result<()> {
        if !matches!(self.phase, Phase::Confirming | Phase::Live) {
            return Err(Error::Phase);
        }
        if !ct_eq(&self.done, p) {
            return Err(Error::Auth);
        }
        self.phase = Phase::Live;
        Ok(())
    }
    pub fn take_lease(
        &mut self,
        peer: &Peer,
        generation: u64,
        expires: u64,
        encoding: crate::lease::Encoding,
    ) -> Result<crate::lease::Lease> {
        self.channel()?.lease_eligible()?;
        self.channel
            .take()
            .ok_or(Error::Phase)?
            .into_lease(peer, generation, expires, encoding, true)
    }
    pub fn channel(&mut self) -> Result<&mut Channel> {
        if self.phase != Phase::Live {
            return Err(Error::Phase);
        }
        self.channel.as_mut().ok_or(Error::Phase)
    }
}
impl Drop for Client {
    fn drop(&mut self) {
        wipe(&mut self.scalar);
        wipe(&mut self.dk);
    }
}

pub struct Server {
    peer: Peer,
    phase: Phase,
    ranked: bool,
    a: Option<Admission>,
    offer: [u8; OFFER_LEN],
    reply: [u8; REPLY_LEN],
    assembly: Assembly,
    finish: [u8; 36],
    done: [u8; 36],
    channel: Option<Channel>,
}
impl Default for Server {
    fn default() -> Self {
        Self::new()
    }
}
impl Server {
    pub const fn new() -> Self {
        Self::with_mode(true)
    }
    const fn with_mode(ranked: bool) -> Self {
        Self {
            peer: [0; 16],
            phase: Phase::Empty,
            ranked,
            a: None,
            offer: [0; OFFER_LEN],
            reply: [0; REPLY_LEN],
            assembly: Assembly::new(),
            finish: [0; 36],
            done: [0; 36],
            channel: None,
        }
    }
    pub const fn new_ranked() -> Self {
        Self::new()
    }

    /// Unranked endpoint for the legacy interoperability baseline.
    pub const fn new_legacy() -> Self {
        Self::with_mode(false)
    }
    /// The preallocated slot changes ownership only after Guard::verify succeeds.
    pub fn admit(
        &mut self,
        g: &Guard,
        peer: &Peer,
        now: u32,
        psk: &Key,
        p: &[u8],
        out: &mut [u8],
    ) -> Result<usize> {
        self.install(peer, g.verify(peer, now, psk, p)?, out)
    }
    pub(crate) fn install(&mut self, peer: &Peer, a: Admission, out: &mut [u8]) -> Result<usize> {
        if self.phase == Phase::Failed {
            return Err(Error::Phase);
        }
        if self
            .a
            .as_ref()
            .is_some_and(|old| old.id != a.id || self.peer != *peer)
        {
            return Err(Error::Busy);
        }
        let n = a.control(READY, &[], out)?;
        if self.phase == Phase::Empty {
            self.peer = *peer;
            self.a = Some(a);
            self.phase = Phase::Gathering;
        }
        Ok(n)
    }
    /// Destination for all packets of an admitted session, even when ingress is spoofed.
    pub fn peer(&self) -> Result<&Peer> {
        self.a.as_ref().map(|_| &self.peer).ok_or(Error::Phase)
    }
    pub fn occupied(&self) -> bool {
        self.phase != Phase::Empty
    }
    /// scalar and m are fresh independent secrets for this admission.
    pub fn accept_offer(&mut self, p: &[u8], scalar: &Key, m: &Key) -> Result<bool> {
        let a = self.a.as_ref().ok_or(Error::Phase)?;
        if self.phase == Phase::Failed {
            return Err(Error::Phase);
        }
        if !self.assembly.accept(a, OFFER, p, &mut self.offer)? {
            return Ok(false);
        }
        if self.phase != Phase::Gathering {
            return Ok(true);
        }
        self.phase = Phase::Failed;
        let material = x25519_shared(scalar, self.offer[..32].try_into().unwrap())
            .map_err(|_| Error::Crypto)
            .and_then(|mut dh| {
                self.reply[..32].copy_from_slice(&x25519_public(scalar));
                let mut pq = [0; 32];
                let material = mlkem::encaps(
                    self.offer[32..].try_into().unwrap(),
                    m,
                    (&mut self.reply[32..800]).try_into().unwrap(),
                    &mut pq,
                )
                .map_err(|_| Error::Crypto)
                .and_then(|()| secrets(a, &self.offer, &self.reply[..800], &dh, &pq));
                wipe(&mut dh);
                wipe(&mut pq);
                material
            });
        let (mut master, mut proof) = match material {
            Ok(material) => material,
            Err(error) => {
                if let Some(a) = &mut self.a {
                    a.erase_key();
                }
                return Err(error);
            }
        };
        self.reply[800..].copy_from_slice(&proof[..16]);
        wipe(&mut proof);
        self.finish = confirm(a, &master, FINISH);
        self.done = confirm(a, &master, DONE);
        self.channel = Some(Channel::new(&master, false, a.route.mtu()));
        wipe(&mut master);
        self.phase = if self.ranked {
            Phase::OfferComplete
        } else {
            Phase::Confirming
        };
        Ok(true)
    }
    pub fn offer_ack(&self, out: &mut [u8]) -> Result<usize> {
        if self.phase == Phase::Failed {
            return Err(Error::Phase);
        }
        bitmap(
            self.a.as_ref().ok_or(Error::Phase)?,
            OFFER_ACK,
            self.assembly.bits(),
            out,
        )
    }
    pub fn reply_ack(&self, p: &[u8]) -> Result<u32> {
        check_bitmap(
            self.a.as_ref().ok_or(Error::Phase)?,
            REPLY_ACK,
            p,
            REPLY_LEN,
        )
    }
    pub fn offer_rank(&mut self, out: &mut [u8]) -> Result<usize> {
        if self.phase == Phase::Failed {
            return Err(Error::Phase);
        }
        let a = self.a.as_ref().ok_or(Error::Phase)?;
        let n = rank(
            a,
            OFFER_RANK,
            OFFER_COMPLETE,
            self.assembly.missing(a.route.count(OFFER_LEN)),
            out,
        )?;
        if self.phase == Phase::OfferComplete {
            self.phase = Phase::AwaitTurn;
        }
        Ok(n)
    }
    pub fn reply_rank(&self, p: &[u8]) -> Result<u32> {
        check_rank(
            self.a.as_ref().ok_or(Error::Phase)?,
            REPLY_RANK,
            REPLY_COMPLETE,
            p,
            REPLY_LEN,
        )
    }
    pub fn accept_turn(&mut self, packet: &[u8], out: &mut [u8]) -> Result<usize> {
        if !self.ranked
            || !matches!(
                self.phase,
                Phase::AwaitTurn | Phase::Confirming | Phase::Live
            )
        {
            return Err(Error::Phase);
        }
        let admitted = self.a.as_ref().ok_or(Error::Phase)?;
        if !admitted.check(TURN, packet)?.is_empty() {
            return Err(Error::Format);
        }
        let n = admitted.control(TURN_ACK, &[], out)?;
        if self.phase == Phase::AwaitTurn {
            self.phase = Phase::Confirming;
        }
        Ok(n)
    }
    pub fn reply(&self, i: u8, out: &mut [u8]) -> Result<usize> {
        if !matches!(self.phase, Phase::Confirming | Phase::Live) {
            return Err(Error::Phase);
        }
        self.a
            .as_ref()
            .unwrap()
            .fragment(REPLY, &self.reply, i, out)
    }
    pub fn accept_finish(&mut self, p: &[u8]) -> Result<[u8; 36]> {
        if !matches!(self.phase, Phase::Confirming | Phase::Live) {
            return Err(Error::Phase);
        }
        if !ct_eq(&self.finish, p) {
            return Err(Error::Auth);
        }
        self.phase = Phase::Live;
        Ok(self.done)
    }
    pub fn take_lease(
        &mut self,
        peer: &Peer,
        generation: u64,
        expires: u64,
        encoding: crate::lease::Encoding,
    ) -> Result<crate::lease::Lease> {
        if self.peer()? != peer {
            return Err(Error::Auth);
        }
        self.channel()?.lease_eligible()?;
        self.channel
            .take()
            .ok_or(Error::Phase)?
            .into_lease(peer, generation, expires, encoding, false)
    }
    pub fn channel(&mut self) -> Result<&mut Channel> {
        if self.phase != Phase::Live {
            return Err(Error::Phase);
        }
        self.channel.as_mut().ok_or(Error::Phase)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn ranked_control_refines_endpoint_order_and_idempotence() {
        let route = Route::new(256, [1; 16]).unwrap();
        let mut client = Client::new(route);
        let mut server = Server::new();
        let mut guard = Guard::new([2; 32]);
        let peer = [3; 16];
        let psk = [4; 32];
        let retry = guard.challenge(&peer, 1, &client.hello()).unwrap();
        // Use a prior bucket to keep the route and nonce constant across contexts.
        let mut old_guard = Guard::new([2; 32]);
        let old = old_guard.challenge(&peer, 0, &client.hello()).unwrap();
        let (_, previous) = Admission::make_open(route, &psk, &old, 0).unwrap();
        let (open, _) = client.open_bounded(&psk, &retry).unwrap();
        let (_, a) = Admission::make_open(route, &psk, &retry, 0).unwrap();
        let (mut frame, mut control, mut ack) = ([0; 256], [0; 36], [0; 36]);
        let n = server
            .admit(&guard, &peer, 1, &psk, &open, &mut frame)
            .unwrap();
        client
            .ready(&frame[..n], &[5; 32], &[6; 32], &[7; 32])
            .unwrap();
        a.control(TURN_ACK, &[], &mut ack).unwrap();
        a.control(TURN, &[], &mut control).unwrap();
        assert_eq!(client.accept_turn_ack(&ack), Err(Error::Phase));
        assert_eq!(server.accept_turn(&control, &mut frame), Err(Error::Phase));
        let n = a.fragment(REPLY, &[0; REPLY_LEN], 0, &mut frame).unwrap();
        assert_eq!(client.accept_reply(&frame[..n]), Err(Error::Phase));
        let mut rank_packet = [0; 256];
        let n = server.offer_rank(&mut rank_packet).unwrap();
        assert!(client.turn(&rank_packet[..n], &mut frame).is_err());
        for i in 0..route.count(OFFER_LEN) {
            let n = client.offer(i as u8, &mut frame).unwrap();
            assert_eq!(
                server
                    .accept_offer(&frame[..n], &[8; 32], &[9; 32])
                    .unwrap(),
                i + 1 == route.count(OFFER_LEN)
            );
        }
        assert_eq!(server.offer_rank(&mut []), Err(Error::Capacity));
        assert_eq!(server.accept_turn(&control, &mut frame), Err(Error::Phase));
        assert_eq!(server.reply(0, &mut frame), Err(Error::Phase));
        assert_eq!(server.accept_finish(&[0; 36]), Err(Error::Phase));
        assert_eq!(server.offer_rank(&mut rank_packet), Ok(36));
        let complete = &rank_packet[..36];
        previous.control(OFFER_COMPLETE, &[], &mut control).unwrap();
        assert_eq!(client.turn(&control, &mut frame), Err(Error::Auth));
        assert_eq!(client.turn(complete, &mut []), Err(Error::Capacity));
        assert_eq!(client.accept_turn_ack(&ack), Err(Error::Phase));
        assert_eq!(client.turn(complete, &mut control), Ok(36));
        assert_eq!(client.turn(complete, &mut frame), Ok(36));
        assert_eq!(control, frame[..36]);
        previous.control(TURN, &[], &mut ack).unwrap();
        assert_eq!(server.accept_turn(&ack, &mut frame), Err(Error::Auth));
        assert_eq!(server.accept_turn(&control, &mut []), Err(Error::Capacity));
        assert_eq!(server.reply(0, &mut frame), Err(Error::Phase));
        assert_eq!(server.accept_turn(&control, &mut ack), Ok(36));
        assert_eq!(server.accept_turn(&control, &mut frame), Ok(36));
        assert_eq!(ack, frame[..36]);
        let n = server.reply(0, &mut frame).unwrap();
        assert_eq!(client.accept_reply(&frame[..n]), Err(Error::Phase));
        let mut stale = [0; 36];
        previous.control(TURN_ACK, &[], &mut stale).unwrap();
        assert_eq!(client.accept_turn_ack(&stale), Err(Error::Auth));
        assert_eq!(client.accept_reply(&frame[..n]), Err(Error::Phase));
        client.accept_turn_ack(&ack).unwrap();
        client.accept_turn_ack(&ack).unwrap();
        client.turn(complete, &mut control).unwrap();
        assert!(!client.accept_reply(&frame[..n]).unwrap());
        for i in 1..route.count(REPLY_LEN) {
            let n = server.reply(i as u8, &mut frame).unwrap();
            assert_eq!(
                client.accept_reply(&frame[..n]).unwrap(),
                i + 1 == route.count(REPLY_LEN)
            );
        }
        let finish = client.finish().unwrap();
        let done = server.accept_finish(&finish).unwrap();
        assert_eq!(server.accept_finish(&finish), Ok(done));
        client.accept_done(&done).unwrap();
        client.accept_turn_ack(&ack).unwrap();
        assert!(client.channel().is_ok());
    }

    #[test]
    fn rejected_retry_syntax_preserves_budget() {
        let route = Route::new(64, [1; 16]).unwrap();
        let mut client = Client::new(route);
        let mut guard = Guard::new([2; 32]);
        let retry = guard.challenge(&[3; 16], 1, &client.hello()).unwrap();
        assert_eq!(
            client.open_bounded(&[4; 32], &retry[..40]),
            Err(Error::Format)
        );
        let mut puzzle = retry;
        puzzle[24] = 4;
        assert_eq!(client.open_bounded(&[4; 32], &puzzle), Err(Error::Format));
        assert!(client.open_bounded(&[4; 32], &retry).is_ok());
        assert_eq!(client.open_bounded(&[4; 32], &retry), Err(Error::Phase));
    }
}
