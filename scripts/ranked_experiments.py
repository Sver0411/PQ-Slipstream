#!/usr/bin/env python3
"""Replay the frozen ranked experiment and regenerate its raw data and figures."""
import argparse
import csv
import gzip
import io
import itertools
import json
import math
from pathlib import Path
import random
import statistics as stats
import subprocess

ROOT = Path(__file__).resolve().parents[1]
N, WAKES, B = 128, 48, 999
TRACE_SEED, BOOTSTRAP_SEED = 120320261, 120320262
DEADLINES = (192, 256)
FLOOR = 0.90
MTUS = (64, 128, 256)
POLICIES = ("retained", "xor", "fixed", "rateless")
WAKE_ARMS = ("fresh", "wide", "compact", "coded_resume", "compact8")
CELLS = {
    "clean": ("clean", 0, "normal"),
    "iid05": ("iid05", 0, "normal"),
    "iid20": ("iid20", 0, "normal"),
    "iid40": ("iid40", 0, "normal"),
    "iid50": ("iid50", 0, "normal"),
    "asymmetric_up": ("asym35-10", 0, "normal"),
    "asymmetric_down": ("asym10-35", 0, "normal"),
    "ge10_long": ("ge10_long", 0, "normal"),
    "ge45_long": ("ge45_long", 0, "normal"),
    "iid10": ("iid10", 0, "normal"),
    "iid30": ("iid30", 0, "normal"),
    "ge30_short": ("ge30_short", 0, "normal"),
    "ge30_long": ("ge30_long", 0, "normal"),
    "iid30_bitmap": ("iid30", 72, "normal"),
    "ge30_long_bitmap": ("ge30_long", 72, "normal"),
    "iid30_all_feedback": ("iid30", 72, "all_feedback"),
    "reverse": ("reverse", 0, "normal"),
    "no_done": ("clean", 0, "no_done"),
}
FRONTIERS = (("iid30", "iid30_bitmap"), ("ge30_long", "ge30_long_bitmap"))
CLEAN_METRICS = ("complete", "slots", "tx", "bytes", "repairs")
REPORT_METRICS = ("timely", "late", "skipped", "bytes", "tx", "bootstraps", "commits", "provisioning")


def tapes(channel, replicate, slots):
    if channel in ("clean", "reverse"):
        return "1" * slots, ("0" if channel == "reverse" else "1") * slots
    result = []
    for direction in range(2):
        rng = random.Random(TRACE_SEED + replicate * 2 + direction)
        if channel.startswith(("iid", "asym")):
            p = int(channel[3:] if channel.startswith("iid") else channel[4:].split("-")[direction]) / 100
            result.append("".join("1" if rng.random() >= p else "0" for _ in range(slots)))
        else:
            leave_bad = 0.5 if channel.endswith("short") else 0.125
            loss = int(channel[2:4])
            enter_bad = leave_bad * (loss / 10) / ((100 - loss) / 10)
            bad = rng.random() < loss / 100
            trace = []
            for _ in range(slots):
                trace.append("0" if bad else "1")
                u = rng.random()
                bad = (u >= leave_bad) if bad else (u < enter_bad)
            result.append("".join(trace))
    return result


def handshake_cases():
    for mtu, cell, replicate in itertools.product(MTUS, CELLS, range(N)):
        channel, blackout, mode = CELLS[cell]
        trace = tapes(channel, replicate, 256)
        for arm in POLICIES:
            yield (mtu, cell, replicate, arm), (mode, mtu, replicate + 1, arm, blackout, *trace)


