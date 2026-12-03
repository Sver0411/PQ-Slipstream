#!/usr/bin/env python3
"""Recompute checkpoint statistics and bind each acquisition to its binary."""
import argparse
import csv
import gzip
import hashlib
import io
import json
import math
import os
import re
from pathlib import Path
import platform
import shutil
import statistics as stats
import subprocess

ROOT = Path(__file__).resolve().parents[1]
PUBLIC = {"mlkem_keygen_full", "mlkem_public_rho"}
LEAKY = "leaky_early_exit_first_last"
PAIRS = 16_384
CHECKPOINTS = (2048, 8192, PAIRS)
THRESHOLD = 4.5
BASE_CASES = {
    LEAKY, "ct_eq_first_last", "hmac_fixed_random_key", "x25519_fixed_random_scalar",
    "aead_seal_fixed_random_key", "mlkem_valid_invalid", "mlkem_invalid_first_last",
    "mlkem_keygen_full", "mlkem_public_rho", "mlkem_secret_sigma",
    "mlkem_encaps_fixed_random_message", "mlkem_rejection_secret_z", "mlkem_decaps_secret_sigma",
    "hkdf_extract_expand_key", "aead_open_valid_keys", "aead_open_invalid_first_last",
    "gateway_authenticated_offer_to_reply",
}
LIVE_CASES = BASE_CASES | {
    "ntt", "inverse_ntt", "base_multiply", "cbd_eta3", "poly1305_reduction", "x25519_reduction",
    "cookie_open", "ready_tag", "rank_tag", "turn_tag", "fragment_tag", "full_ranked_scheduler",
    "traffic_receipt", "lease_receipt", "confirmation_tag",
}



def optional_digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest() if path else None


def sources_digest():
    digest = hashlib.sha256()
    paths = list((ROOT / "rust_core/src").rglob("*.rs")) + [
        ROOT / "rust_core/examples/primitives_timing.rs", ROOT / "rust_core/examples/support/transport.rs",
        ROOT / "rust_core/Cargo.toml", ROOT / "Cargo.toml", ROOT / "Cargo.lock",
    ]
    for path in sorted(paths):
        digest.update(path.relative_to(ROOT).as_posix().encode() + b"\0" + path.read_bytes())
    return digest.hexdigest()


