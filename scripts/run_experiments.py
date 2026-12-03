#!/usr/bin/env python3
"""Deterministic, offline packet-delivery and admission accounting for PQ-Slipstream."""
import argparse
import csv
import gzip
import hashlib
import io
import json
import math
import random
import statistics
from dataclasses import asdict, dataclass
from pathlib import Path
from xml.sax.saxutils import escape

ROOT = Path(__file__).resolve().parents[1]
MTUS = (64, 128, 256)
CONDITIONS = tuple(f"IID-{p:02d}" for p in range(0, 31, 5)) + ("GE",)
SEED = 20261202
HORIZON_MS = 20_000
RTT_MS = 100
TIMEOUT_MS = 300
BITS_PER_SECOND = 38_400
ATTEMPTS = 6
FRAGMENT_HEADER = 37


@dataclass(frozen=True)
class Profile:
    name: str
    guard: bool = True
    arq: str = "selective"
    parity: bool = True
    bodies: tuple = (832, 816)
    ratchet: bool = True


PROFILES = (
    Profile("PQ-Slipstream"),
    Profile("WholeFlight-PQ", False, "whole", False),
    Profile("RetainFrag-PQ", False, "retain", False),
    Profile("Classical-X25519", bodies=(32, 48)),
    Profile("PQ-NoCookie-Stateful", False),
    Profile("Slipstream-NoFEC", parity=False),
    Profile("Slipstream-NoRatchet", ratchet=False),
    Profile("Naive-MAC-Only", False, "mac", False, (), False),
)


def stable_seed(*parts):
    label = "|".join(str(p) for p in parts).encode()
    return int.from_bytes(hashlib.sha256(label).digest()[:8], "big")


class Tape:
    """Shared by protocols at matching directional transmission ordinals."""
    def __init__(self, condition, seed):
        self.rng = random.Random(seed)
        self.values = []
        self.burst = condition == "GE"
        self.p = 0 if self.burst else int(condition.split("-")[1]) / 100
        # Stationary probability of the bad state, 0.05 / (0.05 + 0.20).
        self.bad = self.rng.random() < 0.20

    def delivered(self, index):
        if index == len(self.values):
            if self.burst:
                lost = self.rng.random() < (0.80 if self.bad else 0.02)
                change = self.rng.random() < (0.20 if self.bad else 0.05)
                self.bad ^= change
            else:
                lost = self.rng.random() < self.p
            self.values.append(not lost)
        return self.values[index]


@dataclass
class Result:
    success: int = 0
    stage: str = ""
    elapsed_ms: float = 0
    score_ms: float = 0
    tx_bytes: int = 0
    tx_packets: int = 0
    retransmit_rounds: int = 0


class Exchange:
    def __init__(self, mtu, tapes):
        self.mtu = mtu
        self.tapes = tapes
        self.ordinal = [0, 0]
        self.out = Result()

    def send(self, direction, size):
        assert 0 < size <= self.mtu
        self.out.tx_bytes += size
        self.out.tx_packets += 1
        self.out.elapsed_ms += size * 8000 / BITS_PER_SECOND
        index = self.ordinal[direction]
        self.ordinal[direction] += 1
        return self.tapes[direction].delivered(index)

    def finish_round(self, ack):
        self.out.elapsed_ms += RTT_MS if ack else TIMEOUT_MS

    def control(self, request, response):
        for attempt in range(ATTEMPTS):
            self.out.retransmit_rounds += int(attempt > 0)
            ack = self.send(0, request) and self.send(1, response)
            self.finish_round(ack)
            if ack:
                return True
        return False

    def flight(self, direction, length, profile):
        payload = self.mtu - FRAGMENT_HEADER
        sizes = [FRAGMENT_HEADER + min(payload, length - offset)
                 for offset in range(0, length, payload)]
        full = (1 << len(sizes)) - 1
        retained, pending = 0, full
        have_parity = False
        for attempt in range(ATTEMPTS):
            self.out.retransmit_rounds += int(attempt > 0)
            received_any = False
            for i, size in enumerate(sizes):
                if pending & (1 << i) and self.send(direction, size):
                    received_any = True
                    retained |= 1 << i
            if attempt == 0 and profile.parity and self.send(direction, self.mtu):
                received_any = True
                have_parity = True
            missing = full ^ retained
            if have_parity and missing.bit_count() == 1:
                retained = full
            complete = retained == full
            # One aggregate ACK per nonempty burst for selective feedback.
            # Completion is cached, including when its ACK was erased.
            feedback = received_any and (complete or profile.arq == "selective")
            ack = feedback and self.send(1 - direction, 40)
            self.finish_round(ack)
            if ack and complete:
                return True
            if ack and profile.arq == "selective":
                pending = full ^ retained
            if profile.arq == "whole" and not complete:
                retained = 0
        return False

    def run(self, profile):
        if profile.arq == "mac":
            steps = [("mac", lambda: self.control(36, 36))]
        else:
            steps = []
            if profile.guard:
                steps.extend([("hello", lambda: self.control(64, 41)),
                              ("open", lambda: self.control(61, 36))])
            steps.extend([
                ("offer", lambda: self.flight(0, profile.bodies[0], profile)),
                ("reply", lambda: self.flight(1, profile.bodies[1], profile)),
                ("finish", lambda: self.control(36, 36))])
        for name, step in steps:
            if not step():
                self.out.stage = name
                break
        else:
            self.out.success = 1
            self.out.stage = "complete"
        assert self.out.elapsed_ms < HORIZON_MS
        self.out.score_ms = self.out.elapsed_ms if self.out.success else HORIZON_MS
        return self.out


