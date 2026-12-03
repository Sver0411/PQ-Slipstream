#!/usr/bin/env python3
"""Build and inspect the offline ESP32-C3 C11/Rust consumer with ESP-IDF 5.4.4."""
import argparse
from collections import defaultdict
import hashlib
import html
import json
import os
from pathlib import Path
import re
import shutil
import subprocess

ROOT = Path(__file__).resolve().parents[1]
TARGET = "riscv32imc-unknown-none-elf"


def tool(parent, name):
    return next((p for p in sorted(parent.rglob(name)) if p.is_file() and os.access(p, os.X_OK)), None)


def rustdoc_core(root, work):
    library = work / "library"
    docs = root / "share/doc/rust/html/src/core"
    if not (docs / "lib.rs.html").is_file():
        raise RuntimeError("install the matching Rust target or rust-docs/rust-src component")
    for page in docs.rglob("*.rs.html"):
        relative = page.relative_to(docs).with_suffix("")
        path = library / (relative if relative.parts[0] in ("stdarch", "portable-simd") else Path("core/src") / relative)
        path.parent.mkdir(parents=True, exist_ok=True)
        sample = page.read_text().split('<pre class="rust"><code>', 1)[1].split("</code></pre>", 1)[0]
        sample = re.sub(r'<a href=#\d+ id=\d+ data-nosnippet>\d+</a>', "", sample)
        source = html.unescape(re.sub(r"<[^>]+>", "", sample))
        if relative == Path("lib.rs"):
            # The rustdoc distribution omits this target-unused unstable module.
            source = source.replace("#![feature(io_const_error)]\n", "")
            source = re.sub(r'#\[unstable\(feature = "core_io"[^\n]+\n(?:pub )?mod io;\n', "", source)
        path.write_text(source)
    for source in library.rglob("*.rs"):
        contents = source.read_text()
        includes = re.findall(r'include_str!\("([^"]+\.md)"\)', contents)
        includes += re.findall(r'type_alias!\s*\{\s*"([^"]+\.md)"', contents)
        for document in includes:
            placeholder = source.parent / document
            if not placeholder.exists():
                placeholder.parent.mkdir(parents=True, exist_ok=True)
                placeholder.touch()
    return library / "core/src/lib.rs"


def sysroot(work, flags, env, target=TARGET):
    official = Path(subprocess.check_output(["rustc", "--print", "sysroot"], text=True).strip())
    target_lib = official / "lib/rustlib" / target / "lib"
    if list(target_lib.glob("libcore-*.rlib")):
        return "installed Rust target libraries"
    local = work / "sysroot"
    target_lib = local / "lib/rustlib" / target / "lib"
    target_lib.mkdir(parents=True, exist_ok=True)
    core = official / "lib/rustlib/src/rust/library/core/src/lib.rs"
    provenance = "matching rust-src compiled locally with a metadata-only compiler_builtins"
    if not core.is_file():
        core = rustdoc_core(official, local)
        provenance = "matching rustdoc core sources with omitted unused core::io, empty doc includes and metadata-only compiler_builtins"
    builtins = local / "builtins.rs"
    builtins.write_text("#![no_std]\n#![feature(compiler_builtins)]\n#![compiler_builtins]\n")
    common = ["rustc", "--edition=2024", "--target", target, "--crate-type", "rlib", "-Cpanic=abort"]
    subprocess.run([*common, "--crate-name", "core", "-Copt-level=3", core, "-o", target_lib / "libcore.rlib"], env=env, check=True)
    subprocess.run([*common, "--crate-name", "compiler_builtins", "--sysroot", local, "-Ainternal_features",
                    builtins, "-o", target_lib / "libcompiler_builtins.rlib"], env=env, check=True)
    flags.extend(["--sysroot", str(local)])
    return provenance


