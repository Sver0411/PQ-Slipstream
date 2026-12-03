use super::*;

const MESSAGE: &[u8; 4] = b"data";
const FRAME_BYTES: usize = RECORD_OVERHEAD + MESSAGE.len();
type Frame = [u8; FRAME_BYTES];

fn endpoints() -> (Channel, Channel) {
    let master = [0x32; 32];
    (
        Channel::new(&master, true, 64),
        Channel::new(&master, false, 64),
    )
}

fn seal(channel: &mut Channel) -> Frame {
    let mut frame = [0; FRAME_BYTES];
    assert_eq!(channel.seal(MESSAGE, &mut frame), Ok(FRAME_BYTES));
    frame
}

fn rx_snapshot(c: &Channel) -> (Key, u32, u64, u64) {
    (c.rx, c.rx_epoch, c.window.top, c.window.bits)
}

fn tx_snapshot(c: &Channel) -> (Key, u32, u64, bool) {
    (c.tx, c.tx_epoch, c.next_sequence, c.waiting)
}

#[test]
fn forward_jumps_of_63_64_and_65_shift_or_reset_the_window() {
    for gap in [63usize, 64, 65] {
        let (mut tx, mut rx) = endpoints();
        let mut replay = seal(&mut tx);
        let mut first = replay;
        assert_eq!(rx.open(&mut first).unwrap(), MESSAGE);
        for _ in 1..gap {
            seal(&mut tx);
        }
        assert_eq!(rx.open(&mut seal(&mut tx)).unwrap(), MESSAGE);
        assert_eq!(rx.window.top, gap as u64);
        let expected = if gap == 63 { 1 | (1 << 63) } else { 1 };
        assert_eq!(rx.window.bits, expected);
        assert_eq!(rx.open(&mut replay), Err(Error::Replay));
        assert_eq!(rx.window.bits, expected);
    }
}

#[test]
fn reordered_record_at_age_63_succeeds_and_unseen_age_64_or_65_is_stale() {
    let (mut tx, mut rx) = endpoints();
    let mut frames: [Frame; 66] = core::array::from_fn(|_| seal(&mut tx));
    assert_eq!(rx.open(&mut frames[65]).unwrap(), MESSAGE);
    let snapshot = rx_snapshot(&rx);
    for i in [0, 1] {
        let saved = frames[i];
        assert_eq!(rx.open(&mut frames[i]), Err(Error::Replay));
        assert_eq!(frames[i], saved);
        assert_eq!(rx_snapshot(&rx), snapshot);
    }
    let saved = frames[2];
    assert_eq!(rx.open(&mut frames[2]).unwrap(), MESSAGE);
    assert_eq!(rx.window.bits, 1 | (1 << 63));
    let mut replay = saved;
    assert_eq!(rx.open(&mut replay), Err(Error::Replay));
    assert_eq!(replay, saved);
}

#[test]
fn exhausted_nonce_cannot_wrap_or_modify_output() {
    let (mut tx, mut rx) = endpoints();
    // Reach the representational boundary directly; all sends go through seal.
    tx.next_sequence = u64::MAX - 1;
    let mut last = seal(&mut tx);
    assert_eq!(&last[5..13], &(u64::MAX - 1).to_be_bytes());
    assert_eq!(rx.open(&mut last).unwrap(), MESSAGE);
    let state = tx_snapshot(&tx);
    let mut untouched = [0xcc; FRAME_BYTES];
    assert_eq!(tx.seal(MESSAGE, &mut untouched), Err(Error::Epoch));
    assert_eq!(untouched, [0xcc; FRAME_BYTES]);
    assert_eq!(tx_snapshot(&tx), state);
    assert_eq!(tx.next_sequence, u64::MAX);
    tx.ratchet().unwrap();
    let mut epoch_one = seal(&mut tx);
    assert_eq!(&epoch_one[1..5], &1u32.to_be_bytes());
    assert_eq!(&epoch_one[5..13], &[0; 8]);
    assert_eq!(rx.open(&mut epoch_one).unwrap(), MESSAGE);
}

