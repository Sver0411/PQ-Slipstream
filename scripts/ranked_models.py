#!/usr/bin/env python3
"""Finite symbolic admission, wire handoff and exact lossy feedback checks."""
import argparse
from collections import defaultdict, deque
from fractions import Fraction as F
from itertools import product
import json
from pathlib import Path


def pool(mutate=None):
    # Per-principal phases: no OPEN, admitted, locally decoded, authenticated
    # terminal ACK received, live. Each open can reserve at most one of two slots.
    start = (0, (0, 0, 0), (0, 0, 0), (0, 0), 0)
    seen, queue = {start}, deque([start])
    transitions = 0
    max_occupied = 0
    while queue:
        state = queue.popleft()
        tick, phases, repairs, work, backlog = state
        occupancy = sum(phase > 0 for phase in phases)
        assert occupancy <= 2 and max(work) <= 64 and max(repairs) <= 2 and backlog <= 2
        max_occupied = max(occupancy, max_occupied)
        next_steps = [("background", (tick, phases, repairs, work, min(2, backlog + 1))),
                      ("drain", (tick, phases, repairs, work, max(0, backlog - 1)))]
        if tick == 0:
            next_steps.append(("expire", (1, start[1], start[2], start[3], backlog)))
        for peer, phase in enumerate(phases):
            def change(n):
                return phases[:peer] + (n,) + phases[peer + 1:]
            if phase == 0 and occupancy < 2:
                next_steps.append(("valid_open", (tick, change(1), repairs, work, backlog)))
            if mutate == "early_slot" and phase == 0 and occupancy < 2:
                next_steps.append(("invalid_open", (tick, change(1), repairs, work, backlog)))
            if peer < 2 and work[peer] == 0:
                for checks in (1, 64):
                    client_work = work[:peer] + (checks,) + work[peer + 1:]
                    next_steps.append(("bounded_retry", (tick, phases, repairs, client_work, backlog)))
            if phase == 1 and repairs[peer] < 2:
                next_steps.append(("repair", (tick, phases, repairs[:peer] + (repairs[peer] + 1,) + repairs[peer + 1:], work, backlog)))
            if phase == 1:
                next_steps.append(("decode", (tick, change(2), repairs, work, backlog)))
            if phase == 2:
                next_steps.append(("auth_complete", (tick, change(3), repairs, work, backlog)))
                if mutate == "implicit_turn":
                    next_steps.append(("decode", (tick, change(3), repairs, work, backlog)))
            if phase == 3:
                next_steps.append(("auth_finish_done", (tick, change(4), repairs, work, backlog)))
            # Invalid cookie or binder, replay from prior bucket, forged row or
            # rank, unauthorized sources and replays of current OPEN stutter.
            next_steps.extend((kind, state) for kind in
                              ("invalid_open", "expired_open", "wrong_peer", "bad_repair", "bad_rank", "duplicate_open"))
        for event, new in next_steps:
            transitions += 1
            new_phases = new[1]
            assert all(old != 0 or incoming == 0 or event == "valid_open"
                       for old, incoming in zip(phases, new_phases))
            assert all(old != 2 or incoming != 3 or event == "auth_complete"
                       for old, incoming in zip(phases, new_phases))
            if event != "expire":
                assert all(old <= incoming for old, incoming in zip(phases, new_phases))
            if new not in seen:
                seen.add(new)
                queue.append(new)
    return {"states": len(seen), "transitions": transitions, "max_occupied": max_occupied,
            "slots": 2, "principals": 3, "buckets": 2, "repairs_per_peer": 2,
            "queue_limit": 2, "max_client_checks": 64}


def span(mask, basis):
    return basis | frozenset(row ^ mask for row in basis)


