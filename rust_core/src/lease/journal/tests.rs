use super::*;
use crate::lease::{Encoding, VolatileStore, MAX_RECEIPT, MAX_REPORT};
use core::cell::RefCell;

const WRAP: Key = [9; 32];
const SEED: Key = [10; 32];

#[derive(Clone, Copy, PartialEq)]
enum Cut {
    None,
    Prefix(usize),
    Flush,
    Readback,
    BeforeAnchor,
    AfterAnchor,
}

struct Memory {
    anchor: Result<Option<Anchor>>,
    slots: [[u8; IMAGE_BYTES]; 2],
    cut: Cut,
    checking: bool,
}
impl Memory {
    fn virgin() -> Self {
        Self {
            anchor: Ok(None),
            slots: [[0; IMAGE_BYTES]; 2],
            cut: Cut::None,
            checking: false,
        }
    }
}
impl Medium for RefCell<Memory> {
    type Io = Memory;
    fn with_exclusive<R>(&self, action: impl FnOnce(&mut Memory) -> Result<R>) -> Result<R> {
        let mut io = self.borrow_mut();
        io.checking = false;
        action(&mut io)
    }
}
impl SlotIo for Memory {
    fn anchor(&mut self) -> Result<Option<Anchor>> {
        self.anchor
    }
    fn read_slot(&mut self, i: usize, out: &mut [u8; IMAGE_BYTES]) -> Result<()> {
        *out = self.slots[i];
        if self.checking && self.cut == Cut::Readback {
            out[0] ^= 1;
        }
        Ok(())
    }
    fn write_slot(&mut self, i: usize, image: &[u8; IMAGE_BYTES]) -> Result<()> {
        if let Cut::Prefix(n) = self.cut {
            self.slots[i][..n].copy_from_slice(&image[..n]);
            return Err(Error::Crypto);
        }
        self.slots[i] = *image;
        Ok(())
    }
    fn flush_slot(&mut self, _: usize) -> Result<()> {
        if self.cut == Cut::Flush {
            return Err(Error::Crypto);
        }
        self.checking = true;
        Ok(())
    }
    fn replace_anchor(&mut self, old: Option<Anchor>, new: Anchor) -> Result<()> {
        assert!(self.anchor.unwrap() == old);
        assert_eq!(new.revision(), old.map_or(0, |a| a.revision() + 1));
        if self.cut == Cut::BeforeAnchor {
            return Err(Error::Crypto);
        }
        self.anchor = Ok(Some(new));
        if self.cut == Cut::AfterAnchor {
            return Err(Error::Crypto);
        }
        Ok(())
    }
}
fn lease(client: bool) -> Lease {
    Lease::new(&[1; 32], &[2; 16], 17, 50, Encoding::Compact, client)
}