def replay():
    subprocess.run(["cargo", "build", "--offline", "--locked", "--quiet", "--release",
                    "-p", "pq-slipstream", "--example", "ranked"], cwd=ROOT, check=True)
    import os
    target = Path(os.environ.get("CARGO_TARGET_DIR", ROOT / "target"))
    args = [target.resolve() / "release/examples/ranked"]
    inputs, labels = [], []
    for label, fields in handshake_cases():
        inputs.append(" ".join(map(str, fields)) + "\n")
        labels.append(label)
    for mtu, cell, replicate in itertools.product(MTUS, ("iid10", "ge30_long"), range(WAKES)):
        trace = " ".join(tapes(cell, replicate + 1000, 32 * 256))
        for arm in WAKE_ARMS:
            inputs.append(f"wake {mtu} {replicate + 1001} {arm} 0 {trace}\n")
            labels.append((mtu, cell, replicate, arm))
    out = subprocess.check_output(args, input="".join(inputs), text=True, cwd=ROOT)
    observed = [row.split(",") for row in out.splitlines()]
    assert len(labels) == len(observed)
    raw, wake = [], []
    for (mtu, cell, replicate, arm), row in zip(labels, observed):
        if len(row) == 6:
            terminal, *numbers = row
            slots, tx, rx, size, repairs = map(int, numbers)
            assert tx + rx <= slots <= 256 and size <= (tx + rx) * mtu
            raw.append((mtu, cell, replicate, arm, terminal, slots, tx, rx, size, repairs))
        else:
            assert len(row) == 8 and arm in WAKE_ARMS
            wake.append((mtu, cell, replicate, arm, *map(int, row)))
    # Targeted fixed tapes are separate from paired inference.
    boundary_labels, boundary_inputs = [], []
    for mtu, arm, direction, (start, duration) in itertools.product(
            MTUS, POLICIES, range(2), ((0, 8), (22, 24), (57, 56), (85, 80))):
        test = ["1" * 256, "1" * 256]
        test[direction] = "1" * start + "0" * duration + "1" * (256 - start - duration)
        boundary_inputs.append(f"normal {mtu} 773 {arm} 0 {' '.join(test)}\n")
        boundary_labels.append((mtu, arm, direction, start, duration))
    replayed = subprocess.check_output(args, input="".join(boundary_inputs), text=True, cwd=ROOT)
    boundary = [(*label, *row.split(",")) for label, row in zip(boundary_labels, replayed.splitlines(), strict=True)]
    return raw, wake, boundary


def csvfile(path, header, rows):
    stream = io.StringIO()
    writer = csv.writer(stream, lineterminator="\n")
    writer.writerow(header)
    writer.writerows(rows)
    data = stream.getvalue().encode()
    path.write_bytes(gzip.compress(data, mtime=0) if path.suffix == ".gz" else data)


def paired(vectors, indices):
    vals = sorted(sum(vectors[i] for i in row) / len(row) for row in indices)
    return vals[int(0.025 * len(indices))], vals[int(0.975 * len(indices))]


def sign_p(delta, one_sided=False):
    wins = sum(x > 0 for x in delta)
    losses = sum(x < 0 for x in delta)
    n = wins + losses
    if not n:
        return 1.0
    if one_sided:
        return sum(math.comb(n, j) for j in range(wins, n + 1)) / 2**n
    return min(1.0, 2 * sum(math.comb(n, j) for j in range(min(wins, losses) + 1)) / 2**n)


def holm(rows):
    adjusted = [1.0] * len(rows)
    running = 0.0
    for j, i in enumerate(sorted(range(len(rows)), key=lambda idx: rows[idx][-1])):
        running = max(running, (len(rows) - j) * rows[i][-1])
        adjusted[i] = min(1.0, running)
    return [(*row, adjusted[i]) for i, row in enumerate(rows)]


def group(raw, wake):
    cells, wakes = {}, {}
    for mtu, cell, _, arm, terminal, slots, tx, rx, size, repairs in raw:
        cells.setdefault((mtu, cell, arm), []).append((terminal == "complete", slots, tx + rx, size, repairs, terminal))
    for mtu, cell, _, arm, *row in wake:
        wakes.setdefault((mtu, cell, arm), []).append(row)
    return cells, wakes


def mix(points):
    """Enumerate vertices of the three-arm simplex cut by two success floors."""
    options = []
    for i, j in itertools.combinations(range(3), 2):
        for axis in (0, 1):
            a, b = points[i][axis], points[j][axis]
            if a != b:
                w = (FLOOR - b) / (a - b)
                vector = [0.0] * 3
                vector[i], vector[j] = w, 1 - w
                options.append(vector)
    for i in range(3):
        options.append([float(j == i) for j in range(3)])
    a, b, c = points
    d, e, f, g = a[0] - c[0], b[0] - c[0], a[1] - c[1], b[1] - c[1]
    det = d * g - e * f
    if abs(det) > 1e-12:
        x, y = FLOOR - c[0], FLOOR - c[1]
        u, v = (x * g - e * y) / det, (d * y - x * f) / det
        options.append([u, v, 1 - u - v])
    best = None
    for w in options:
        if min(w) < -1e-10 or any(sum(w[i] * points[i][j] for i in range(3)) < FLOOR - 1e-10 for j in (0, 1)):
            continue
        candidate = (sum(w[i] * points[i][2] for i in range(3)), w)
        if best is None or candidate < best:
            best = candidate
    return best


