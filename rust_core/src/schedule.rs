//! Bounded post-admission scheduling. One burst is followed by an opportunity
//! for authenticated feedback. A peer's zero complement authorizes handoff.
use crate::wire::{Error, Result, FIRST_REPAIR, PARITY, REPAIR_ROWS};

pub const BURST: usize = 8;

#[derive(Clone, Copy, Debug)]
pub enum Policy {
    Retained,
    Xor,
    Fixed,
    Rateless,
}

pub struct Flight {
    policy: Policy,
    count: u8,
    pending: u32,
    systematic: u8,
    repair: u8,
    cursor: u8,
    heard: bool,
    confirmed: bool,
}

impl Flight {
    pub fn new(policy: Policy, count: usize) -> Result<Self> {
        if !(1..=31).contains(&count) {
            return Err(Error::Format);
        }
        Ok(Self {
            policy,
            count: count as u8,
            pending: (1 << count) - 1,
            systematic: 0,
            repair: 0,
            cursor: 0,
            heard: false,
            confirmed: false,
        })
    }

    /// Use the outcome of the role-specific authenticated rank parser. Older
    /// authenticated complements preserve the intersection of known pivots.
    pub fn feedback(&mut self, result: Result<u32>) -> Result<()> {
        let missing = result?;
        if missing >> self.count != 0 {
            return Err(Error::Format);
        }
        self.pending &= missing;
        self.confirmed |= missing == 0;
        self.heard = true;
        Ok(())
    }

    pub fn complete(&self) -> bool {
        self.confirmed
    }

    pub fn burst(&mut self, out: &mut [u8; BURST]) -> usize {
        if self.confirmed {
            return 0;
        }
        let mut n = 0;
        while self.systematic < self.count && n < BURST {
            out[n] = self.systematic;
            self.systematic += 1;
            n += 1;
        }
        if n > 0 {
            self.heard = false;
            return n;
        }

        let (fresh, limit) = match self.policy {
            Policy::Retained => (false, 0),
            Policy::Xor => (true, 1),
            Policy::Fixed => (true, 4),
            Policy::Rateless => (!self.heard, REPAIR_ROWS),
        };
        self.heard = false;
        while fresh && self.repair < limit && n < BURST {
            out[n] = if matches!(self.policy, Policy::Xor) {
                PARITY
            } else {
                FIRST_REPAIR + self.repair
            };
            self.repair += 1;
            n += 1;
        }
        // When coding is selected, give the receiver an opportunity to acknowledge
        // the repair burst before spending systematic retransmissions.
        if n > 0 {
            return n;
        }
        let mut sent = 0u32;
        for _ in 0..self.count {
            let i = self.cursor;
            self.cursor = (i + 1) % self.count;
            if self.pending & (1 << i) != 0 {
                out[n] = i;
                sent |= 1 << i;
                n += 1;
                if n == BURST || sent == self.pending {
                    break;
                }
            }
        }
        // Rank only grows, so an intersection of authentic incomplete complements
        // cannot be zero. Keep a probe path even if the caller mixes snapshots.
        if n == 0 {
            out[0] = 0;
            n = 1;
        }
        n
    }
}
