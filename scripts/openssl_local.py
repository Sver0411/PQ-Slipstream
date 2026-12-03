#!/usr/bin/env python3
"""Find one local OpenSSL installation for both offline oracles."""
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile


def command(*args, **kwargs):
    return subprocess.check_output(args, text=True, **kwargs).strip()


def locate():
    override = os.environ.get("OPENSSL_PREFIX")
    candidates = [Path(override)] if override else [
        Path("/opt/homebrew/opt/openssl@3"), Path("/usr/local/opt/openssl@3"),
    ]
    if not override:
        if shutil.which("pkg-config"):
            prefix = subprocess.run(["pkg-config", "--variable=prefix", "openssl"],
                                    capture_output=True, text=True).stdout.strip()
            if prefix:
                candidates.append(Path(prefix))
        if binary := shutil.which("openssl"):
            candidates.append(Path(binary).parent.parent)
    for prefix in dict.fromkeys(candidates):
        cli = prefix/"bin/openssl"
        if not cli.is_file() or not (prefix/"include/openssl/evp.h").is_file():
            continue
        version = command(cli, "version")
        if re.match(r"OpenSSL 3\.(?:[5-9]|[1-9]\d+)\.", version):
            return cli, prefix, version
    raise RuntimeError("Install local OpenSSL 3.5+ CLI and headers, or set OPENSSL_PREFIX")


def preflight():
    cli, prefix, version = locate()
    providers = command(cli, "list", "-providers")
    with tempfile.TemporaryDirectory() as tmp:
        command(cli, "genpkey", "-algorithm", "ML-KEM-512", "-pkeyopt",
                "hexseed:" + "11"*64, "-out", "key.pem", cwd=tmp)
        command(cli, "pkeyutl", "-encap", "-inkey", "key.pem", "-pkeyopt",
                "hexikme:" + "22"*32, "-out", "ct", "-secret", "ss", cwd=tmp)
    return version, providers, prefix


def classical():
    cli, prefix, expected = locate()
    root = Path(__file__).resolve().parents[1]
    with tempfile.TemporaryDirectory() as tmp:
        oracle = Path(tmp)/"oracle"
        flags = [f"-I{prefix/'include'}"]
        if shutil.which("pkg-config"):
            libdir = subprocess.run(["pkg-config", "--variable=libdir", "openssl"],
                                    capture_output=True, text=True).stdout.strip()
        else:
            libdir = ""
        search = [prefix/"lib", prefix/"lib64"]
        if libdir and Path(libdir).is_relative_to(prefix):
            search.append(Path(libdir))
        for lib in search:
            if any(lib.glob("libcrypto.*")):
                flags += [f"-L{lib}", f"-Wl,-rpath,{lib}"]
                break
        subprocess.run([os.environ.get("CC", "cc"), "-std=c11", "-Wall", "-Wextra", "-O2", *flags,
                        root/"scripts/primitives_openssl.c", "-lcrypto", "-o", oracle], check=True)
        records = subprocess.check_output(["cargo", "run", "--locked", "--offline", "--quiet",
                                           "--release", "-p", "pq-slipstream", "--example", "primitives_interop"], cwd=root)
        observed = subprocess.run([oracle], input=records, capture_output=True, check=True)
        output = observed.stdout.decode()
        if f"libcrypto {expected.split()[1]} " not in output:
            raise RuntimeError(f"CLI/library mismatch at {cli}\n{expected}\n{output}")
        print(output, end="")


if __name__ == "__main__":
    if sys.argv[1:] == ["--classical"]:
        classical()
    else:
        version, providers, prefix = preflight()
        print(version)
        print(f"Prefix {prefix}")
        print(providers)