def collect_stack(image, objcopy, listing, c_stack, work, linked_symbols):
    dump = work / "stack-sizes.bin"
    subprocess.run([objcopy, "--dump-section", f".stack_sizes={dump}", image], check=True)
    raw = dump.read_bytes()
    frames, i = {}, 0
    while i < len(raw):
        address = int.from_bytes(raw[i:i + 4], "little")
        i += 4
        count, shift = 0, 0
        while True:
            byte = raw[i]
            i += 1
            count |= (byte & 127) << shift
            shift += 7
            if not byte & 128:
                break
        frames[address] = max(count, frames.get(address, 0))
    names, portions, calls, name = {}, defaultdict(list), defaultdict(set), None
    for line in listing.splitlines():
        if header := re.fullmatch(r"([0-9a-f]+) <(.+)>:", line):
            address, name = int(header[1], 16), header[2]
            names[address] = name
        if name is None:
            continue
        portions[name].append(line)
        direct = re.match(r"\s*[0-9a-f]+:\s*(?:jal|j|tail)\s+(?:ra,\s*)?([0-9a-f]+)\s+<(.+)>$", line)
        resolved = re.match(r"\s*[0-9a-f]+:\s*(?:jalr|jr)\s+[^#]+#\s+([0-9a-f]+)\s+<(.+)>$", line)
        if match := direct or resolved:
            target = int(match[1], 16)
            if target != address and ("+" not in match[2]):
                calls[address].add(target)

    for line in linked_symbols.splitlines():
        if row := re.fullmatch(r"([0-9a-f]+)\s+A\s+(\S+)", line):
            names.setdefault(int(row[1], 16), row[2])
    for name, frame in c_stack.items():
        matches = [a for a, symbol in names.items() if symbol == name]
        if len(matches) == 1:
            frames[matches[0]] = frame

    def path(addr, seen):
        if addr in seen:
            return 0, ()
        def recurse(callee):
            return path(callee, seen | {addr})
        subtotal, chain = max((recurse(child) for child in calls.get(addr, ())),
                              default=(0, ()), key=lambda row: row[0])
        return frames.get(addr, 0) + subtotal, (addr, *chain)

    wanted = {
        "guard_challenge": "pqs_challenge", "guard_admit": "pqs_admit",
        "client_ffi_worst_branch": "pqs_client_step", "server_ffi_worst_branch": "pqs_server_step",
        "mlkem_decaps": "mlkem::decaps", "mlkem_encrypt": "mlkem::encrypt",
        "main_task": "app_main",
    }
    rows = {}
    reached = set()
    def walk(addr):
        if addr not in reached:
            reached.add(addr)
            for child in calls.get(addr, ()):
                walk(child)
    for role, symbol in wanted.items():
        matches = [a for a, n in names.items() if n.endswith(symbol)]
        if len(matches) != 1:
            raise ValueError(f"expected one entry for {symbol}, found {matches}")
        addr = matches[0]
        walk(addr)
        peak, chain = path(addr, set())
        rows[role] = {"subtotal": peak, "path": [{"symbol": names.get(a, hex(a)), "bytes": frames.get(a)} for a in chain]}
    review = ("mlkem::decaps", "mlkem::encrypt", "primitives::ct_eq", "aead::aead_open")
    excerpts = [line for name, portion in portions.items() if any(name.endswith(suffix) for suffix in review) for line in portion]
    assert len(excerpts) > 50
    return rows, [names.get(a, hex(a)) for a in sorted(reached - frames.keys())], excerpts