def analyze(path, summary, *, strict=False):
    raw = path.read_bytes()
    if path.suffix == ".gz":
        raw = gzip.decompress(raw)
    probes = {}
    for row in csv.DictReader(io.StringIO(raw.decode())):
        probe, index, variant = row["probe"], int(row["pair"]), int(row["class"])
        assert variant in (0, 1) and index >= 0 and int(row["batch"]) > 0
        assert not strict or int(row["total_ns"]) > 0, ("clock resolution", probe, index)
        group = probes.setdefault(probe, [{}, {}])[variant]
        assert index not in group
        group[index] = int(row["total_ns"]) / int(row["batch"])

    checkpoint_rows = []
    summary_rows = list(csv.DictReader(summary.read_text().splitlines()))
    assert set(probes) == (LIVE_CASES if strict else BASE_CASES)
    assert {row["probe"] for row in summary_rows} == set(probes)
    assert len(summary_rows) == len(probes)
    for summary_row in summary_rows:
        probe = summary_row["probe"]
        a, b = probes[probe]
        n = int(summary_row["n_per_class"])
        assert n >= 5000 and a.keys() == b.keys() == set(range(n))
        role = "positive" if probe == LEAKY else "public_diagnostic" if probe in PUBLIC else "production"
        if strict:
            assert n == PAIRS
        for checkpoint in CHECKPOINTS if strict else (n // 4, n // 2, n):
            observed = [[group[i] for i in range(checkpoint)] for group in (a, b)]
            pooled = sorted(observed[0] + observed[1])
            cutoff = pooled[math.ceil(len(pooled) * 0.99) - 1]
            for crop in ("raw", "pooled_p99"):
                x, y = ([v for v in group if crop == "raw" or v <= cutoff] for group in observed)
                variance = stats.variance(x) / len(x) + stats.variance(y) / len(y)
                t = (stats.mean(x) - stats.mean(y)) / math.sqrt(variance)
                if checkpoint == n and crop == "raw":
                    assert math.isclose(t, float(summary_row["welch_t"]), abs_tol=.000052)
                if not strict and role == "positive":
                    assert abs(t) >= THRESHOLD, (checkpoint, crop, t)
                checkpoint_rows.append({"probe": probe, "class": role, "pairs": checkpoint, "tail": crop,
                                        "n0": len(x), "n1": len(y), "welch_t": round(t, 6),
                                        "crossed": abs(t) >= THRESHOLD})
    result = {"uncompressed_sha256": hashlib.sha256(raw).hexdigest(),
              "samples": sum(len(a) + len(b) for a, b in probes.values()), "checkpoints": checkpoint_rows}
    if strict:
        uncropped = [row for row in checkpoint_rows if row["tail"] == "raw"]
        positive = [row for row in uncropped if row["class"] == "positive"]
        production = [row for row in uncropped if row["class"] == "production"]
        result.update(raw_production_crossings=sum(row["crossed"] for row in production),
                      raw_production_checks=len(production),
                      positive_control_detected=all(row["crossed"] for row in positive),
                      checkpoints_per_case_observations=[2*n for n in CHECKPOINTS],
                      input_scheduler_seed="0xeace202612021731", warmup_pairs=1024,
                      summary_sha256=optional_digest(summary))
        result["passed"] = result["positive_control_detected"] and not result["raw_production_crossings"]
    return result


def disassemble(binary, out, linked=None):
    if shutil.which("xcrun"):
        dis = ["xcrun", "llvm-objdump"]
    elif shutil.which("llvm-objdump"):
        dis = ["llvm-objdump"]
    else:
        raise RuntimeError("llvm-objdump is required for linked host code review")
    listing = subprocess.check_output(
        [*dis, "--demangle", "--disassemble", "--no-show-raw-insn", binary], text=True)
    header = f"# Linked binary SHA-256 {optional_digest(binary)}\n"
    if linked:
        linked.write_bytes(gzip.compress((header + listing).encode(), mtime=0))
    functions = re.split(r"(?m)(?=^[0-9a-f]+ <[^\n]+>:$)", listing)
    wanted = ("mlkem::decaps", "mlkem::encrypt", "mlkem::keygen", "primitives::ct_eq",
              "primitives::aead::aead_open", "primitives::aead::tag", "primitives::curve::x25519",
              "handshake::Client::accept_reply", "handshake::Server::accept_offer",
              "primitives_timing::transport::Endpoints::handshake")
    parts = [part for part in functions if any(name in part.splitlines()[0] for name in wanted)]
    assert all(any(name in part.splitlines()[0] for part in parts) for name in wanted[:5])
    out.write_text(header + "# Selected complete linked functions. The full listing includes called helpers and stubs.\n"
                   + "\n".join(parts))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("raw", type=Path)
    parser.add_argument("summary", type=Path)
    parser.add_argument("out", type=Path)
    parser.add_argument("--binary", type=Path)
    parser.add_argument("--assembly", type=Path)
    parser.add_argument("--historical", action="store_true")
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--linked", type=Path)
    args = parser.parse_args()
    result = analyze(args.raw, args.summary, strict=args.strict)
    result.update({
        "binary_sha256": optional_digest(args.binary),
        "source_sha256": None if args.historical else sources_digest(),
        "compiler": subprocess.check_output(["rustc", "-V"], text=True).strip(),
        "platform": platform.system() + " " + platform.machine(),
        "threshold": THRESHOLD,
        "compiler_identity": subprocess.check_output(["rustc", "-vV"], text=True).strip(),
        "profile": "release",
        "build": ["cargo", "build", "--offline", "--locked", "--release", "-p", "pq-slipstream",
                  "--features", "timing-probes", "--example", "primitives_timing"],
        "rustflags": os.environ.get("CARGO_ENCODED_RUSTFLAGS", os.environ.get("RUSTFLAGS", "")),
    })
    if args.assembly:
        disassemble(args.binary, args.assembly, args.linked)
        result["assembly_sha256"] = optional_digest(args.assembly)
        result["linked_listing_sha256"] = optional_digest(args.linked)
    args.out.write_text(json.dumps(result, indent=2) + "\n")
    crossings = [row for row in result["checkpoints"] if row["crossed"] and row["class"] == "production"]
    if args.strict:
        print(f"{result['samples']:,} observations, positive control "
              f"{'detected' if result['positive_control_detected'] else 'missed'}, "
              f"{result['raw_production_crossings']}/{result['raw_production_checks']} raw production crossings")
        return 0 if result["passed"] else 1
    print(f"{result['samples']} observations, {len(crossings)} production analyses crossed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
