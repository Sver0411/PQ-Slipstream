#!/usr/bin/env python3
"""Check all undefined symbols in the two production crates' archive members."""
import argparse
from pathlib import Path
import re
import subprocess
import tempfile

from release_manifest import ROOT


def check(archive):
    names = subprocess.check_output(["ar", "-t", archive], text=True).splitlines()
    objects = [name for name in names if name.startswith("pq_slipstream") and name.endswith(".o")]
    assert any(name.startswith("pq_slipstream-") for name in objects), objects
    assert any(name.startswith("pq_slipstream_ffi-") for name in objects), objects
    imports = set()
    with tempfile.TemporaryDirectory() as tmp:
        obj = Path(tmp)/"native.o"
        for member in objects:
            with obj.open("wb") as stream:
                subprocess.run(["ar", "-p", archive, member], check=True, stdout=stream)
            undefined = subprocess.check_output(["nm", "-u", obj], text=True)
            imports.update(line.split()[-1] for line in undefined.splitlines() if line.split())
    allocators = sorted(name for name in imports
                        if re.search(r"malloc|calloc|realloc|rust_alloc|alloc_zeroed|memalign|__rg_alloc|__rdl_alloc", name))
    assert not allocators, allocators
    print(f"{len(objects)} linked project objects: no allocator imports")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("archive", nargs="?", type=Path, default=ROOT/"target/release/libpq_slipstream_ffi.a")
    check(parser.parse_args().archive)
