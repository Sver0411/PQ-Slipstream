#!/usr/bin/env python3
"""Recompute the published constrained frontier using rational polygon clipping."""
import argparse
from collections import defaultdict
import csv
from fractions import Fraction as F
import gzip
import itertools
import json
import math
from pathlib import Path
import random
import statistics as stats

ROOT = Path(__file__).resolve().parents[1]
ARMS = ("retained", "xor", "fixed", "rateless")
FLOOR = F(9, 10)


def constrain(vertices, scores):
    """Clip the coefficient simplex against one half-plane in barycentric space."""
    def distance(w):
        return sum(a * b for a, b in zip(w, scores, strict=True)) - FLOOR

    clipped = []
    for old, new in zip(vertices[-1:] + vertices[:-1], vertices, strict=True):
        x, y = distance(old), distance(new)
        if (x < 0) != (y < 0):
            clipped.append(tuple((x * b - y * a) / (x - y) for a, b in zip(old, new, strict=True)))
        if y >= 0:
            clipped.append(new)
    return clipped


def cheapest(arms):
    w = [tuple(F(i == j) for i in range(3)) for j in range(3)]
    normal, blackout, sizes = zip(*arms, strict=True)
    for floor in (normal, blackout):
        w = constrain(w, floor)
    if not w:
        return None
    return min((sum(a * b for a, b in zip(weights, sizes, strict=True)), weights) for weights in w)


def same(expected, actual):
    assert math.isclose(float(expected), actual, rel_tol=1e-11, abs_tol=1e-11), (expected, actual)


def verify(raw, frontier, design):
    design = json.loads(design.read_text())
    n, draws = design["replicates"], design["bootstrap_draws"]
    schedule = random.Random(design["bootstrap_seed"])
    indices = [[schedule.randrange(n) for _ in range(n)] for _ in range(draws)]
    with gzip.open(raw, "rt") as stream:
        trials = defaultdict(dict)
        for row in csv.DictReader(stream):
            key = (int(row["mtu"]), row["cell"], row["arm"])
            index = int(row["replicate"])
            assert index not in trials[key]
            trials[key][index] = (row["terminal"] == "complete", int(row["slots"]), int(row["bytes"]))
    rows = json.loads(frontier.read_text())
    expected = {(mtu, tuple(regimes), deadline) for mtu, regimes, deadline in itertools.product(
        design["mtus"], design["frontier_regime_pairs"], design["deadlines"])}
    critical = stats.NormalDist().inv_cdf(1 - .05 / (2 * len(expected) * 3))

    def quantiles(values):
        values = sorted(values)
        return [values[int(p * len(values))] for p in (.025, .975)]

    for row in rows:
        mtu, (normal, blackout), deadline = row["mtu"], row["regimes"], row["deadline"]
        expected.remove((mtu, (normal, blackout), deadline))
        same(FLOOR, row["success_floor_each_regime"])
        assert row["bootstrap_draws"] == draws
        columns = []
        for arm in ARMS:
            a, b = (trials[mtu, regime, arm] for regime in (normal, blackout))
            assert set(a) == set(b) == set(range(n))
            hit = lambda tup: int(tup[0] and tup[1] <= deadline)
            columns.append([(hit(a[i]), hit(b[i]), a[i][2] + b[i][2]) for i in range(n)])

        def point(arm, sample):
            a = b = cost = 0
            for i in sample:
                x, y, z = arm[i]
                a += x
                b += y
                cost += z
            return F(a, n), F(b, n), F(cost, 2 * n)

        points = [point(arm, range(n)) for arm in columns]
        for arm, p in zip(ARMS, points, strict=True):
            for v, saved in zip(p, row["points"][arm], strict=True):
                same(v, saved)

        def margin(points):
            support = [(x + y) / 2 for x, y, _ in points]
            return support[-1] - max(support[:-1])

        same(margin(points), row["support_margin"])
        feasible = cheapest(points[:-1])
        saved = row["best_feasible_cost_and_weights"]
        assert (feasible is None) == (saved is None)
        if feasible is not None:
            same(feasible[0], saved[0])
            weights = saved[1]
            assert min(weights) >= -1e-12 and math.isclose(sum(weights), 1)
            assert all(sum(w * p[j] for w, p in zip(weights, points[:-1], strict=True)) >= .9 - 1e-12
                       for j in (0, 1))
            same(feasible[0], sum(w * p[2] for w, p in zip(weights, points[:-1], strict=True)))
        if feasible is not None and min(points[-1][:2]) >= FLOOR:
            same(feasible[0] - points[-1][2], row["cost_gain"])
        else:
            assert row["cost_gain"] is None

        intervals = []
        for arm, base in zip(ARMS[:-1], columns[:-1], strict=True):
            delta = [(a + b - c - d) / 2 for (a, b, _), (c, d, _) in zip(columns[-1], base, strict=True)]
            mean = sum(delta) / n
            halfwidth = critical * math.sqrt(sum((d - mean)**2 for d in delta) / (n * (n - 1)))
            interval = [mean, mean - halfwidth, mean + halfwidth]
            for v, saved in zip(interval, row["paired_mean_by_comparator"][arm], strict=True):
                same(v, saved)
            intervals.append(interval)
        for i, saved in enumerate(row["mean_simultaneous_ci"], 1):
            same(min(item[i] for item in intervals), saved)

        margins, gains = [], []
        for sample in indices:
            draw = [point(arm, sample) for arm in columns]
            margins.append(margin(draw))
            best = cheapest(draw[:-1])
            if best is not None and min(draw[-1][:2]) >= FLOOR:
                gains.append(best[0] - draw[-1][2])
        assert len(gains) == row["joint_feasible_bootstrap_draws"]
        for bound, saved in zip(quantiles(margins), row["support_ci"], strict=True):
            same(bound, saved)
        if gains:
            for bound, saved in zip(quantiles(gains), row["conditional_cost_ci"], strict=True):
                same(bound, saved)
        else:
            assert row["conditional_cost_ci"] is None
    assert not expected
    return len(rows)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--results", type=Path, default=ROOT/"results")
    args = parser.parse_args()
    count = verify(*(args.results/f"ranked_{name}" for name in
                     ("trials.csv.gz", "frontier.json", "design.json")))
    print(f"{count} frontiers reproduced by exact rational clipping, including paired resamples")


if __name__ == "__main__":
    main()