def infer(cells, wakes, out):
    rng = random.Random(BOOTSTRAP_SEED)
    samples = {n: [[rng.randrange(n) for _ in range(n)] for _ in range(B)] for n in (N, WAKES)}
    summaries, tests, frontier, support_tests = [], [], [], []
    # Simultaneous Gaussian paired-mean intervals across 12 records × 3 controls.
    # The bootstrap below separately describes comparator re-selection variability.
    family_size = len(MTUS) * len(FRONTIERS) * len(DEADLINES) * (len(POLICIES) - 1)
    critical = stats.NormalDist().inv_cdf(1 - 0.05 / (2 * family_size))
    for key, rows in cells.items():
        timely = sum(r[0] and r[1] <= DEADLINES[0] for r in rows)
        complete = sum(r[0] for r in rows)
        summaries.append((*key, len(rows), timely, complete - timely, len(rows) - complete,
                          *(round(stats.mean(r[j] for r in rows), 4) for j in range(1, 5)),
                          round(sum(r[3] for r in rows) / timely, 4) if timely else "",
                          json.dumps({name: sum(r[5] == name for r in rows) for name in sorted({r[5] for r in rows})})))
        if key[2] == "rateless":
            mtu, cell, _ = key
            for control in POLICIES[:-1]:
                base = cells[mtu, cell, control]
                for name, delta in (
                    ("completion192", [int(a[0] and a[1] <= 192) - int(b[0] and b[1] <= 192) for a, b in zip(rows, base)]),
                    ("completion256", [int(a[0]) - int(b[0]) for a, b in zip(rows, base)]),
                    ("packets", [b[2] - a[2] for a, b in zip(rows, base)]),
                    ("bytes", [b[3] - a[3] for a, b in zip(rows, base)]),
                ):
                    tests.append((mtu, cell, control, name, stats.mean(delta), *paired(delta, samples[N]), sign_p(delta)))
    csvfile(out / "ranked_summary.csv",
            ("mtu", "cell", "arm", "attempts", "timely192", "late192", "miss256", "slots_per_attempt",
             "packets_per_attempt", "bytes_per_attempt", "repairs_per_attempt", "bytes_per_timely192", "terminal"), summaries)
    csvfile(out / "ranked_inference.csv",
            ("mtu", "cell", "control", "metric", "effect", "ci_low", "ci_high", "p_sign", "p_holm"), holm(tests))

    for mtu, (normal, blackout), deadline in itertools.product(MTUS, FRONTIERS, DEADLINES):
        # The trial index is kept jointly across regimes and policies, including
        # in the comparator re-selection and constrained mixture each draw.
        grouped = [(cells[mtu, normal, arm], cells[mtu, blackout, arm]) for arm in POLICIES]
        vectors = [
            (tuple(int(r[0] and r[1] <= deadline) for r in clean),
             tuple(int(r[0] and r[1] <= deadline) for r in lost),
             tuple((a[3] + b[3]) / 2 for a, b in zip(clean, lost)))
            for clean, lost in grouped
        ]
        def points(indices):
            return [tuple(sum(column[i] for i in indices) / N for column in arm) for arm in vectors]
        def support(pts):
            scores = [(x + y) / 2 for x, y, _ in pts]
            return scores[-1] - max(scores[:-1])
        pt = points(range(N))
        value = support(pt)
        feasible = mix(pt[:-1])
        cost_available = feasible is not None and min(pt[-1][:2]) >= FLOOR
        marg, costs = [], []
        for row in samples[N]:
            draw = points(row)
            marg.append(support(draw))
            control = mix(draw[:-1])
            if control is not None and min(draw[-1][:2]) >= FLOOR:
                costs.append(control[0] - draw[-1][2])
        marg.sort()
        costs.sort()
        idx = lambda n, p: int(p * n)
        paired_effects, directional = {}, []
        for j, name in enumerate(POLICIES[:-1]):
            delta = [sum(vectors[-1][k][i] - vectors[j][k][i] for k in (0, 1)) / 2 for i in range(N)]
            mean = stats.mean(delta)
            radius = critical * stats.stdev(delta) / math.sqrt(N)
            paired_effects[name] = [mean, mean - radius, mean + radius]
            directional.append(sign_p(delta, one_sided=True))
        simultaneous = [min(row[k] for row in paired_effects.values()) for k in (1, 2)]
        support_tests.append((mtu, normal, deadline, value, *simultaneous,
                              marg[idx(B, .025)], marg[idx(B, .975)], max(directional)))
        frontier.append({
            "mtu": mtu, "regimes": [normal, blackout], "deadline": deadline,
            "points": dict(zip(POLICIES, pt)), "support_margin": value,
            "mean_simultaneous_ci": simultaneous,
            "paired_mean_by_comparator": paired_effects,
            "bootstrap_draws": B,
            "support_ci": [marg[idx(B, .025)], marg[idx(B, .975)]],
            "success_floor_each_regime": FLOOR,
            "best_feasible_cost_and_weights": feasible, "cost_gain": feasible[0] - pt[-1][2] if cost_available else None,
            "joint_feasible_bootstrap_draws": len(costs),
            "conditional_cost_ci": [costs[idx(len(costs), .025)], costs[idx(len(costs), .975)]] if costs else None,
        })
    (out / "ranked_frontier.json").write_text(json.dumps(frontier, indent=2) + "\n")
    csvfile(out / "ranked_frontier_inference.csv",
            ("mtu", "channel", "deadline", "support_gain", "simultaneous_mean_low", "simultaneous_mean_high",
             "reselection_ci_low", "reselection_ci_high", "p_directional", "p_directional_holm"),
            holm(support_tests))

    wake_summary, wake_tests = [], []
    for (mtu, cell, arm), rows in wakes.items():
        timely = sum(row[0] for row in rows)
        wake_summary.append((mtu, cell, arm, len(rows) * 32, *(round(stats.mean(x) / 32, 6) for x in zip(*rows)),
                             round(sum(row[3] for row in rows) / timely, 6) if timely else "",
                             round(stats.mean((row[6] + row[7]) * (258 + 115) for row in rows) / 32, 6)))
        if arm == "compact":
            for control in ("fresh", "wide", "coded_resume", "compact8"):
                for j, name in ((0, "timely_per_wake"), (3, "bytes_per_wake"), (6, "commits_per_wake")):
                    base = wakes[mtu, cell, control]
                    delta = [((a[j] - b[j]) if j == 0 else (b[j] - a[j])) / 32 for a, b in zip(rows, base)]
                    wake_tests.append((mtu, cell, control, name, stats.mean(delta), *paired(delta, samples[WAKES]), sign_p(delta)))
    csvfile(out / "wake_summary.csv",
            ("mtu", "channel", "arm", "scheduled", *(m + "_per_wake" for m in REPORT_METRICS),
             "bytes_per_timely", "logical_journal_bytes_per_wake"), wake_summary)
    csvfile(out / "wake_inference.csv",
            ("mtu", "channel", "control", "metric", "effect", "ci_low", "ci_high", "p_sign", "p_holm"),
            holm(wake_tests))
    return frontier


