//! Fixed-slot endpoint routing. The transport provides canonical peers and trusted time.
use crate::{
    handshake::Server,
    wire::{Error, Guard, Key, Peer, Result},
};

pub struct Gateway<const N: usize> {
    guard: Guard,
    slots: [Server; N],
    bucket: u32,
}

impl<const N: usize> Gateway<N> {
    pub fn new(cookie_key: Key, puzzles: bool) -> Self {
        Self {
            guard: if puzzles {
                Guard::with_puzzles(cookie_key)
            } else {
                Guard::new(cookie_key)
            },
            slots: core::array::from_fn(|_| Server::new_ranked()),
            bucket: 0,
        }
    }

    /// A slot lives through its admission bucket. Keeping even failed slots until
    /// the boundary prevents the same authorized OPEN from claiming a fresh slot.
    /// Choose a bucket that covers the handshake retry horizon.
    pub fn advance(&mut self, now: u32) -> Result<()> {
        if now < self.bucket {
            return Err(Error::Epoch);
        }
        if now > self.bucket {
            for slot in &mut self.slots {
                *slot = Server::new_ranked();
            }
            self.bucket = now;
        }
        Ok(())
    }

    pub fn challenge(&mut self, now: u32, peer: &Peer, frame: &[u8]) -> Result<[u8; 41]> {
        self.advance(now)?;
        self.guard.challenge(peer, now, frame)
    }

    pub fn admit(
        &mut self,
        now: u32,
        peer: &Peer,
        psk: &Key,
        frame: &[u8],
        out: &mut [u8],
    ) -> Result<usize> {
        self.advance(now)?;
        let admission = self.guard.verify(peer, now, psk, frame)?;
        let index = self
            .slots
            .iter()
            .position(|slot| slot.peer() == Ok(peer))
            .or_else(|| self.slots.iter().position(|slot| !slot.occupied()))
            .ok_or(Error::Busy)?;
        self.slots[index].install(peer, admission, out)
    }

    /// Borrow a slot by transport source after checking expiry. The peer is also
    /// the destination for every response from this borrow.
    pub fn session(&mut self, now: u32, peer: &Peer) -> Result<&mut Server> {
        self.advance(now)?;
        self.slots
            .iter_mut()
            .find(|slot| slot.peer() == Ok(peer))
            .ok_or(Error::Phase)
    }

    pub fn occupied(&self) -> usize {
        self.slots.iter().filter(|slot| slot.occupied()).count()
    }
}

/// Bounded ingress queue. Service order and any separately scheduled work are
/// transport policy. A full queue leaves existing events intact.
pub struct Ingress<T, const N: usize> {
    events: [Option<T>; N],
    next: usize,
    count: usize,
}

impl<T, const N: usize> Default for Ingress<T, N> {
    fn default() -> Self {
        Self {
            events: core::array::from_fn(|_| None),
            next: 0,
            count: 0,
        }
    }
}

impl<T, const N: usize> Ingress<T, N> {
    pub fn push(&mut self, event: T) -> Result<()> {
        if self.count == N {
            return Err(Error::Capacity);
        }
        self.events[(self.next + self.count) % N] = Some(event);
        self.count += 1;
        Ok(())
    }

    pub fn pop(&mut self) -> Option<T> {
        if self.count == 0 {
            return None;
        }
        let event = self.events[self.next].take();
        self.next = (self.next + 1) % N;
        self.count -= 1;
        event
    }
}