#[test]
fn every_torn_prefix_and_barrier_at_each_lease_operation() {
    for operation in 0..5 {
        for cut in (0..IMAGE_BYTES).map(Cut::Prefix).chain([
            Cut::Flush,
            Cut::Readback,
            Cut::BeforeAnchor,
            Cut::AfterAnchor,
        ]) {
            let mut client = lease(true);
            let mut server = lease(false);
            let client_io = RefCell::new(Memory::virgin());
            let server_io = RefCell::new(Memory::virgin());
            let mut tx = Journal::new(&client_io, client.binding());
            let mut rx = Journal::new(&server_io, server.binding());
            if operation == 0 {
                client_io.borrow_mut().cut = cut;
                assert!(tx.provision(&mut client, &WRAP, &SEED, 1).is_err());
                assert_eq!(tx.restore(&WRAP).is_ok(), cut == Cut::AfterAnchor);
                assert!(VolatileStore::new(&mut client).is_err());
                continue;
            }
            tx.provision(&mut client, &WRAP, &SEED, 1).unwrap();
            rx.provision(&mut server, &WRAP, &SEED, 1).unwrap();
            let mut report = [0; MAX_REPORT];
            let mut receipt = [0; MAX_RECEIPT];
            if operation > 1 {
                assert_eq!(
                    client.report(&mut tx, 1, &[7; 12], &mut report),
                    Ok((29, true))
                );
            }
            if operation > 2 {
                assert_eq!(
                    server.receive(&mut rx, 1, &report[..29], &mut receipt),
                    Ok(17)
                );
            }
            let target = if matches!(operation, 1 | 3) {
                &client_io
            } else {
                &server_io
            };
            let old = target.borrow().anchor.unwrap().unwrap();
            target.borrow_mut().cut = cut;
            match operation {
                1 => {
                    assert!(client.report(&mut tx, 1, &[7; 12], &mut report).is_err());
                    assert_eq!(report, [0; MAX_REPORT]);
                }
                2 => {
                    assert!(server
                        .receive(&mut rx, 1, &report[..29], &mut receipt)
                        .is_err());
                    assert_eq!(receipt, [0; MAX_RECEIPT]);
                }
                3 => assert!(client.acknowledge(&mut tx, 1, &receipt[..17]).is_err()),
                4 => {
                    let event = server.event(&mut rx).unwrap().unwrap();
                    assert!(server.delivered(&mut rx, &event.id).is_err());
                }
                _ => unreachable!(),
            }
            target.borrow_mut().cut = Cut::None;
            let published = cut == Cut::AfterAnchor;
            assert_eq!(
                target.borrow().anchor.unwrap().unwrap().revision,
                old.revision + u64::from(published)
            );
            let client = tx.restore(&WRAP).unwrap();
            let server = rx.restore(&WRAP).unwrap();
            match operation {
                1 => {
                    let speculative = target.borrow().slots[1];
                    assert_eq!(
                        client.report(&mut tx, 2, &[8; 12], &mut report),
                        Ok((29, !published))
                    );
                    if !published && !matches!(cut, Cut::Prefix(_)) {
                        assert_ne!(speculative, target.borrow().slots[1]);
                    }
                    assert_eq!(
                        server.receive(&mut rx, 2, &report[..29], &mut receipt),
                        Ok(17)
                    );
                    assert_eq!(
                        server.event(&mut rx).unwrap().unwrap().sample,
                        if published { [7; 12] } else { [8; 12] }
                    );
                    let mut repeat = [0; MAX_REPORT];
                    assert_eq!(
                        client.report(&mut tx, 3, &[9; 12], &mut repeat),
                        Ok((29, false))
                    );
                    assert_eq!(repeat, report);
                }
                2 => {
                    assert_eq!(
                        server.receive(&mut rx, 2, &report[..29], &mut receipt),
                        Ok(17)
                    );
                    assert_eq!(server.event(&mut rx).unwrap().unwrap().sample, [7; 12]);
                }
                3 => assert_eq!(
                    client.acknowledge(&mut tx, 2, &receipt[..17]),
                    if published { Err(Error::Phase) } else { Ok(()) }
                ),
                4 => assert_eq!(server.event(&mut rx).unwrap().is_none(), published),
                _ => unreachable!(),
            }
        }
    }
}

#[test]
fn authorization_rejects_rollback_substitution_and_stale_writers() {
    let mut client = lease(true);
    let device = RefCell::new(Memory::virgin());
    let binding = client.binding();
    let mut tx = Journal::new(&device, binding);
    assert!(tx.restore(&WRAP).is_err());
    tx.provision(&mut client, &WRAP, &SEED, 1).unwrap();
    assert!(tx.restore(&SEED).is_err());
    for other in [
        Binding {
            client: false,
            ..binding
        },
        Binding {
            peer: [3; 16],
            ..binding
        },
        Binding {
            generation: 18,
            ..binding
        },
    ] {
        assert!(Journal::new(&device, other).restore(&WRAP).is_err());
    }
    let initial = device.borrow().slots[0];
    let stale = tx.load().unwrap();
    let mut report = [0; MAX_REPORT];
    client.report(&mut tx, 1, &[7; 12], &mut report).unwrap();
    let active = device.borrow().slots[1];
    assert_eq!(tx.commit(stale.revision, &stale), Err(Error::Replay));
    device.borrow_mut().slots[1] = initial;
    assert!(tx.restore(&WRAP).is_err());
    assert_eq!(
        client.report(&mut tx, 2, &[9; 12], &mut report),
        Err(Error::Auth)
    );
    device.borrow_mut().slots[1] = active;
    assert!(tx.restore(&WRAP).is_ok());
    assert_eq!(
        client.report(&mut tx, 50, &[9; 12], &mut report),
        Err(Error::Epoch)
    );
    tx.retire().unwrap();
    assert!(tx.restore(&WRAP).is_err());
    assert_eq!(
        tx.provision(&mut lease(true), &WRAP, &SEED, 2),
        Err(Error::Replay)
    );
    device.borrow_mut().anchor = Err(Error::Auth);
    assert_eq!(
        tx.provision(&mut lease(true), &WRAP, &SEED, 2),
        Err(Error::Auth)
    );
}