def quantile(sorted_values, p):
    if not sorted_values:
        return ""
    pos = (len(sorted_values) - 1) * p
    i = int(pos)
    return sorted_values[i] + (pos - i) * (sorted_values[math.ceil(pos)] - sorted_values[i])


def sign_test(differences):
    # An exact two-sided paired sign test conditional on the number of non-ties.
    pos = sum(d > 0 for d in differences)
    neg = sum(d < 0 for d in differences)
    n = pos + neg
    if not n:
        return 1.0
    return min(1.0, (2 * sum(math.comb(n, k) for k in range(min(pos, neg) + 1))) / 2**n)


def holm(rows):
    order = sorted(rows, key=lambda r: r["sign_p"])
    adjusted = 0
    for i, row in enumerate(order):
        adjusted = max(adjusted, min(1, (len(order) - i) * row["sign_p"]))
        row["holm_p"] = adjusted


def paired_summary(mtu, channel, reference, other, name, draws):
    # The clock is in exact 1/24 ms ticks for this link. Rounding removes
    # floating-point accumulation differences between identical wire totals.
    delta = [round((a.score_ms - b.score_ms) * 24) / 24 for a, b in zip(reference, other)]
    mean = statistics.fmean(delta)
    if min(delta) == max(delta):
        lo = hi = mean
    else:
        estimates = sorted(sum(map(delta.__getitem__, indices)) / len(delta)
                           for indices in draws)
        lo, hi = quantile(estimates, .025), quantile(estimates, .975)
    return {"mtu": mtu, "channel": channel, "comparator": name, "pairs": len(delta),
            "mean_delta_ms": mean, "bootstrap_low_ms": lo, "bootstrap_high_ms": hi,
            "faster_pairs": sum(d < 0 for d in delta), "tie_pairs": delta.count(0),
            "slower_pairs": sum(d > 0 for d in delta), "sign_p": sign_test(delta)}


def summarize(mtu, channel, name, results):
    successful = sorted(r.elapsed_ms for r in results if r.success)
    row = {"mtu": mtu, "channel": channel, "profile": name, "n": len(results),
           "succeeded": len(successful), "success_pct": 100 * len(successful) / len(results),
           "mean_scored_ms": statistics.fmean(r.score_ms for r in results),
           "success_p50_ms": quantile(successful, .50), "success_p95_ms": quantile(successful, .95),
           "mean_tx_bytes": statistics.fmean(r.tx_bytes for r in results),
           "mean_tx_packets": statistics.fmean(r.tx_packets for r in results),
           "mean_retry_rounds": statistics.fmean(r.retransmit_rounds for r in results)}
    for stage in ("hello", "open", "offer", "reply", "finish", "mac"):
        row["failed_" + stage] = sum(r.stage == stage for r in results)
    return row


def rendered(row):
    return {k: (format(v, ".12g") if isinstance(v, float) else v) for k, v in row.items()}


def write_rows(path, rows):
    with path.open("w", newline="", encoding="utf-8") as output:
        writer = csv.DictWriter(output, fieldnames=list(rows[0]), lineterminator="\n")
        writer.writeheader()
        writer.writerows(rendered(r) for r in rows)


