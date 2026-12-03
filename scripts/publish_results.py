#!/usr/bin/env python3
"""Generate public measurements and tables from typed release evidence."""
import argparse
import csv
from dataclasses import dataclass
import gzip
import json
import re

from release_manifest import ROOT


@dataclass(frozen=True)
class TrialSummary:
    mtu: int
    cell: str
    arm: str
    n: int
    timely: int
    late: int
    miss: int
    slots: float
    packets: float
    size: float

    @classmethod
    def from_csv(cls, row):
        return cls(int(row["mtu"]), row["cell"], row["arm"], int(row["attempts"]),
                   int(row["timely192"]), int(row["late192"]), int(row["miss256"]),
                   float(row["slots_per_attempt"]), float(row["packets_per_attempt"]),
                   float(row["bytes_per_attempt"]))


def rows(path, compressed=False):
    with (gzip.open(path, "rt") if compressed else path.open()) as source:
        return list(csv.DictReader(source))


def arm(table, **keys):
    (result,) = [row for row in table if all(row[k] == str(v) for k, v in keys.items())]
    return result


def render(data):
    summary = [TrialSummary.from_csv(r) for r in rows(data/"ranked_summary.csv")]
    index = {(r.mtu, r.cell, r.arm): r for r in summary}
    coded, retained = (index[64, "iid30_bitmap", key] for key in ("rateless", "retained"))
    xor = index[64, "ge30_long_bitmap", "xor"]
    assert round(xor.packets, 2) == 135.39 and round(xor.slots, 2) == 140.81
    saving = arm(rows(data/"ranked_inference.csv"), mtu=64, cell="iid30_bitmap", control="retained", metric="packets")
    wake = rows(data/"wake_trials.csv.gz", True)

    def wake_totals(key):
        selected = [r for r in wake if (int(r["mtu"]), r["channel"], r["arm"]) == (128, "iid10", key)]
        return sum(int(r["timely"]) for r in selected), sum(int(r["bytes"]) for r in selected), len(selected)*32

    cgood, compact, wcount = wake_totals("compact")
    fgood, fresh, fcount = wake_totals("fresh")
    assert wcount == fcount
    wake_gain = (1 - compact/fresh)*100
    guard = arm(rows(data/"ranked_guard.csv"), puzzles="false")
    ratio = int(guard["retry_bytes"])/int(guard["background_bytes"])
    stack = (data/"matrix_stack.txt").read_text().split("materialized matrix")
    streaming, materialized = [[int(n) for n in re.findall(
        r"coded C handshake stack watermark=(\d+) bytes", part)] for part in stack]
    assert len(streaming) == len(materialized) == 3
    guard_size = int(re.search(r"resident Rust bytes guard=(\d+)", stack[0])[1])
    allocations = [int(n) for n in re.findall(r"ranked C11 allocation gate: (\d+)", stack[0])]
    assert allocations == [0] and "positive control detected" in stack[0]
    timing = json.loads((data/"timing-release/checkpoints.json").read_text())
    assert timing["passed"]
    conformance = len(rows(data/"ranked_link.csv.gz", True))
    bullet = [
        "| Measurement | Result |",
        "|---|---|",
        f"| Timely handshake, {coded.mtu} B datagrams | **{coded.timely}/{coded.n} vs {retained.timely}/{retained.n}** by slot 192 with 30% independent loss and a 72-slot partial-feedback blackout |",
        f"| Handshake traffic | **{float(saving['effect']):.2f} fewer packets per attempt**, paired 95% interval [{float(saving['ci_low']):.2f}, {float(saving['ci_high']):.2f}], across the full 256-slot budget |",
        f"| Sleeping devices | **{wake_gain:.2f}% fewer wire bytes per scheduled wake**, with {cgood:,}/{wcount:,} timely receipts for compact resumption and {fgood:,}/{fcount:,} for a fresh handshake on each wake |",
        f"| C11 memory | **{max(streaming):,} B** observed streaming stack high-water and **{guard_size} B** resident Guard with no per-peer state before admission |",
        f"| Pre-admission reply cost | **{ratio:.2f}×** protocol-byte amplification during the background HELLO cohort |",
        f"| Linked allocation gate | **{allocations[0]} heap allocations** on the exercised ranked C11 paths, with the linked positive control detected |",
        f"| Host timing gate | **{timing['raw_production_crossings']} production timing crossings** across {timing['raw_production_checks']} prespecified raw checks, with the leaky control detected |",
    ]
    readme = "\n".join(bullet)
    lines = [
        "# Experiment results", "", readme, "",
        f"The ranked Rust and linked C11 drivers agree on **{conformance:,}** attempts. A fingerprint covers length-prefixed bytes, direction, and transmission slot. The check also compares terminal stage, control attempts, directional packet counts, repairs, and idle slots.",
        "", "## 64 B handshake results", "",
        "Completion is counted when the client validates DONE. Packets, slots and protocol bytes are means over all attempts through the 256-slot budget. A slot can be idle or carry one datagram. The 192-slot deadline is evaluated on those same runs.",
        "", "| Channel | Policy | By slot 192 | By slot 256 | Packets/attempt | Slots/attempt | Bytes/attempt |",
        "|---|---|---:|---:|---:|---:|---:|",
    ]
    labels = {
        "iid30": "30% independent loss", "iid30_bitmap": "30% loss + bitmap blackout",
        "ge30_long": "Long bursts", "ge30_long_bitmap": "Long bursts + bitmap blackout",
        "iid30_all_feedback": "30% loss + all feedback blackout", "no_done": "DONE outage",
        "reverse": "Reverse outage",
    }
    for r in summary:
        if r.mtu == 64 and r.cell in labels:
            lines.append(f"| {labels[r.cell]} | {r.arm} | {r.timely}/{r.n} | {r.n-r.miss}/{r.n} | {r.packets:.2f} | {r.slots:.2f} | {r.size:,.2f} |")
    lines += [
        "", "[Full loss grid](ranked_summary.csv) · [Paired differences](ranked_inference.csv) · [Raw Rust/C11 conformance rows](ranked_link.csv.gz) · [Frozen design](ranked_design.json)",
        "", "## Sleep–wake and storage", "",
        f"At 128 B MTU with 10% independent loss, compact resumption sent {compact/wcount:,.2f} protocol B per scheduled wake and fresh retained bootstrap sent {fresh/fcount:,.2f} B. Compact encoding sends one 12 B measurement in a 29 B report and a 17 B receipt. The arms have different key lifetimes and bootstrap schedules.",
        "", "[Wake summary](wake_summary.csv) · [Raw wake trajectories](wake_trials.csv.gz) · [Journal and sink publication](lease_crash.csv)",
        "", "## Host and target builds", "",
        f"The matched materialized C11 build used {max(materialized):,} B of observed host stack. Per-role initialization, exchange and rejection watermarks are in the build log.",
        "", "[C11 watermarks](matrix_stack.txt) · [Timing capture](timing-release/checkpoints.json) · [STM32F072RB](cortex_m0.json) · [ESP32-C3](esp32c3.json) · [Release checksums](SHA256SUMS)", "",
    ]
    return readme, "\n".join(lines)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    readme = ROOT/"README.md"
    evidence = ROOT/"results"
    public, report = render(evidence)
    original = readme.read_text()
    start, stop = "<!-- RESULTS:BEGIN -->", "<!-- RESULTS:END -->"
    assert original.count(start) == original.count(stop) == 1
    before, after = original.split(start)[0], original.split(stop)[1]
    replacement = f"{before}{start}\n\n{public}\n\n{stop}{after}"
    for path, text in ((readme, replacement), (evidence/"EXPERIMENTS.md", report)):
        if args.check:
            assert path.read_text() == text, f"out-of-date generated measurements in {path.name}"
        else:
            path.write_text(text)
    print("Public result tables match typed evidence")


if __name__ == "__main__":
    main()
