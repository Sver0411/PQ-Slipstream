"""Finite reachability for one directional half of traffic.rs.

Three epochs (0..2), four sends per epoch (sequence numbers 0..3), replay
window width three. Send, deliver, receipt publication/delivery and ratchet
can interleave arbitrarily. The network retains all published messages.

Honest endpoints use an ideal AEAD/MAC and unique symbolic key derivations.
Symmetric directions have disjoint initial keys; arbitrary reflected traffic
is included as an invalid-tag class. Payloads are represented by one atom per
nonce: distinct bodies cannot validate under a retained tag. On promotion we
discard the retired epoch's ghost receive history. Its entire emitted prefix
remains available for rollback checks. Rejecting a packet is a self-loop.
"""
from collections import deque
from functools import lru_cache
from typing import NamedTuple

EPOCHS = 3
SEQUENCES = 4
WINDOW = 3
MASK = (1 << WINDOW) - 1
ROOT = ("c2s",)
OTHER_ROOT = ("s2c",)


@lru_cache(maxsize=None)
def advance(key):
    return ("PQS1/next-epoch", key)


def key_chain(root):
    keys = [root]
    for _ in range(1, EPOCHS):
        keys.append(advance(keys[-1]))
    return tuple(keys)


KEYS = key_chain(ROOT)
OTHER_KEYS = key_chain(OTHER_ROOT)


class State(NamedTuple):
    tx: int = 0
    tx_key: tuple = ROOT
    waiting: bool = False
    rx: int = 0
    rx_key: tuple = ROOT
    top: int = 0
    bits: int = 0
    sent: tuple = (0,) * EPOCHS  # Number of records emitted in each epoch
    receipts: int = 0            # Epochs for which receipt() has been published
    history: int = 0             # Independent, untruncated RX history in this epoch


class Packet(NamedTuple):
    kind: str
    epoch: int
    seq: int
    body: str
    tag: tuple


def record(key, epoch, seq):
    return Packet("record", epoch, seq, "m", ("aead", key, epoch, seq, "m"))


def receipt(key, epoch):
    return Packet("receipt", epoch, 0, "", ("PQS1/received", key, epoch))


@lru_cache(maxsize=None)
def insert(top, bits, seq, replay_guard):
    if seq > top:
        return seq, ((bits << (seq - top)) | 1) & MASK
    age = top - seq
    if age >= WINDOW or (replay_guard and bits & (1 << age)):
        return None
    return top, bits | (1 << age)


def receive(s, p, replay_guard):
    if p.kind != "record":
        return None
    promoting = p.epoch != s.rx
    if promoting and p.epoch != s.rx + 1:
        return None
    key = advance(s.rx_key) if promoting else s.rx_key
    window = insert(0, 0, p.seq, replay_guard) if promoting else insert(s.top, s.bits, p.seq, replay_guard)
    if window is None or p.tag != ("aead", key, p.epoch, p.seq, p.body):
        return None
    return s._replace(rx=p.epoch, rx_key=key, top=window[0], bits=window[1])


def acknowledge(s, p):
    # The production ACK compares the complete canonical 21-byte receipt.
    if p != receipt(s.tx_key, s.tx):
        return None
    return s._replace(waiting=False)


@lru_cache(maxsize=None)
def bad_packets(epoch, seq):
    """Representative rejected wire equivalence classes at this header.

    The ideal tag comparison succeeds only on exact agreement of the
    authenticated tuple. All unmatched tags at the same header are equivalent.
    """
    p = record(KEYS[epoch], epoch, seq)
    r = receipt(KEYS[epoch], epoch)
    return (
        p._replace(tag=("arbitrary",)), p._replace(body="changed"),
        p._replace(seq=(seq + 1) % SEQUENCES),
        p._replace(epoch=(epoch + 1) % EPOCHS),
        record(OTHER_KEYS[epoch], epoch, seq),
        p._replace(tag=r.tag), p._replace(kind="receipt"),
        r._replace(tag=("arbitrary",)), r._replace(epoch=(epoch + 1) % EPOCHS),
        receipt(OTHER_KEYS[epoch], epoch), r._replace(kind="record"),
    )


class ReplayViolation(AssertionError):
    """Raised only for a duplicate that reached application delivery."""


