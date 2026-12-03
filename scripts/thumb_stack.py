#!/usr/bin/env python3
"""Report project frame subtotals from rustc's Cortex-M0 assembly directives."""
import argparse
import functools
import json
import re
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
ENTRIES = {
    "ML-KEM keygen": "5mlkem6keygen",
    "ML-KEM encaps": "5mlkem6encaps",
    "ML-KEM decaps": "5mlkem6decaps",
    "Client::ready": "6Client5ready",
    "Client::accept_reply": "6Client12accept_reply",
    "Server::accept_offer": "6Server12accept_offer",
    "Channel::seal": "7Channel4seal",
    "Channel::open": "7Channel4open",
}


def frame_graph(assembly):
    frames, calls = {}, {}
    current = None
    for line in assembly.splitlines():
        if match := re.match(r"\s*\.type\s+(\w+),%function", line):
            current = match[1]
            frames[current] = 0
            calls[current] = set()
        if current is None:
            continue
        if match := re.match(r"\s*\.save\s+\{([^}]+)\}", line):
            # ARM EABI register lists emitted for Thumb-1 by rustc.
            for reg in match[1].split(", "):
                if not re.fullmatch(r"lr|r\d+", reg):
                    raise ValueError(f"unsupported .save register {reg!r}")
                frames[current] += 4
        elif match := re.match(r"\s*\.pad\s+#(\d+)", line):
            frames[current] += int(match[1])
        elif re.match(r"\s*blx\s+", line):
            raise ValueError(f"indirect call in {current}")
        elif match := re.match(r"\s*(?:bl|b|b\.w)\s+([\w]+)\s*$", line):
            calls[current].add(match[1])
        elif line.strip() == ".fnend":
            current = None
    return frames, calls


def analyze(assembly):
    frames, calls = frame_graph(assembly)

    @functools.cache
    def path(symbol):
        subtotal, chain = max(
            (path(callee) for callee in calls[symbol] if callee in frames),
            default=(0, []),
        )
        return frames[symbol] + subtotal, [symbol, *chain]

    rows = {}
    for name, suffix in ENTRIES.items():
        matches = [symbol for symbol in frames if symbol.endswith(suffix)]
        if len(matches) != 1:
            raise ValueError(f"{name}: expected one symbol, found {len(matches)}")
        subtotal, chain = path(matches[0])
        rows[name] = {
            "frame_bytes": frames[matches[0]],
            "path_subtotal_bytes": subtotal,
            "path": [
                {"symbol": symbol, "frame_bytes": frames[symbol]} for symbol in chain
            ],
        }
    return rows, sorted(set().union(*calls.values()) - frames.keys())


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--sysroot", type=Path, help="optional custom Rust sysroot")
    parser.add_argument("--sysroot-note", help="provenance for a custom sysroot")
    args = parser.parse_args()
    if args.sysroot and not args.sysroot_note:
        parser.error("--sysroot-note must identify the origin of the custom sysroot")
    target = "thumbv6m-none-eabi"
    options = ["-Copt-level=3", "-Ccodegen-units=1", "-Cpanic=abort"]
    with tempfile.TemporaryDirectory() as tmp:
        assembly = Path(tmp) / "core.s"
        cmd = ["rustc", "--target", target, "--edition", "2021", "--crate-type", "rlib",
               "--crate-name", "pq_slipstream", "--emit=asm", *options]
        if args.sysroot:
            cmd.extend(["--sysroot", str(args.sysroot)])
        subprocess.run([*cmd, str(ROOT / "rust_core/src/lib.rs"), "-o", str(assembly)], check=True)
        rows, external = analyze(assembly.read_text())
    result = {
        "target": target,
        "compiler": subprocess.check_output(["rustc", "-V"], text=True).strip(),
        "codegen_flags": options,
        "sysroot": args.sysroot_note or "installed target standard library",
        "method": "Sum .save and .pad along the longest direct application call path. "
                  "External callee frames, interrupt stack, device startup and caller-owned buffers are excluded. "
                  "The result is a static frame subtotal, not a hardware high-water measurement.",
        "entries": rows,
        "calls_outside_assembly": external,
    }
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
