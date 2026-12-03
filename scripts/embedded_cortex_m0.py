#!/usr/bin/env python3
"""Build the ranked C11 consumer for the STM32F072RB memory map."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess

from embedded_esp32c3 import ROOT, sysroot

TARGET = "thumbv6m-none-eabi"


def run(*arguments, env=None):
    return subprocess.check_output(arguments, cwd=ROOT, env=env, text=True).strip()


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--work", type=Path, default=ROOT/"target/cortex-m0")
    parser.add_argument("--out", type=Path, default=ROOT/"results/cortex_m0.json")
    parser.add_argument("--artifacts", type=Path)
    parser.add_argument("--if-available", action="store_true")
    args = parser.parse_args()
    work = args.work.resolve()
    clang = shutil.which("clang")
    objdump = shutil.which("llvm-objdump")
    if not objdump and shutil.which("xcrun"):
        objdump = run("xcrun", "-f", "llvm-objdump")
    native = Path(run("rustc", "--print", "sysroot"))
    host = next(line[6:] for line in run("rustc", "-vV").splitlines() if line.startswith("host: "))
    linker = native/"lib/rustlib"/host/"bin/rust-lld"
    if not (clang and objdump and linker.is_file()):
        if args.if_available:
            print("Cortex-M0 tools unavailable")
            return
        parser.error("clang, llvm-objdump and rust-lld are required")
    work.mkdir(parents=True, exist_ok=True)
    env = dict(os.environ, RUSTC_BOOTSTRAP="1", CARGO_NET_OFFLINE="true",
               CARGO_PROFILE_RELEASE_OPT_LEVEL="s", DYLD_LIBRARY_PATH=str(native/"lib"))
    flags = []
    provenance = sysroot(work, flags, env, TARGET)
    env["CARGO_ENCODED_RUSTFLAGS"] = "\x1f".join(flags)
    library_dir = (work/"sysroot" if flags else native)/"lib/rustlib"/TARGET/"lib"
    run("cargo", "build", "--locked", "--offline", "--release", "-p", "pq-slipstream-ffi",
        "--target", TARGET, "--target-dir", work, env=env)
    source = ROOT/"c11_ffi/cortex_m0"
    cc = [clang, "--target=arm-none-eabi", "-mcpu=cortex-m0", "-mthumb"]
    common = [*cc, "-std=c11", "-DPQS_FREESTANDING", "-ffreestanding", "-fno-builtin",
              "-fdata-sections", "-ffunction-sections", "-Wall", "-Wextra", "-Werror", "-O2",
              "-fstack-usage", "-Ic11_ffi/include", "-c"]
    run(*common, source/"main.c", "-o", work/"main.o")
    run(*common, "c11_ffi/esp32c3/consumer.c", "-o", work/"consumer.o")
    run(*cc, "-c", source/"start.S", "-o", work/"start.o")
    elf, link_map = work/"cortex_m0.elf", work/"cortex_m0.map"
    run(linker, "-flavor", "gnu", "--gc-sections", "-T", source/"memory.ld",
        "-Map", link_map, "-o", elf, work/"main.o", work/"consumer.o", work/"start.o",
        work/TARGET/"release/libpq_slipstream_ffi.a", env=env)
    sections = run(objdump, "-h", elf)
    symbols = run(objdump, "--syms", elf)
    ranges = {m[1]: int(m[2], 16)
              for m in re.finditer(r"(?m)^\s*\d+\s+(\.[\w.]+)\s+([\da-f]+)\s+([\da-f]+)", sections)}

    def address(name):
        return int(next(line.split()[0] for line in symbols.splitlines() if line.endswith(" " + name)), 16)

    stack = address("__stack_top") - address("__stack_base")
    flash = address("__data_load") + ranges[".data"] - 0x08000000
    assert stack >= 8192 and flash <= 128 * 1024 and "file format elf32-littlearm" in sections
    assert not re.search(r"\*UND\*.*(?:malloc|calloc|realloc|rust_alloc|memalign)", symbols)
    helpers = work/"cortex_m0_helpers.s"
    review = run(objdump, "--disassemble-symbols=__aeabi_lmul,__aeabi_llsl,__aeabi_llsr,__aeabi_uidivmod", elf)
    assert "__aeabi_lmul" in review and not re.search(r"\bbl\b.*<__aeabi_lmul>", review)
    helpers.write_text(f"# Linked ELF SHA-256 {digest(elf)}\n{review}\n")
    listing = work/"cortex_m0_linked.s"
    listing.write_text(run(objdump, "--demangle", "--disassemble", elf) + "\n")
    report = dict(target=TARGET, board_memory_map="STM32F072RB", linked=True, board_executed=False,
                  flash_load_bytes=flash, bss_bytes=ranges[".bss"], data_bytes=ranges[".data"],
                  stack_region_bytes=stack, reserved_ram_bytes=16384, rust_optimization="s",
                  c_optimization="O2", elf_sha256=digest(elf), map_sha256=digest(link_map),
                  helpers_sha256=digest(helpers), linked_disassembly_sha256=digest(listing),
                  rust_sysroot=provenance,
                  sysroot_sha256={p.name: digest(p) for p in sorted(library_dir.glob("*.rlib"))},
                  rustc=run("rustc", "-V"), cc=run(clang, "--version").splitlines()[0])
    args.out.write_text(json.dumps(report, indent=2) + "\n")
    if args.artifacts:
        args.artifacts.mkdir(parents=True, exist_ok=True)
        for artifact in (elf, link_map, helpers, listing):
            shutil.copyfile(artifact, args.artifacts/artifact.name)
    print(f"STM32F072RB linked: {flash} B flash, {stack} B SRAM stack reservation")


if __name__ == "__main__":
    main()