def explore(replay_guard):
    initial = State()
    queue = deque([initial])
    visited = {initial}
    counts = dict(states=0, enabled_transitions=0, honest_delivery_attempts=0,
                  accepted_records=0, duplicate_rejections=0,
                  outside_window_rejections=0, seen_outside_window_rejections=0,
                  unseen_outside_window_rejections=0, retired_epoch_rejections=0,
                  receipt_attempts=0, invalid_packet_checks=0,
                  authenticated_promotions=0, max_lag=0)
    # All invalid packet processing depends only on the receiver and sender
    # projections below. Memoize these self-loops across equivalent states.
    checked_invalid = set()
    while queue:
        s = queue.popleft()
        counts["states"] += 1
        lag = s.tx - s.rx
        assert 0 <= lag <= 1
        assert not lag or s.waiting
        assert s.tx_key == KEYS[s.tx] and s.rx_key == KEYS[s.rx]
        if not lag:
            assert s.tx_key == s.rx_key
        counts["max_lag"] = max(counts["max_lag"], lag)
        history_top = max(0, s.history.bit_length() - 1)
        assert s.top == history_top
        expected_bits = sum(1 << (history_top - i) for i in range(SEQUENCES)
                            if s.history & (1 << i) and 0 <= history_top - i < WINDOW)
        assert s.bits == expected_bits
        successors = []
        if s.sent[s.tx] < SEQUENCES:
            sent = list(s.sent)
            sent[s.tx] += 1
            successors.append(s._replace(sent=tuple(sent)))
        if not s.waiting and s.tx + 1 < EPOCHS:
            successors.append(s._replace(tx=s.tx + 1, tx_key=advance(s.tx_key), waiting=True))
        if not s.receipts & (1 << s.rx):
            successors.append(s._replace(receipts=s.receipts | (1 << s.rx)))

        projection = (s.tx, s.rx, s.top, s.bits)
        if projection not in checked_invalid:
            checked_invalid.add(projection)
            for e in range(EPOCHS):
                for seq in range(SEQUENCES):
                    for bad in bad_packets(e, seq):
                        assert receive(s, bad, replay_guard) is None
                        assert acknowledge(s, bad) is None
                        counts["invalid_packet_checks"] += 2

        for e, n in enumerate(s.sent):
            if s.receipts & (1 << e):
                counts["receipt_attempts"] += 1
                r = receipt(KEYS[e], e)
                assert receive(s, r, replay_guard) is None
                ack = acknowledge(s, r)
                if e != s.tx:
                    assert ack is None
                else:
                    assert ack is not None and not ack.waiting and s.rx == e
                    successors.append(ack)
            for seq in range(n):
                counts["honest_delivery_attempts"] += 1
                packet = record(KEYS[e], e, seq)
                assert acknowledge(s, packet) is None
                new = receive(s, packet, replay_guard)
                duplicate = e == s.rx and bool(s.history & (1 << seq))
                too_old = e == s.rx and seq <= history_top - WINDOW
                if new is not None and duplicate:
                    raise ReplayViolation(f"accepted epoch {e} sequence {seq} twice")
                # Independent oracle computes acceptance from untruncated history.
                expect = e in (s.rx, s.rx + 1) and not too_old and not duplicate
                assert (new is not None) == expect
                if new is None:
                    counts["duplicate_rejections"] += int(duplicate)
                    counts["outside_window_rejections"] += int(too_old)
                    counts["seen_outside_window_rejections"] += int(too_old and duplicate)
                    counts["unseen_outside_window_rejections"] += int(too_old and not duplicate)
                    counts["retired_epoch_rejections"] += int(e < s.rx)
                    continue
                assert new.rx >= s.rx and new.rx_key == KEYS[e]
                counts["accepted_records"] += 1
                counts["authenticated_promotions"] += int(e > s.rx)
                history = s.history if e == s.rx else 0
                successors.append(new._replace(history=history | (1 << seq)))
        counts["enabled_transitions"] += len(successors)
        for new in successors:
            if new not in visited:
                visited.add(new)
                queue.append(new)
    return counts


def check_traffic():
    counts = explore(replay_guard=True)
    assert all(counts.values()), "every claimed transition category needs coverage"
    try:
        explore(replay_guard=False)
    except ReplayViolation:
        counts["replay_mutant_detected"] = 1
    else:
        raise AssertionError("negative control failed to detect a repeated delivery")
    return {"epochs": EPOCHS, "sequences_per_epoch": SEQUENCES, "window_width": WINDOW, **counts}


if __name__ == "__main__":
    import json
    print(json.dumps(check_traffic(), sort_keys=True, indent=2))