def run_links(dest, n, resamples, seed):
    results, comparisons = [], []
    # Paired bootstrap vectors are common across comparisons; each cell is analyzed separately.
    rng = random.Random(stable_seed(seed, "bootstrap"))
    draws = [rng.choices(range(n), k=n) for _ in range(resamples)]
    with (dest / "handshake_trials.csv.gz").open("wb") as raw, \
            gzip.GzipFile(filename="", mode="wb", fileobj=raw, mtime=0) as packed, \
            io.TextIOWrapper(packed, newline="", encoding="utf-8") as stream:
        writer = csv.DictWriter(stream, fieldnames=["mtu", "channel", "trial", "profile"] +
                                list(asdict(Result())), lineterminator="\n")
        writer.writeheader()
        for mtu in MTUS:
            for channel in CONDITIONS:
                by_profile = {p.name: [] for p in PROFILES}
                for trial in range(n):
                    tapes = [Tape(channel, stable_seed(seed, mtu, channel, trial, d)) for d in range(2)]
                    for profile in PROFILES:
                        out = Exchange(mtu, tapes).run(profile)
                        by_profile[profile.name].append(out)
                        writer.writerow(rendered({"mtu": mtu, "channel": channel, "trial": trial,
                                                  "profile": profile.name, **asdict(out)}))
                for profile in PROFILES:
                    rows = by_profile[profile.name]
                    results.append(summarize(mtu, channel, profile.name, rows))
                    if profile != PROFILES[0]:
                        comparisons.append(paired_summary(mtu, channel, by_profile[PROFILES[0].name],
                                                          rows, profile.name, draws))
    holm(comparisons)
    write_rows(dest / "handshake_summary.csv", results)
    write_rows(dest / "paired_comparisons.csv", comparisons)
    return results, comparisons


def load_case(profile, scenario):
    """A count-only fixture. Events have a type and validity, with no payload or address."""
    guarded = profile.guard
    mac = profile.arq == "mac"
    stats = dict(packets=10000, ingress_bytes=0, response_bytes=0, cookie_hmacs=0,
                 admission_psk_checks=0, first_fragment_mac_checks=0, naive_mac_checks=0,
                 preauth_slot_starts=0, peak_preauth_slots=0, accepted_slot_starts=0,
                 peak_held_slots=0, busy_rejections=0, kem_calls=0)
    tiers = {0: 0, 4: 0, 8: 0, 12: 0}
    expires_at = 0
    bucket_hellos = 0
    for event in range(stats["packets"]):
        if event % 1000 == 0:
            bucket_hellos = 0
        if scenario == "forged-open":
            stats["ingress_bytes"] += 61
            stats["cookie_hmacs"] += 1
            continue
        valid = scenario == "credentialed-partial"
        if guarded:
            if not valid or event % 2 == 0:
                stats["ingress_bytes"] += 64
                stats["response_bytes"] += 41
                stats["cookie_hmacs"] += 1
                bits = 0 if bucket_hellos < 32 else 4 if bucket_hellos < 128 else 8 if bucket_hellos < 512 else 12
                tiers[bits] += 1
                bucket_hellos += 1
                continue
            stats["ingress_bytes"] += 61
            stats["cookie_hmacs"] += 1
            stats["admission_psk_checks"] += 1
        elif mac:
            stats["ingress_bytes"] += 36
            stats["naive_mac_checks"] += 1
            stats["response_bytes"] += 36 if valid else 0
            continue
        else:
            # This comparison reserves a slot before validating the initial
            # fragment MAC. An invalid tag releases that slot immediately.
            stats["ingress_bytes"] += 64
        if event < expires_at:
            stats["busy_rejections"] += 1
            continue
        if not guarded:
            stats["preauth_slot_starts"] += 1
            stats["peak_preauth_slots"] = 1
            stats["first_fragment_mac_checks"] += 1
            if not valid:
                continue
        stats["accepted_slot_starts"] += 1
        stats["peak_held_slots"] = 1
        expires_at = event + 1000
        if guarded:
            stats["response_bytes"] += 36
        elif profile.arq == "selective":
            stats["response_bytes"] += 40
    stats["response_to_ingress"] = stats["response_bytes"] / stats["ingress_bytes"]
    return {"scenario": scenario, "profile": profile.name, **stats,
            **{f"challenges_{bits}bit": count for bits, count in tiers.items()},
            "expected_hashes_to_solve_all_challenges": sum(count * 2**bits for bits, count in tiers.items() if bits)}