def experiment(tape, policy, suppressed):
    """An independent two-symbol executable oracle with one frame per burst."""
    basis, pending = {0}, 3
    confirmed = False
    heard = False
    packets, bytes_sent = 0, 0
    for slot, delivered in enumerate(tape[::2]):
        if confirmed:
            break
        if slot < 2:
            row = 1 << slot
        elif policy == "rateless" and not heard:
            row = 1 + (slot - 2) % 3
        else:
            indices = [1 << i for i in range(2) if pending & (1 << i)]
            row = indices[slot % len(indices)]
        packets += 1
        bytes_sent += 55 if row == 2 else 64
        heard = delivered and slot >= suppressed and tape[2 * slot + 1]
        if delivered:
            basis = basis | {row ^ x for x in basis}
            packets += 1
            bytes_sent += 36 if len(basis) == 4 else 40
            if heard:
                pivots = set(x & -x for x in basis)
                pending = 3 ^ sum(pivots)
                confirmed = pending == 0
    return confirmed, packets, bytes_sent


def outcomes(channel):
    if channel == "iid":
        return ((F(7, 10), F(0)), (F(7, 10), F(0))), ((F(3, 10), F(0)), (F(3, 10), F(0)))
    # Deterministic delivery given Gilbert state. Starting distribution is
    # stationary. Loss states also advance during an idle feedback opportunity.
    return ((F(11, 14), F(3, 14)), (F(0), F(0))), ((F(0), F(0)), (F(1, 2), F(1, 2)))


def step(prob, matrix):
    return tuple(sum(prob[i] * matrix[i][j] for i in range(2)) for j in range(2))


def exact(policy, channel, suppressed, rounds):
    deliver, erase = outcomes(channel)
    initial = (F(1), F(0)) if channel == "iid" else (F(7, 10), F(3, 10))
    dist = {(frozenset([0]), 3, False, False, 0): initial}
    reward = [F(0), F(0)]
    for burst in range(rounds):
        nxt = defaultdict(lambda: (F(0), F(0)))
        for (basis, pending, last_ack, done, _), p in dist.items():
            if done:
                out = (basis, pending, last_ack, True, 0)
                nxt[out] = tuple(a + b for a, b in zip(nxt[out], p))
                continue
            symbols = tuple(i for i in (1, 2) if pending & i)
            row = ((1 << burst) if burst < 2 else
                   1 + (burst - 2) % 3 if policy == "rateless" and (burst < suppressed or not last_ack) else
                   symbols[burst % len(symbols)])
            for copied, receive_matrix in ((False, erase), (True, deliver)):
                p1 = step(p, receive_matrix)
                got = span(row, basis) if copied else basis
                reward[0] += sum(p1) * (1 + copied)
                reward[1] += sum(p1) * ((55 if row == 2 else 64) + (36 if len(got) == 4 else 40) * copied)
                for ack, feedback_matrix in ((False, erase), (True, deliver)):
                    p2 = step(p1, feedback_matrix)
                    bitmap = (3 ^ sum({x & -x for x in got})) if copied and ack and burst >= suppressed else pending
                    # The policy's last feedback observation is only true
                    # when both a row and its feedback arrived.
                    out = (got, bitmap, copied and ack and burst >= suppressed, bitmap == 0, 0)
                    nxt[out] = tuple(a + b for a, b in zip(nxt[out], p2))
        dist = {s: p for s, p in nxt.items() if sum(p)}
    return (sum(sum(p) for s, p in dist.items() if s[3]), *reward)


def compare_loss():
    rows = []
    rounds = 4
    for policy, channel, suppressed in product(("retained", "rateless"), ("iid", "ge"), (0, 2)):
        deliver, erase = outcomes(channel)
        initial = (F(1), F(0)) if channel == "iid" else (F(7, 10), F(3, 10))
        expectation = (F(0), F(0), F(0))
        for tape in product((False, True), repeat=rounds * 2):
            p = initial
            for event in tape:
                p = step(p, deliver if event else erase)
            expectation = tuple(x + sum(p) * y for x, y in zip(expectation, experiment(tape, policy, suppressed)))
        result = exact(policy, channel, suppressed, rounds)
        assert result == expectation, (policy, channel, suppressed, result, expectation)
        rows.append({"policy": policy, "channel": channel, "suppressed_first_rounds": suppressed,
                     "completion": str(result[0]), "packets": str(result[1]), "bytes": str(result[2])})
    return rows