def identity(data):
    return hashlib.sha256(data.read_bytes()).hexdigest()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--idf", type=Path, default=Path(os.getenv("IDF_PATH", Path.home() / "esp/esp-idf")))
    parser.add_argument("--work", type=Path, default=ROOT / "target/esp32c3")
    parser.add_argument("--out", type=Path, default=ROOT / "results/esp32c3.json")
    parser.add_argument("--assembly", type=Path, default=ROOT / "results/esp32c3_selection.s")
    parser.add_argument("--if-available", action="store_true")
    parser.add_argument("--artifacts", type=Path, help="Copy the linked ELF, BIN and map to this directory")
    args = parser.parse_args()
    sdk = args.idf.resolve()
    tools = Path(os.getenv("IDF_TOOLS_PATH", Path.home() / ".espressif"))
    gcc = tool(tools / "tools/riscv32-esp-elf", "riscv32-esp-elf-gcc")
    cmake = tool(tools / "tools/cmake", "cmake") or shutil.which("cmake")
    ninja = tool(tools / "tools/ninja", "ninja") or shutil.which("ninja")
    python = next(iter(sorted((tools / "python_env").glob("idf5.4*/bin/python"))), None)
    if not all((sdk.is_dir(), gcc, cmake, ninja, python)):
        if args.if_available:
            print("ESP-IDF toolchain unavailable. Archived cross-compile evidence remains available.")
            return
        parser.error("local ESP-IDF, GCC, CMake, Ninja and IDF Python are required")
    versions = (sdk / "tools/cmake/version.cmake").read_text()
    assert re.findall(r"set\(IDF_VERSION_(?:MAJOR|MINOR|PATCH) (\d+)\)", versions) == ["5", "4", "4"]
    work = args.work.resolve()
    work.mkdir(exist_ok=True, parents=True)
    env = dict(os.environ, RUSTC_BOOTSTRAP="1", CARGO_NET_OFFLINE="true")
    flags = ["-Zemit-stack-sizes"]
    provenance = sysroot(work, flags, env)
    env["CARGO_ENCODED_RUSTFLAGS"] = "\x1f".join(flags)
    rust_build = work / "rust"
    subprocess.run(["cargo", "build", "--offline", "--locked", "--release", "--target", TARGET,
                    "--target-dir", rust_build, "-p", "pq-slipstream-ffi"], cwd=ROOT, env=env, check=True)
    archive = rust_build / TARGET / "release/libpq_slipstream_ffi.a"
    project = work / "idf"
    shutil.copytree(ROOT / "c11_ffi/esp32c3", project, dirs_exist_ok=True)
    env.update(IDF_PATH=str(sdk), IDF_TOOLS_PATH=str(tools), IDF_PYTHON_ENV_PATH=str(python.parent.parent),
               IDF_COMPONENT_MANAGER="0",
               PATH=os.pathsep.join(str(Path(t).parent) for t in (gcc, cmake, ninja, python)) + os.pathsep + env["PATH"])
    build = project / "build"
    with (work / "idf.log").open("w") as log:
        result = subprocess.run([python, sdk / "tools/idf.py", "-C", project, "-B", build, "-D", f"PQS_REPO={ROOT}",
                                 "-D", f"PQS_RUST_ARCHIVE={archive}", "-D", "IDF_TARGET=esp32c3", "build"],
                                env=env, stdout=log, stderr=subprocess.STDOUT)
    if result.returncode:
        print("\n".join((work / "idf.log").read_text().splitlines()[-40:]))
        result.check_returncode()

    image = build / "pqs_consumer.elf"
    app = build / "pqs_consumer.bin"
    run = lambda name, *flags: subprocess.check_output([gcc.with_name(f"riscv32-esp-elf-{name}"), *flags], text=True)
    size = run("size", "-A", image)
    sections = {}
    for line in size.splitlines():
        if m := re.fullmatch(r"(\.\S+)\s+(\d+)\s+\d+", line):
            if not m[1].startswith(".debug"):
                sections[m[1]] = int(m[2])
    consumer, = build.rglob("*consumer*.obj")
    sizes = run("size", "-A", consumer)
    consumer_sections = defaultdict(int)
    for line in sizes.splitlines():
        if m := re.fullmatch(r"\.(text|data|bss|rodata)(?:\.\S+)?\s+(\d+)\s+\d+", line):
            consumer_sections[m[1]] += int(m[2])
    c_stack = {}
    for file in build.rglob("*consumer*.su"):
        for line in file.read_text().splitlines():
            first, used, kind = line.split("\t")
            assert kind == "static"
            c_stack[first.rsplit(":", 1)[-1]] = int(used)
    listing = run("objdump", "-d", "-C", "--no-show-raw-insn", image)
    (work / "linked-disassembly.s").write_text(listing)
    profiles, missing, excerpts = collect_stack(image, gcc.with_name("riscv32-esp-elf-objcopy"), listing, c_stack, work, run("nm", "-n", image))
    report = {
        "target": "ESP32-C3", "idf": "5.4.4", "rust_target": TARGET, "board_executed": False,
        "rustc": subprocess.check_output(["rustc", "-V"], text=True).strip(),
        "cross_gcc": subprocess.check_output([gcc, "--version"], text=True).splitlines()[0],
        "rust_sysroot": provenance, "rust_archive_bytes": archive.stat().st_size,
        "binary_bytes": app.stat().st_size, "binary_sha256": identity(app), "elf_sha256": identity(image),
        "linked_sections_bytes": sections, "consumer_object_sections_bytes": dict(consumer_sections),
        "configured_main_task_stack": 12288, "c_gcc_stack_frames": c_stack,
        "static_direct_stack_subtotals": profiles, "reached_functions_without_frame_metadata": missing,
        "stack_scope": "Static sums of priced frames along direct linked calls, including potential tail transfers. C and ROM helpers without metadata, indirect calls, scheduler and interrupt headroom require separate board evidence.",
    }
    report["map_sha256"] = identity(build / "pqs_consumer.map")
    report["linked_disassembly_sha256"] = identity(work / "linked-disassembly.s")
    report["sdk_revision"] = subprocess.check_output(["git", "-C", sdk, "rev-parse", "HEAD"], text=True).strip()
    report["sdk_tools"] = {name: subprocess.check_output([path, "--version"], text=True).splitlines()[0]
                           for name, path in (("cmake", cmake), ("ninja", ninja), ("python", python))}
    if args.artifacts:
        args.artifacts.mkdir(parents=True, exist_ok=True)
        for suffix in ("elf", "bin", "map"):
            shutil.copyfile(build / f"pqs_consumer.{suffix}", args.artifacts / f"esp32c3.{suffix}")
    args.out.write_text(json.dumps(report, indent=2) + "\n")
    args.assembly.write_text(f"# ESP32-C3 linked consumer excerpts. ELF SHA-256 {report['elf_sha256']}\n" + "\n".join(excerpts) + "\n")
    print(f"ESP32-C3 cross-linked C11/Rust app, {app.stat().st_size} bytes. ELF, map and bin under {build.relative_to(work)}")


if __name__ == "__main__":
    main()