def figure(path, title, subtitle, rows, axis, stack=False, ceiling=None):
    height = 112 + len(rows) * 31
    maximum = ceiling or max(value for _, value, _ in rows)
    elements = [f'<svg xmlns="http://www.w3.org/2000/svg" width="840" height="{height}" viewBox="0 0 840 {height}">',
                f'<title>{title}</title><desc>{subtitle}</desc>',
                f'<rect width="840" height="{height}" fill="#f4f6f3"/>',
                f'<text x="32" y="40" font-family="sans-serif" font-size="23" font-weight="bold" fill="#122724">{title}</text>',
                f'<text x="32" y="64" font-family="sans-serif" font-size="14" fill="#395752">{subtitle}</text>']
    for i, (label, value, color) in enumerate(rows):
        y = 95 + i * 31
        width = 400 * value / maximum
        elements += [f'<text x="32" y="{y+15}" font-family="sans-serif" font-size="14" fill="#122724">{label}</text>',
                     f'<rect x="250" y="{y}" width="{width:.3f}" height="20" fill="{color}"/>',
                     f'<text x="{260+width:.3f}" y="{y+15}" font-family="sans-serif" font-size="13" fill="#122724">{value:.{0 if stack else 1}f} {axis}</text>']
    path.write_text("\n".join(elements + ["</svg>"]) + "\n")


