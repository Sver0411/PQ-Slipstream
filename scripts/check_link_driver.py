#!/usr/bin/env python3
"""Compare Rust endpoint traffic to the published PQ-Slipstream transport model."""
import argparse
import csv
import subprocess
from collections import Counter
from pathlib import Path

from run_experiments import CONDITIONS, MTUS, PROFILES, ROOT, SEED, Exchange, Tape, stable_seed


class FixedTape:
    def __init__(self, delivered):
        self.prediction = delivered
        self.values = []

    def delivered(self, index):
        assert index == len(self.values)
        value = self.prediction(index)
        self.values.append(value)
        return value


def fixtures(mtu):
    offer_count = (832 + mtu - 38) // (mtu - 37)
    reply_count = (816 + mtu - 38) // (mtu - 37)
    always = lambda i: True
    # Baseline ordinals include the two guard messages in each direction.
    patterns = [
        ("lossless", always, always),
        ("hello-exhausted", lambda i: False, always),
        ("open-exhausted", lambda i: i < 1, always),
        ("offer-exhausted", lambda i: i < 2, always),
        ("reply-exhausted", always, lambda i: i < 3),
        ("finish-exhausted", always, lambda i: i < 4 + reply_count),
        ("first-ready-lost", always, lambda i: i != 1),
        ("first-offer-ack-lost", always, lambda i: i != 2),
        ("first-reply-ack-lost", lambda i: i != 3 + offer_count, always),
        ("one-offer-data-erasure", lambda i: i != 3, always),
        ("two-offer-data-erasures", lambda i: i not in (2, 4), always),
        ("offer-parity-lost", lambda i: i != 2 + offer_count, always),
        ("one-reply-data-erasure", always, lambda i: i != 4),
    ]
    for label, fwd, rev in patterns:
        yield label, [FixedTape(fwd), FixedTape(rev)]
    # These seeds correspond exactly to trials 0 through 7 in the published raw data.
    for channel in CONDITIONS:
        for trial in range(8):
            yield f"{channel}/{trial}", [
                Tape(channel, stable_seed(SEED, mtu, channel, trial, d)) for d in range(2)]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--out", type=Path, help="Optional per-case CSV evidence")
    args = parser.parse_args()
    cases, lines = [], []
    for mtu in MTUS:
        for name, tapes in fixtures(mtu):
            driver = Exchange(mtu, tapes)
            expected = driver.run(PROFILES[0])
            expected_tuple = (expected.stage, *driver.ordinal, expected.tx_bytes, expected.retransmit_rounds)
            cases.append((mtu, name, expected_tuple))
            # A direction may have zero transmissions, so provide one unused sentinel.
            directions = ["".join("1" if bit else "0" for bit in t.values) or "0" for t in tapes]
            lines.append(f"{mtu} {' '.join(directions)}\n")
    run = subprocess.run(["cargo", "run", "--offline", "--locked", "--quiet", "--release",
                          "--package", "pq-slipstream", "--example", "link_driver"],
                         cwd=ROOT, input="".join(lines), stdout=subprocess.PIPE, text=True, check=True)
    results = run.stdout.splitlines()
    assert len(results) == len(cases), (len(results), len(cases))
    rows = []
    for line, (mtu, label, expected) in zip(results, cases):
        stage, *counts = line.split()
        actual = (stage, *map(int, counts))
        if actual != expected:
            raise AssertionError(f"MTU {mtu}, {label}: model={expected}, compiled={actual}")
        rows.append({"mtu": mtu, "case": label, "terminal_stage": stage, "success": int(stage == "complete"),
                     "forward_packets": actual[1], "reverse_packets": actual[2], "wire_bytes": actual[3],
                     "retransmit_rounds": actual[4], "matches_model": 1})
    for mtu in MTUS:
        subset = [r for r in rows if r["mtu"] == mtu]
        assert {r["terminal_stage"] for r in subset} == {"complete", "hello", "open", "offer", "reply", "finish"}
        for r in subset:
            if r["case"].endswith("-exhausted"):
                assert r["terminal_stage"] == r["case"].split("-")[0]
    if args.out:
        args.out.parent.mkdir(parents=True, exist_ok=True)
        with args.out.open("w", newline="", encoding="utf-8") as stream:
            writer = csv.DictWriter(stream, fieldnames=list(rows[0]), lineterminator="\n")
            writer.writeheader()
            writer.writerows(rows)
    terminals = Counter(r["terminal_stage"] for r in rows)
    print(f"{len(rows)} compiled PQ-Slipstream traces match simulated stage, directional packet "
          f"counts, bytes and retransmission rounds across MTUs {', '.join(map(str, MTUS))}.")
    print("Terminal counts " + ", ".join(f"{stage}={count}" for stage, count in sorted(terminals.items())))


if __name__ == "__main__":
    main()
