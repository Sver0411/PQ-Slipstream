#!/usr/bin/env python3
"""Check finite security invariants and evaluate the selective ARQ recurrence."""
import argparse
from collections import defaultdict
from functools import lru_cache
import itertools
import json
import math
from pathlib import Path

from model_handshake import check_binding, check_fragment_auth, check_guard, check_handshake
from model_traffic import check_traffic

MTUS = (64, 128, 256)


@lru_cache(maxsize=None)
def flight_probability(n, p, rounds):
    """Distribution after the last feedback. Omit completed states from the frontier."""
    q = 1 - p
    active = {(n, n, False): 1.0}  # unknown to sender, actually missing, retained parity
    for r in range(rounds):
        after = defaultdict(float)
        for (pending, missing, retained), mass in active.items():
            # Receiving an already buffered fragment may elicit a completion ACK.
            repeats = pending - missing
            repeat_events = ((False, p**repeats), (True, 1-p**repeats))
            parity_events = ((False, p), (True, q)) if r == 0 else ((False, 1.0),)
            for new in range(missing + 1):
                prob_data = math.comb(missing, new) * q**new * p**(missing-new)
                for (dup, p_dup), (parity_arrives, p_par) in itertools.product(repeat_events, parity_events):
                    prob = mass * prob_data * p_dup * p_par
                    if not prob:
                        continue
                    parity = retained or parity_arrives
                    left = missing - new
                    if parity and left == 1:
                        left = 0
                    p_feedback = q if new or dup or parity_arrives else 0
                    if p_feedback < 1:
                        after[pending, left, parity] += prob * (1 - p_feedback)
                    if left and p_feedback:
                        after[left, left, parity] += prob * p_feedback
        active = after
    result = 1 - sum(active.values())
    assert -1e-10 <= result <= 1+1e-10
    return max(0.0, min(1.0, result))


def enumerate_one_round(n, p):
    total = 0.0
    for bits in itertools.product((0, 1), repeat=n+2):
        if bits[-1] and sum(bits[:-1]) >= n:
            total += (1-p)**sum(bits) * p**bits.count(0)
    return total


def completion():
    for n in (1, 2, 3):
        for p in (0, .1, .3, 1):
            exact = enumerate_one_round(n, p)
            assert math.isclose(flight_probability(n,p,1), exact, abs_tol=1e-12)
            assert math.isclose(exact, (1-p)**(n+1)*(1+n*p), abs_tol=1e-12)
    rows = []
    for mtu in MTUS:
        sizes = tuple(math.ceil(L / (mtu - 37)) for L in (832,816))
        assert max(sizes) <= 31
        for p in (0, .05, .10, .15, .20, .25, .30):
            # Three independent two-packet control exchanges, two flights.
            controls = (1-(1-(1-p)**2)**6)**3
            prob = controls * math.prod(flight_probability(n,p,6) for n in sizes)
            assert (p != 0 or prob == 1) and 0 <= prob <= 1
            rows.append({"mtu":mtu,"iid_loss":p,"six_attempt_completion":prob})
    return rows


def burst_bounds():
    # Conditional on any starting channel state, bound a round by the event
    # that all its data and its ACK arrive. Idle time freezes each direction.
    def data_run(n):
        probabilities = []
        for good, bad in ((1., 0.), (0., 1.)):
            for _ in range(n):
                g, b = .98 * good, .20 * bad
                good, bad = .95 * g + .20 * b, .05 * g + .80 * b
            probabilities.append(good + bad)
        return min(probabilities)

    def stage(n):
        per_attempt = data_run(n) * data_run(1)
        return -math.expm1(6 * math.log1p(-per_attempt))
    rows = {}
    for mtu in MTUS:
        sizes = [math.ceil(length / (mtu - 37)) for length in (832,816)]
        rows[mtu] = stage(1)**3 * math.prod(stage(n) for n in sizes)
        assert 0 < rows[mtu] <= 1
    return rows


def guard_work():
    # SHA-256 compression count: message, one padding byte and 8-byte length.
    def sha(length): return (length+9+63)//64
    def hmac(length): return sha(64+length) + sha(64+32)
    mac_cookie = hmac(len(b"PQS1/source-cookie")+16+25)
    puzzle = sha(len(b"PQS1/work")+16+4)
    psk = hmac(len(b"PQS1/admit")+45)
    bind = sha(len(b"PQS1/open")+61) + hmac(len(b"PQS1/fragments")+32)
    ack = hmac(20)
    assert (mac_cookie,puzzle,psk,bind,ack) == (5,1,4,6,4)
    assert all(tx <= rx for rx,tx in [(64,41),(61,36),(61,0),(1,0)])
    return {"challenge_compressions":mac_cookie, "failed_open_max_compressions":mac_cookie+puzzle+psk,
            "valid_open_and_ready_max_compressions":mac_cookie+puzzle+psk+bind+ack,
            "prevalidation_max_datagram_response_over_input":41/64}


def main():
    if not __debug__:
        raise RuntimeError("invariant checks require normal Python mode")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--out", type=Path)
    args = parser.parse_args()
    report = {"admission":check_guard(), "transcript":check_binding(), "fragments":check_fragment_auth(),
              "handshake":{mtu:check_handshake(mtu) for mtu in MTUS},
              "traffic":check_traffic(), "work":guard_work(), "iid":completion(),
              "ge_six_attempt_lower_bounds":burst_bounds()}
    summary = json.dumps(report, indent=2, sort_keys=True)
    if args.out:
        args.out.write_text(summary+"\n")
    print(summary)


if __name__ == "__main__":
    main()