def telemetry():
    # One record after each advance is immediately followed by its peer receipt.
    rows = []
    for mtu in MTUS:
        for rotate in (True, False):
            records, payload, interval = 256, 24, 64
            changes = (records - 1) // interval if rotate else 0
            assert payload + 29 <= mtu
            rows.append(dict(mtu=mtu, profile="PQ-Slipstream" if rotate else "Slipstream-NoRatchet",
                             data_records=records, payload_bytes_each=payload, epoch_changes=changes,
                             epoch_receipts=changes, epoch_receipt_bytes=21 * changes,
                             traffic_wire_bytes=records * (29 + payload) + 21 * changes,
                             epochs_used=changes + 1,
                             max_records_per_epoch=interval if rotate else records))
    return rows


COLORS = {"PQ-Slipstream": "#005c70", "WholeFlight-PQ": "#9d303e", "RetainFrag-PQ": "#bf6a12",
          "Classical-X25519": "#6a4f91", "PQ-NoCookie-Stateful": "#397836",
          "Slipstream-NoFEC": "#3575a6", "Slipstream-NoRatchet": "#4d5864",
          "Naive-MAC-Only": "#96596e"}
DASH = {"Slipstream-NoFEC": "6 4", "WholeFlight-PQ": "9 3", "PQ-NoCookie-Stateful": "2 3",
        "Naive-MAC-Only": "3 3", "Classical-X25519": "8 3 2 3"}


def svg_text(x, y, s, size=13, anchor="start", color="#243849", weight=400):
    return (f'<text x="{x:g}" y="{y:g}" font-family="Arial,sans-serif" font-size="{size}" '
            f'text-anchor="{anchor}" fill="{color}" font-weight="{weight}">{escape(str(s))}</text>')


def svg_file(path, width, height, title, parts):
    path.write_text(f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {width} {height}" '
                    f'role="img"><title>{escape(title)}</title>\n' +
                    f'<rect width="{width}" height="{height}" fill="white"/>\n' +
                    "\n".join(parts) + "\n</svg>\n", encoding="utf-8")


def latency_figure(path, rows):
    chart = [svg_text(24, 36, "Handshake completion under packet loss", 27, weight=700),
             svg_text(24, 62, "Mean seconds to completion, with 20 s charged for each failed handshake.", 15),
             svg_text(24, 85, "IID loss increases left to right. The separate point shows burst loss (GE).", 13)]
    names = [p.name for p in PROFILES if p.ratchet or p.arq == "mac"]
    # NoRatchet shares the entire handshake with the proposed design.
    top, height = 135, 218
    def y(v):
        return top + height * (1 - v / 20)
    for col, mtu in enumerate(MTUS):
        left, width = 55 + col * 310, 258
        chart.append(svg_text(left, 115, f"MTU {mtu} B", 17, weight=700))
        def x(i):
            return left + width * (i / 8 if i < 7 else 1)
        for tick in range(0, 21, 5):
            chart.append(f'<path d="M {left} {y(tick)} h {width}" stroke="#dce4e7"/>')
            if col == 0:
                chart.append(svg_text(left - 8, y(tick) + 4, tick, 12, "end"))
        chart.append(f'<path d="M {x(6.5)} {top} v {height}" stroke="#a8b5ba" stroke-dasharray="3 4"/>')
        for i in (0, 2, 4, 6, 7):
            chart.append(svg_text(x(i), top + height + 20, "GE" if i == 7 else f"{i*5}%", 12, "middle"))
        for name in reversed(names):
            pts = [next(row["mean_scored_ms"]/1000 for row in rows if row["profile"] == name
                        and row["channel"] == c and row["mtu"] == mtu) for c in CONDITIONS]
            points = " ".join(f"{x(i):.2f},{y(v):.2f}" for i, v in enumerate(pts[:-1]))
            dash = f' stroke-dasharray="{DASH[name]}"' if name in DASH else ''
            chart.append(f'<polyline points="{points}" fill="none" stroke="{COLORS[name]}" '
                         f'stroke-width="{3 if name == names[0] else 2}"{dash}/>')
            chart.append(f'<circle cx="{x(7):g}" cy="{y(pts[-1]):.2f}" r="3.2" fill="{COLORS[name]}"/>')
    for i, name in enumerate(names):
        left = 36 + (i % 4) * 229
        pos_y = 413 + i // 4 * 30
        chart.append(f'<path d="M {left} {pos_y-4} h 26" stroke="{COLORS[name]}" '
                     f'stroke-width="3" stroke-dasharray="{DASH.get(name, "none")}"/>')
        chart.append(svg_text(left+33, pos_y, name, 13))
    chart.append(svg_text(36, 477, "Slipstream-NoRatchet overlaps PQ-Slipstream in every handshake trial.", 13))
    svg_file(path, 970, 500, "Loss, handshake latency and a 20-second failure horizon", chart)