def plot(assets, cells, wakes, frontier, stack_report):
    colors = ("#486d62", "#6789a0", "#98734c", "#167465")
    rows = []
    labels = {
        "iid30": "IID 30%",
        "iid30_bitmap": "IID 30% + blackout",
        "ge30_long": "Long burst",
        "ge30_long_bitmap": "Long burst + blackout",
    }
    for cell in labels:
        for i, arm in enumerate(POLICIES):
            trial = cells[64, cell, arm]
            label = f"{labels[cell]} · {arm}"
            rows.append((label, stats.mean(r[2] for r in trial), colors[i]))
    figure(assets / "ranked_packets.svg", "Authenticated recovery under loss",
           "64 B MTU · 128 paired traces per regime · 256-slot budget", rows, "packets")

    colors = ("#486d62", "#6789a0", "#98734c", "#167465", "#746c96")
    rows = [(arm.replace("_", " "), stats.mean(r[3] for r in wakes[128, "iid10", arm]) / 32, colors[i])
            for i, arm in enumerate(WAKE_ARMS)]
    figure(assets / "wake_bytes.svg", "Wire cost per scheduled wake",
           "128 B MTU · IID 10% · 48 paired trajectories of 32 scheduled wakes", rows, "B/wake")

    if stack_report:
        import re
        rows = []
        variant = ""
        for line in stack_report.splitlines():
            if line.endswith(" matrix"):
                variant = line.split()[0]
            if match := re.fullmatch(r"MTU (\d+) coded C handshake stack watermark=(\d+) bytes", line):
                rows.append((f"{variant} · {match[1]} B MTU", int(match[2]), "#167465" if variant == "streaming" else "#98734c"))
        assert len(rows) == 6
        figure(assets / "matrix_stack.svg", "Complete C11 handshake stack",
               "Host C11 high-water · static caller buffers · both roles and Guard", rows, "B", stack=True)

    early, late = [f for f in frontier if f["mtu"] == 64 and f["regimes"][0] == "iid30"]
    palette = ("#496d60", "#4d7390", "#936637", "#126a58")
    lines = ['<svg xmlns="http://www.w3.org/2000/svg" width="840" height="442" viewBox="0 0 840 442" role="img" aria-labelledby="title desc">',
             '<title id="title">Completion under feedback blackout</title>',
             '<desc id="desc">Paired completion at the 192-slot deadline with a 90 percent floor in each regime, paired mean intervals, and the 256-slot cost comparison.</desc>',
             '<rect width="840" height="442" rx="12" fill="#f4f6f3"/>',
             '<g font-family="sans-serif" fill="#122724">',
             '<text x="32" y="42" font-size="24" font-weight="bold">Completion under feedback blackout</text>',
             '<text x="32" y="69" font-size="14">64 B datagrams · 30% independent loss · 128 paired attempts per regime</text>',
             '<text x="32" y="107" font-size="15" font-weight="bold">By slot 192</text>',
             '<text x="193" y="107" font-size="14">Normal feedback</text>',
             '<text x="399" y="107" font-size="14">72-slot bitmap blackout</text>']
    for x in (193, 399):
        lines.append(f'<path d="M{x+126} 118V244" stroke="#6b8079" stroke-dasharray="3 3"/>')
    for i, arm in enumerate(POLICIES):
        normal, blackout, _ = early["points"][arm]
        y = 133 + i * 29
        lines.append(f'<text x="32" y="{y+10}" font-size="14">{arm.title()}</text>')
        for x, value in zip((193, 399), (normal, blackout)):
            lines += [f'<rect x="{x}" y="{y}" width="{140*value:.2f}" height="13" rx="3" fill="{palette[i]}"/>',
                      f'<text x="{x+146}" y="{y+11}" font-size="13">{round(value*N)}/{N}</text>']
    feasible = min(early["points"]["rateless"][:2]) >= FLOOR
    assert feasible and early["best_feasible_cost_and_weights"] is None
    lines += ['<text x="615" y="131" font-size="14" font-weight="bold">90% floor in both regimes</text>',
              '<text x="615" y="155" font-size="13">Rateless clears the floor.</text>',
              '<text x="615" y="176" font-size="13">Comparator mixtures fail</text>',
              '<text x="615" y="195" font-size="13">the blackout floor.</text>']
    low, high = early["mean_simultaneous_ci"]
    margin = early["support_margin"]
    start, stop = min(-.04, low*1.1), max(.16, high*1.1)
    position = lambda v: 362 + 425 * (v-start)/(stop-start)
    lines += ['<path d="M32 257H808" stroke="#ccd7cf"/>',
              '<text x="32" y="288" font-size="15" font-weight="bold">Mean completion gain by slot 192</text>',
              '<text x="32" y="311" font-size="13">Equal-weight regimes, simultaneous 95% interval</text>',
              f'<path d="M{position(0):.1f} 277v36" stroke="#6b8079" stroke-dasharray="3 3"/>',
              f'<path d="M{position(low):.1f} 295H{position(high):.1f}" stroke="#126a58" stroke-width="3"/>',
              f'<circle cx="{position(margin):.1f}" cy="295" r="5" fill="#126a58"/>',
              f'<text x="362" y="333" font-size="14">{margin*100:+.2f} pp [{low*100:+.2f}, {high*100:+.2f}]</text>']
    a, b = late["conditional_cost_ci"]
    w = late["best_feasible_cost_and_weights"][1]
    cheapest = POLICIES[max(range(3), key=lambda j: w[j])]
    lines += ['<path d="M32 352H808" stroke="#ccd7cf"/>',
              '<text x="32" y="384" font-size="15" font-weight="bold">All-attempt cost by slot 256</text>',
              f'<text x="32" y="410" font-size="13">Rateless vs. cheapest feasible comparator ({cheapest})</text>',
              f'<text x="362" y="384" font-size="14">{late["cost_gain"]:,.0f} B saved [{a:,.0f}, {b:,.0f}]</text>',
              f'<text x="362" y="410" font-size="13">Conditional 95% interval · {late["joint_feasible_bootstrap_draws"]}/{B} jointly feasible draws</text>',
              '</g></svg>']
    (assets / "ranked_frontier.svg").write_text("\n".join(lines) + "\n")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--out", type=Path, default=ROOT / "results")
    parser.add_argument("--assets", type=Path, default=ROOT / "assets")
    parser.add_argument("--stack", type=Path, default=ROOT / "results/matrix_stack.txt")
    args = parser.parse_args()
    args.out.mkdir(parents=True, exist_ok=True)
    args.assets.mkdir(parents=True, exist_ok=True)
    raw, wake, boundary = replay()
    csvfile(args.out / "ranked_boundaries.csv",
            ("mtu", "arm", "direction", "start", "duration", "terminal", "slots",
             "up_packets", "down_packets", "bytes", "repairs"), boundary)
    (args.out / "ranked_design.json").write_text(json.dumps({
        "trace_seed": TRACE_SEED, "bootstrap_seed": BOOTSTRAP_SEED,
        "replicates": N, "wake_replicates": WAKES, "bootstrap_draws": B,
        "mtus": MTUS, "deadlines": DEADLINES, "completion_floor": FLOOR,
        "clock": "Both directional channel states advance every scheduled slot.",
        "burst": 8, "control_attempts": 8, "budget_slots": 256, "repair_rows": 64, "fixed_rows": 4,
        "cryptography": "X25519 + ML-KEM-512, identical authentication and datagram shape across policies",
        "support_mean_family": "36 two-sided Bonferroni Gaussian intervals on paired mean contrasts",
        "directional_family": "Holm correction for the directional sign tests, tracked separately",
        "cells": CELLS, "policies": POLICIES, "wake_arms": WAKE_ARMS,
        "frontier_regime_pairs": FRONTIERS,
    }, indent=2) + "\n")
    csvfile(args.out / "ranked_trials.csv.gz",
            ("mtu", "cell", "replicate", "arm", "terminal", "slots", "up_packets", "down_packets", "bytes", "repair"), raw)
    csvfile(args.out / "wake_trials.csv.gz", ("mtu", "channel", "replicate", "arm", *REPORT_METRICS), wake)
    cells, wakes = group(raw, wake)
    frontier = infer(cells, wakes, args.out)
    plot(args.assets, cells, wakes, frontier, args.stack.read_text())
    print(f"{len(raw)} compiled handshake replays and {len(wake)} compiled wake trajectories")


if __name__ == "__main__":
    main()