#[test]
fn maximum_epoch_permits_delivery_and_rejects_wraparound_for_both_roles() {
    let (mut tx, mut rx) = endpoints();
    // Put matching keys in the penultimate epoch, then exercise ordinary APIs.
    tx.tx_epoch = u32::MAX - 1;
    rx.rx_epoch = u32::MAX - 1;
    tx.ratchet().unwrap();
    let mut last = seal(&mut tx);
    assert_eq!(&last[1..5], &u32::MAX.to_be_bytes());
    assert_eq!(rx.open(&mut last).unwrap(), MESSAGE);
    tx.acknowledge(&rx.receipt()).unwrap();
    let tx_end = tx_snapshot(&tx);
    assert_eq!(tx.ratchet(), Err(Error::Epoch));
    assert_eq!(tx_snapshot(&tx), tx_end);
    let rx_end = rx_snapshot(&rx);
    let (mut initial, _) = endpoints();
    assert_eq!(rx.open(&mut seal(&mut initial)), Err(Error::Epoch));
    assert_eq!(rx_snapshot(&rx), rx_end);
}

#[test]
fn forged_next_epoch_tag_preserves_key_window_epoch_and_ciphertext() {
    let (mut tx, mut rx) = endpoints();
    let mut old = seal(&mut tx);
    let mut delayed_replay = old;
    assert_eq!(rx.open(&mut seal(&mut tx)).unwrap(), MESSAGE);
    let previous = rx_snapshot(&rx);
    tx.ratchet().unwrap();
    let mut valid = seal(&mut tx);
    let mut forged = valid;
    forged[FRAME_BYTES - 1] ^= 1;
    let saved = forged;
    assert_eq!(rx.open(&mut forged), Err(Error::Auth));
    assert_eq!(forged, saved);
    assert_eq!(rx_snapshot(&rx), previous);
    assert_eq!(rx.open(&mut old).unwrap(), MESSAGE);
    assert_eq!(rx.open(&mut valid).unwrap(), MESSAGE);
    assert_eq!(rx.rx_epoch, 1);
    assert_eq!((rx.window.top, rx.window.bits), (0, 1));
    assert_eq!(rx.open(&mut delayed_replay), Err(Error::Epoch));
}

#[test]
fn reflected_records_and_receipts_fail_at_the_originating_role() {
    let (mut client, mut server) = endpoints();
    for role in [&mut client, &mut server] {
        let mut frame = seal(role);
        let saved = frame;
        let before = rx_snapshot(role);
        assert_eq!(role.open(&mut frame), Err(Error::Auth));
        assert_eq!(frame, saved);
        assert_eq!(rx_snapshot(role), before);
        let reflected = role.receipt();
        let before = tx_snapshot(role);
        assert_eq!(role.acknowledge(&reflected), Err(Error::Auth));
        assert_eq!(tx_snapshot(role), before);
    }
    client.acknowledge(&server.receipt()).unwrap();
    server.acknowledge(&client.receipt()).unwrap();
}

#[test]
fn delayed_receipts_cannot_unlock_a_later_epoch() {
    let (mut tx, mut rx) = endpoints();
    let zero = rx.receipt();
    tx.ratchet().unwrap();
    assert_eq!(tx.acknowledge(&zero), Err(Error::Auth));
    assert_eq!(tx.ratchet(), Err(Error::Epoch));
    rx.open(&mut seal(&mut tx)).unwrap();
    let one = rx.receipt();
    tx.acknowledge(&one).unwrap();
    tx.ratchet().unwrap();
    let before = tx_snapshot(&tx);
    for old in [zero, one] {
        assert_eq!(tx.acknowledge(&old), Err(Error::Auth));
        assert_eq!(tx.ratchet(), Err(Error::Epoch));
        assert_eq!(tx_snapshot(&tx), before);
    }
    rx.open(&mut seal(&mut tx)).unwrap();
    tx.acknowledge(&rx.receipt()).unwrap();
    tx.ratchet().unwrap();
    assert_eq!((tx.tx_epoch, rx.rx_epoch), (3, 2));
}

#[path = "traffic_refinement.rs"]
mod refinement;