def load_figure(path, rows):
    # Three distinct admission policies; named profiles and exact counts are in the table.
    names = ["PQ-Slipstream", "PQ-NoCookie-Stateful", "Naive-MAC-Only"]
    metrics = [("preauth_slot_starts", "Pre-auth slot claims", 10000, "10,000"),
               ("response_bytes", "Response bytes", 410000, "410,000"),
               ("busy_rejections", "Valid partial requests refused", 10000, "10,000")]
    parts = [svg_text(25, 38, "Admission cost of 10,000 inputs", 26, weight=700),
             svg_text(25, 66, "First two panels use spoofed starts. Last panel uses credentialed partial sessions.", 14)]
    for i, (metric, title, scale, label) in enumerate(metrics):
        x, w = 33 + i * 310, 222
        parts.append(svg_text(x, 105, title, 16, weight=700))
        parts.append(svg_text(x, 127, f"Scale 0 to {label}", 12))
        case = "credentialed-partial" if metric == "busy_rejections" else "spoofed-init"
        for j, name in enumerate(names):
            y = 160 + j * 48
            value = next(r[metric] for r in rows if r["profile"] == name and r["scenario"] == case)
            vwidth = w * value / scale
            parts.append(f'<path d="M {x} {y} h {w}" stroke="#e0e8ea" stroke-width="11"/>')
            parts.append(f'<path d="M {x} {y} h {vwidth:g}" stroke="{COLORS[name]}" stroke-width="11"/>')
            parts.append(svg_text(x + w + 8, y + 4, f"{value:,}", 12))
            parts.append(svg_text(x, y + 20, name, 12))
    parts.append(svg_text(33, 314, "One slot with 1 s expiry. The PSK-only comparator authenticates a single request and holds no partial session.", 13))
    svg_file(path, 958, 338, "Simulated admission responses and resource counts", parts)


def self_check():
    class FixedTape:
        def __init__(self, bits):
            self.bits = bits

        def delivered(self, index):
            return self.bits[index] if index < len(self.bits) else True

    for mtu in MTUS:
        res = Exchange(mtu, [FixedTape([]), FixedTape([])]).run(PROFILES[0])
        fragments = sum(math.ceil(n / (mtu - 37)) for n in (832, 816))
        expected = 274 + 2 * 40 + 832 + 816 + 37 * fragments + mtu * 2
        assert res.success and res.tx_bytes == expected and res.tx_packets == fragments + 10
    # Three 64-byte data frames, one missing data fragment, surviving XOR.
    out = Exchange(64, [FixedTape([True, False, True, True]), FixedTape([])])
    assert out.flight(0, 81, PROFILES[0]) and out.out.retransmit_rounds == 0
    # A lost ACK on a fully delivered flight triggers a duplicate burst.
    out = Exchange(64, [FixedTape([]), FixedTape([False, True])])
    assert out.flight(0, 81, PROFILES[0]) and out.out.retransmit_rounds == 1
    assert out.out.tx_bytes == 7 * 64 + 2 * 40
    # Two disjoint partial bursts complete retained state, but cannot complete a whole flight.
    forward = [True, False, False, True] * 3
    out = Exchange(64, [FixedTape(forward), FixedTape([])])
    assert out.flight(0, 54, PROFILES[2]) and out.out.retransmit_rounds == 1
    out = Exchange(64, [FixedTape(forward), FixedTape([])])
    assert not out.flight(0, 54, PROFILES[1])
    assert sign_test([-1, 1, 0]) == 1 and sign_test([1] * 5) == .0625
    rows = [{"sign_p": p} for p in (.01, .04, .03)]
    holm(rows)
    assert [r["holm_p"] for r in rows] == [.03, .06, .06]
    spoof = load_case(PROFILES[0], "spoofed-init")
    assert spoof["response_bytes"] == 410_000 and spoof["preauth_slot_starts"] == 0
    assert [spoof[f"challenges_{b}bit"] for b in (0, 4, 8, 12)] == [320, 960, 3840, 4880]


