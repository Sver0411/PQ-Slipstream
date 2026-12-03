#!/usr/bin/env python3
"""Re-run identical slot tapes through native Rust and linked C11."""
import argparse
import csv
import gzip
import hashlib
import io
import os
import platform
from pathlib import Path
import subprocess

from ranked_experiments import ROOT, POLICIES, handshake_cases

HEADER = (
    "mtu", "cell", "replicate", "arm", "terminal", "slots", "up_packets", "down_packets",
    "bytes", "repairs", "hello_attempts", "open_attempts", "turn_attempts",
    "finish_attempts", "idle_slots", "fnv64_transmissions",
)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--out", type=Path, default=ROOT/"results/ranked_link.csv.gz")
    args = parser.parse_args()
    target = Path(os.environ.get("CARGO_TARGET_DIR", ROOT/"target")).resolve()
    run = lambda command, **kwargs: subprocess.run(command, cwd=ROOT, check=True, text=True, **kwargs)
    build = ["cargo", "build", "--offline", "--locked", "--quiet", "--release"]
    run([*build, "-p", "pq-slipstream-ffi"])
    run([*build, "-p", "pq-slipstream", "--example", "ranked"])
    driver = target/"release/c11_ranked_link"
    gc = "-Wl,-dead_strip" if platform.system() == "Darwin" else "-Wl,--gc-sections"
    run([os.environ.get("CC", "cc"), gc, "-std=c11", "-Wall", "-Wextra", "-Werror", "-O2",
         "-Ic11_ffi/include", "c11_ffi/link_replay.c", target/"release/libpq_slipstream_ffi.a",
         "-o", driver])
    labels, rust_input, c_input = [], [], []
    for label, fields in handshake_cases():
        mode, mtu, seed, arm, blackout, forward, reverse = fields
        labels.append(label)
        rust_input.append(" ".join(map(str, (*fields, "fingerprint"))))
        seeds = b"".join(hashlib.sha256(b"ranked fixture" + seed.to_bytes(8, "big") + bytes([i])).digest()
                         for i in range(1, 6))
        c_input.append(f"{mtu} {seed} {POLICIES.index(arm)} {blackout} "
                       f"{int(mode == 'all_feedback')} {int(mode == 'no_done')} {forward} {reverse} {seeds.hex()}")

    def replay(binary, lines):
        return run([binary], input="\n".join(lines) + "\n", capture_output=True).stdout.splitlines()

    rust = replay(target/"release/examples/ranked", rust_input)
    c11 = replay(driver, c_input)
    out = io.StringIO()
    writer = csv.writer(out, lineterminator="\n")
    writer.writerow(HEADER)
    for label, expected, actual in zip(labels, rust, c11, strict=True):
        assert expected == actual, (label, expected, actual)
        writer.writerow((*label, *actual.split(",")))
    args.out.write_bytes(gzip.compress(out.getvalue().encode(), mtime=0))
    print(f"{len(labels):,} ranked Rust/C11 transcripts match in bytes, direction, slot, terminal and retries")


if __name__ == "__main__":
    main()
