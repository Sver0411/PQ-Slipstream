#!/usr/bin/env python3
"""Compare the 41 B stock RETRY with the 57 B candidate on the same tapes."""
import argparse
import csv
import os
from pathlib import Path
import subprocess

from ranked_experiments import ROOT, handshake_cases


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--out", type=Path, default=ROOT/"results/retry_transport.csv")
    args = parser.parse_args()
    target = Path(os.getenv("CARGO_TARGET_DIR", ROOT/"target")).resolve()
    subprocess.run(["cargo", "build", "--offline", "--locked", "--quiet", "--release",
                    "-p", "pq-slipstream", "--example", "ranked"], cwd=ROOT, check=True)
    labels, frames = [], []
    for label, fields in handshake_cases():
        mtu, cell, i, arm = label
        if cell not in ("clean", "iid10", "iid30_bitmap") or arm != "rateless":
            continue
        labels.append((mtu, cell, i))
        frames.extend(" ".join(map(str, (mode, *fields[1:], "fingerprint")))
                      for mode in ("normal", "auth_retry"))
    result = subprocess.check_output([target/"release/examples/ranked"],
                                     input="\n".join(frames) + "\n", text=True, cwd=ROOT)
    observed = result.splitlines()
    with args.out.open("w", newline="") as out:
        writer = csv.writer(out, lineterminator="\n")
        writer.writerow(("mtu", "cell", "replicate", "terminal", "slots", "stock_bytes",
                         "candidate_bytes", "extra_bytes", "extra_server_macs"))
        for (mtu, cell, i), stock, candidate in zip(labels, observed[::2], observed[1::2], strict=True):
            a, b = stock.split(","), candidate.split(",")
            assert a[:4] == b[:4] and a[5:-1] == b[5:-1]
            stock_bytes, candidate_bytes = int(a[4]), int(b[4])
            extra = candidate_bytes - stock_bytes
            assert extra >= 0 and extra % 16 == 0
            if extra:
                assert a[-1] != b[-1]
            writer.writerow((mtu, cell, i, a[0], a[1], stock_bytes, candidate_bytes, extra, extra//16))
    print(f"{len(labels):,} paired candidate transports match completion, slots and packet counts")


if __name__ == "__main__":
    main()