def write_notes(path, rows, comparisons, n, resamples, seed):
    def grab(mtu, channel, name):
        return next(r for r in rows if (r["mtu"], r["channel"], r["profile"]) == (mtu, channel, name))
    point = grab(64, "IID-30", PROFILES[0].name)
    baseline = grab(64, "IID-30", "WholeFlight-PQ")
    ablation = next(r for r in comparisons if r["mtu"] == 64 and r["channel"] == "IID-30"
                    and r["comparator"] == "Slipstream-NoFEC")
    below = [f'{r["mtu"]} B / {r["channel"]} ({r["success_pct"]:.1f}%)'
             for r in rows if r["profile"] == PROFILES[0].name and r["success_pct"] < 95]
    table = ["| Design | 64 B | 128 B | 256 B |", "|---|---:|---:|---:|"]
    for profile in PROFILES:
        cells = []
        for mtu in MTUS:
            r = grab(mtu, "GE", profile.name)
            cells.append(f'{r["success_pct"]:.1f}% / {r["mean_scored_ms"]/1000:.2f} s')
        table.append("| " + " | ".join([profile.name] + cells) + " |")
    notes = f"""# Offline benchmark

At a 64-byte MTU and 30% independent loss, PQ-Slipstream completed {point['succeeded']}/{n} handshakes. WholeFlight-PQ completed {baseline['succeeded']}/{n}. Compared with Slipstream-NoFEC, PQ-Slipstream's mean failure-scored completion time changed by {ablation['mean_delta_ms']/1000:+.3f} s. The paired 95% bootstrap interval was [{ablation['bootstrap_low_ms']/1000:+.3f}, {ablation['bootstrap_high_ms']/1000:+.3f}] s and the Holm-adjusted sign-test p-value was {ablation['holm_p']:.3g}.

## Experiments and outputs

Run `python3 scripts/run_experiments.py` from the repository root with Python 3.10 or newer. The default seed is {seed}. The script records all {n*len(MTUS)*len(CONDITIONS)*len(PROFILES):,} trial outcomes and runs deterministic checks for MTU accounting, XOR recovery, lost acknowledgements, partial-flight retention, challenge tiers and statistical calculations. Optional arguments include `--trials`, `--bootstrap`, `--seed`, `--out` and `--assets`.

| File | Contents |
|---|---|
| [handshake_trials.csv.gz](handshake_trials.csv.gz) | Each paired trial, success flag, terminal stage, simulated elapsed and failure-scored time, transmitted bytes, packets and repeated rounds |
| [handshake_summary.csv](handshake_summary.csv) | Each design and condition, completion counts, stage failures, mean scored time, successful-only latency quantiles and unconditional wire totals |
| [paired_comparisons.csv](paired_comparisons.csv) | All 168 paired effects on mean scored time, pointwise intervals, exact sign tests and family-wise adjustments |
| [dos_load.csv](dos_load.csv) | Ingress, responses, state and selected verification operations over 10,000 abstract events per row |
| [telemetry.csv](telemetry.csv) | Epoch changes, receipts and wire bytes for a lossless 256-record transfer |
| [parameters.json](parameters.json) | Machine-readable link and measurement parameters |
| [link_conformance.csv](link_conformance.csv) | Independent compiled-driver results for 231 PQ-Slipstream traces across the three MTUs |
| [Latency figure](../assets/handshake_latency.svg) · [Admission figure](../assets/admission_load.svg) | Vector figures generated from the same results |

## Compiled endpoint conformance

Run `python3 scripts/check_link_driver.py --out results/link_conformance.csv` to drive the Rust endpoints with the same directional loss tapes as the simulator. The check covers the first eight default-seed traces of each link condition plus 13 fixed schedules per MTU. The schedules include lost control feedback, parity recovery, selective retransmission and retry exhaustion in every stage. Both sides authenticate actual packets, and every completed session verifies a sealed application record outside the handshake accounting. The audit compares terminal stage, directional packet counts, total wire bytes and retransmission rounds. This comparison exercises PQ-Slipstream. The seven comparators are simulator policies.

## Loss and timing model

The MTU is the datagram budget after any outer link headers. Each of 64, 128 and 256 bytes is tested at IID erasure probabilities of 0%, 5%, 10%, 15%, 20%, 25% and 30%, plus a two-state Gilbert–Elliott condition. Each direction has an independent packet-clock chain initialized in stationarity. The probabilities of changing state after each transmission are 0.05 from good to bad and 0.20 from bad to good. Erasure probabilities in those states are 0.02 and 0.80, respectively. Stationary mean erasure is 17.6%. Idle intervals freeze the chain. Trials are independent. All designs in a trial see the same directional packet-ordinal tapes. Their different schedules can consume different portions of those tapes.

Each successful request/response round costs a 100 ms propagation RTT plus 8 bits of serialization per byte at 38,400 bit/s. A round without delivered feedback costs 300 ms plus airtime. All datagrams sent, including erased frames and retransmissions, count toward traffic. Each stage has six attempts. A failed handshake contributes 20 s to the primary completion-time score, even when the implementation could abandon it earlier. The script checks that every simulated termination precedes that reporting horizon. A different failure penalty can be applied to the raw data. Successful-only medians and p95s exclude failures and appear blank when no trial completed. There is no Internet transport, crypto execution time, CPU contention, outer framing, energy or device measurement in this link model.

New legitimate handshakes start at the beginning of a 60 s cookie bucket at low load with zero puzzle bits. The successful guard exchanges consume 64+41 and 61+36 bytes. OFFER and REPLY carry 832 and 816 bytes respectively, then FINISH/DONE consumes 36+36 bytes. Each fragment costs 37 framing bytes. One 40-byte aggregate bitmap is returned per nonempty selective burst. The first burst of each FEC-enabled flight includes one full-MTU XOR packet. The receiver retains data and parity, recovering one missing data fragment when possible. A partial ACK requests missing data. A missing ACK repeats the current data set. Every profile caches completed flights to permit idempotent re-acknowledgement.

## Comparator definitions

These are executable policy variants in the same simulator. Names identify these definitions rather than existing standardized deployments.

| Design | Distinguishing behavior |
|---|---|
| PQ-Slipstream | Guard, both hybrid bodies, selective retransmission and one parity frame per body |
| WholeFlight-PQ | Direct hybrid start, full-burst retry, partial data discarded, feedback only on completion, no parity |
| RetainFrag-PQ | Direct hybrid start, full-burst retry, partial data retained, feedback only on completion, no parity |
| Classical-X25519 | Same guarded selective FEC pipeline, 32-byte offer and 48-byte reply containing the public key and server confirmation, classical key agreement |
| PQ-NoCookie-Stateful | Direct first fragment claims a receiver slot before its MAC check. Both hybrid bodies use selective feedback and parity |
| Slipstream-NoFEC | Same guarded hybrid pipeline with parity omitted. Retransmission remains selective |
| Slipstream-NoRatchet | Same handshake byte for byte, with one traffic-key epoch throughout the telemetry workload |
| Naive-MAC-Only | One 36-byte PSK-authenticated request and one 36-byte response. It offers request authentication and omits traffic secrecy and ephemeral key agreement |

The direct hybrid variants model pre-provisioned fragment authentication and equal framing costs. Direct-start policies elide both guard round trips. They differ from guarded policies in several respects. The NoFEC comparison isolates parity and the NoRatchet comparison isolates epoch changes.

## Statistical interpretation

The primary contrast is PQ-Slipstream minus each comparator at the same MTU and channel. Negative milliseconds favor PQ-Slipstream. Each cell uses {n} independent paired trials. For its mean effect, {resamples:,} nonparametric paired bootstrap samples resample trial IDs with replacement. The table reports 2.5th and 97.5th percentiles. Identical differences have zero-width intervals. The intervals are pointwise. Exact two-sided sign tests use the conditional binomial distribution among non-ties. They test directional symmetry of paired outcomes. Their null and the mean-effect interval can give different answers. Holm adjustment spans all 168 tests together at family-wise level 0.05. Wire costs and successful-only quantiles are descriptive. Degenerate zero-loss results describe deterministic scheduling in this model.

## Burst-loss outcomes

Cells show completion percentage and mean failure-scored time.

{chr(10).join(table)}

PQ-Slipstream cells below 95% empirical completion were {', '.join(below) if below else 'absent in this run'}. This threshold describes the finite experiment. Long erasure runs, a lost final acknowledgement and retry exhaustion at any intermediate stage can defeat the handshake. One XOR packet handles only one missing fragment without retransmission. At zero loss it always adds two full-MTU packets. Against lighter security services or direct starts the guard and the larger hybrid keys carry a latency and traffic cost.

## Admission and epoch experiments

The admission fixture represents 10 seconds at 1,000 input events/s with one server slot, a 1 s challenge bucket and 1 s expiry for an occupied incomplete slot. Expiry and arrival rate are caller-selected assumptions. All packets use the reference MTU of 64 B. Types, validity and counters are modeled as local values. Only selected operation counts are recorded, so the table gives neither total instructions nor wall-clock throughput.

- **Spoofed starts.** Each guarded design receives 10,000 syntactically valid 64-byte HELLOs, emits 410,000 response bytes and takes zero pre-authentication slots. Each bucket assigns difficulty 0, 4, 8 and 12 to successive arrivals at cutoffs 32, 128 and 512. The expected solve-work column counts hashes if all issued challenges were solved, with zero cost at difficulty zero. Spoofed sources perform no such solves. Direct hybrid profiles receive 10,000 invalid-MAC native first fragments. Each briefly occupies a slot before MAC rejection and immediate release. The MAC-only design validates each native 36-byte request before issuing a response. These are protocol-native workloads with different ingress and reply semantics.
- **Forged OPEN.** In a separate 10,000-event case, guarded profiles receive current-bucket, syntactically valid OPEN messages with invalid cookies. Each incurs one cookie MAC check with zero response bytes, PQ operations or admissions.
- **Credentialed partial sessions.** Fresh valid clients in guarded profiles each send HELLO and a valid OPEN, then stop. Direct clients send only a valid first fragment and stop. The one-slot endpoint can accept ten partial sessions in ten seconds. Valid credentials can thus occupy a guarded endpoint and it can still spend work verifying valid OPEN messages before returning busy. The direct baseline cheaply rejects new claims when occupied. MAC-only valid requests complete immediately without reserving a half-open handshake. These rows use 5,000 guarded versus 10,000 direct attempts at equal input packet count.
- **Epoch cost.** A lossless sender emits 256 application records of 24 bytes, advancing before records 65, 129 and 193. Each record adds 29 bytes and each advancement elicits one authenticated 21-byte receipt. The ratcheted sender transmits 13,631 bytes against 13,568 without rotation. The exposure span by key falls from 256 to 64 records in this schedule. The calculation excludes CPU cycles and assumes prompt receipts. Lost receipts postpone the next advance. A one-way symmetric chain provides no recovery from a current-key compromise without fresh key material.

The per-input anti-amplification property 41/64 holds for unauthenticated HELLO only. Repeated requests can still consume bandwidth and cookie MAC work. A lost or expired cookie can delay legitimate traffic. The credentialed fixture grants valid solutions and credentials as inputs. It does not estimate real puzzle time, a public-network attack rate, or on-device memory in bytes.
"""
    path.write_text(notes, encoding="utf-8")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--trials", type=int, default=256)
    parser.add_argument("--bootstrap", type=int, default=2000)
    parser.add_argument("--seed", type=int, default=SEED)
    parser.add_argument("--out", type=Path, default=ROOT / "results")
    parser.add_argument("--assets", type=Path, default=ROOT / "assets")
    args = parser.parse_args()
    if args.trials < 2 or args.bootstrap < 2:
        parser.error("trials and bootstrap counts must both be at least two")
    self_check()
    args.out.mkdir(parents=True, exist_ok=True)
    args.assets.mkdir(parents=True, exist_ok=True)
    rows, comparisons = run_links(args.out, args.trials, args.bootstrap, args.seed)
    load = [load_case(p, s) for s in ("spoofed-init", "credentialed-partial", "forged-open")
            for p in PROFILES if s != "forged-open" or p.guard]
    write_rows(args.out / "dos_load.csv", load)
    write_rows(args.out / "telemetry.csv", telemetry())
    parameters = dict(seed=args.seed, trials_per_cell=args.trials, bootstrap_draws=args.bootstrap,
                      mtus=MTUS, channels=CONDITIONS, attempt_cap=ATTEMPTS,
                      serialized_bits_per_second=BITS_PER_SECOND, rtt_ms=RTT_MS,
                      no_feedback_timeout_ms=TIMEOUT_MS, failure_score_ms=HORIZON_MS,
                      ge=dict(good_to_bad=.05, bad_to_good=.20, good_loss=.02, bad_loss=.80),
                      admission=dict(input_events=10000, events_per_second=1000, slot_cap=1,
                                     expiry_seconds=1, bucket_seconds=1),
                      profiles=[asdict(p) for p in PROFILES])
    (args.out / "parameters.json").write_text(json.dumps(parameters, indent=2) + "\n", encoding="utf-8")
    latency_figure(args.assets / "handshake_latency.svg", rows)
    load_figure(args.assets / "admission_load.svg", load)
    write_notes(args.out / "EXPERIMENTS_LEGACY.md", rows, comparisons, args.trials, args.bootstrap, args.seed)
    print(f"{len(rows)} condition/profile rows, {len(comparisons)} paired contrasts, {len(load)} admission workloads")


if __name__ == "__main__":
    main()