def handoff(mutant=None):
    """Reachable paired controls, with packet authentication and delivery explicit."""
    start = (0, 0)
    seen, backlog = {start}, deque([start])
    accepted = rejected = 0
    actions = ("offer_decode", "emit_complete", "offer_complete", "emit_turn", "turn", "turn_ack",
               "reply_row", "reply_decode", "finish", "done")
    while backlog:
        client, server = backlog.popleft()
        for action, context, shape in product(actions, ("current", "old"), ("valid", "bad")):
            state = (client, server)
            output = False
            if context == "current" and shape == "valid":
                if action == "offer_decode" and server == 0:
                    state, output = (client, 1), True
                if action == "emit_complete" and server >= 1:
                    state, output = (client, max(server, 2)), True
                if action == "offer_complete" and server >= 2:
                    state, output = (max(client, 1), server), True
                if action == "emit_turn" and client >= 1:
                    state, output = (max(client, 2), server), True
                if action == "turn" and (server >= 2 or mutant == "early_turn"):
                    # Possession of an authenticated control is represented independently
                    # of the receiving API's state, as in the compiled shadow fixture.
                    state, output = (client, max(server, 3)), True
                if action == "turn_ack" and server >= 3 and (client >= 2 or mutant == "early_ack"):
                    state, output = (max(client, 3), server), True
                if action == "reply_row" and server >= 3 and (client >= 3 or mutant == "early_reply"):
                    output = True
                if action == "reply_decode" and client >= 3:
                    state, output = (max(client, 4), server), True
                if action == "finish" and client >= 4 and server >= 3:
                    state, output = (client, max(server, 4)), True
                if action == "done" and client >= 4 and server >= 4:
                    state, output = (5, server), True
            assert output or state == (client, server)
            assert not output or (context, shape) == ("current", "valid")
            if output:
                accepted += 1
                assert action != "reply_row" or client >= 3
                assert action != "turn_ack" or client >= 2
                assert action != "turn" or server >= 2
            else:
                rejected += 1
            if state not in seen:
                seen.add(state)
                backlog.append(state)
    assert (5, 4) in seen
    return {"states": len(seen), "accepted_inputs": accepted, "rejected_inputs": rejected,
            "refinement": ["Rust ranked unit tests", "C11 ranked refinement fixture"]}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--out", type=Path, default=Path("results/ranked_models.json"))
    args = parser.parse_args()
    report = {"pool": pool(), "mutants": {}, "lossy_feedback": compare_loss(),
              "ranked_endpoint_controls": handoff()}
    for mutant in ("early_turn", "early_ack", "early_reply"):
        try:
            handoff(mutant)
        except AssertionError:
            report["mutants"][mutant] = "detected"
        else:
            raise AssertionError(f"missed {mutant}")
    for mutant in ("early_slot", "implicit_turn"):
        try:
            pool(mutant)
        except AssertionError:
            report["mutants"][mutant] = "detected"
        else:
            raise AssertionError(f"missed {mutant}")
    a = [sum((F(1, 1) / (1 - F(1, 2**j))) for j in range(1, k + 1)) for k in (4, 10, 31)]
    assert all(x < k + F(1607, 1000) for x, k in zip(a, (4, 10, 31)))
    report["uniform_binary_rows_overhead_at_q1"] = {k: float(x-k) for x, k in zip(a, (4, 10, 31))}
    args.out.write_text(json.dumps(report, indent=2) + "\n")
    print(f"{report['pool']['states']} pool states, {len(report['mutants'])} mutants detected, 8 rational feedback cross-checks")


if __name__ == "__main__":
    main()
