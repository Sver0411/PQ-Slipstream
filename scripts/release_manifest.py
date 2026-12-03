#!/usr/bin/env python3
"""Verify the frozen release inventory. Freeze only when packaging a release."""
import argparse
import hashlib
from pathlib import Path
import re
from urllib.parse import unquote, urlsplit

ROOT = Path(__file__).resolve().parents[1]
MANIFEST = ROOT/"results/SHA256SUMS"
DIRS = ("rust_core", "c11_ffi", "scripts", "results", "docs", "assets")
EXCLUDED = {"results/SHA256SUMS"}
INTERNAL = re.compile(
    r"\btrack\s+[abcd]\b|\bfinalists?\b|\bchampions?\b|showdown|tournament|"
    r"red[- ]team|pc chair|p3_cand_|/users/mac/|\buniversity\b|\bprofessors?\b",
    re.IGNORECASE,
)


def digest(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def inventory():
    paths = list(ROOT.glob("Cargo.*")) + [ROOT/name for name in (".gitignore", "LICENSE", "README.md", "README.zh-CN.md")]
    if (ROOT/"rust-toolchain.toml").exists():
        paths.append(ROOT/"rust-toolchain.toml")
    for folder in DIRS:
        paths.extend(path for path in (ROOT/folder).rglob("*") if path.is_file()
                     and "__pycache__" not in path.parts and not path.name.startswith("."))
    return sorted(p.relative_to(ROOT).as_posix() for p in paths
                  if p.relative_to(ROOT).as_posix() not in EXCLUDED)


def freeze():
    content = "".join(f"{digest(ROOT/name)}  {name}\n" for name in inventory())
    with MANIFEST.open("x") as stream:
        stream.write(content)


def verify_manifest():
    lines = MANIFEST.read_text().splitlines()
    names = []
    for line in lines:
        match = re.fullmatch(r"([0-9a-f]{64})  (.+)", line)
        assert match, line
        expected, name = match.groups()
        path = ROOT/name
        assert "." not in Path(name).parts and ".." not in Path(name).parts
        assert not Path(name).is_absolute() and path.is_file() and not path.is_symlink(), name
        assert digest(path) == expected, f"SHA-256 mismatch for {name}"
        names.append(name)
    assert names == inventory(), "release inventory differs from SHA256SUMS"
    print(f"SHA256SUMS verified for {len(names)} source and evidence files")


def headings(path):
    anchors, duplicates = set(), {}
    for text in re.findall(r"(?m)^#{1,6}\s+(.+?)\s*$", path.read_text()):
        anchor = re.sub(r"[^\w\- ]", "", text.lower()).replace(" ", "-")
        count = duplicates.get(anchor, 0)
        duplicates[anchor] = count + 1
        anchors.add(anchor if not count else f"{anchor}-{count}")
    anchors.update(re.findall(r'<(?:a|h\d)[^>]+id="([^"]+)"', path.read_text()))
    return anchors


def verify_public():
    public = [ROOT/"README.md", ROOT/"README.zh-CN.md", *(ROOT/"docs").rglob("*"), *(ROOT/"assets").rglob("*")]
    for path in public:
        if path.is_file():
            assert not INTERNAL.search(path.relative_to(ROOT).as_posix()), path
            if path.suffix in (".md", ".svg"):
                assert not INTERNAL.search(path.read_text()), path
    docs = [p for p in public if p.suffix == ".md"] + list((ROOT/"results").glob("*.md"))
    checked = 0
    for path in docs:
        text = re.sub(r"(?ms)^\s*```.*?^```[^\n]*", "", path.read_text())
        links = re.findall(r"\]\(<?([^\s)>]+)>?(?:\s+[\"'][^)]*[\"'])?\)", text)
        links += re.findall(r"(?m)^\s*\[[^\]]+\]:\s*<?([^\s>]+)>?", text)
        for link in links:
            parts = urlsplit(link)
            if parts.scheme or parts.netloc:
                continue
            dest = path.parent/unquote(parts.path) if parts.path else path
            assert dest.resolve().is_relative_to(ROOT), (path, link)
            assert dest.exists(), (path, link)
            if parts.fragment and dest.suffix == ".md":
                assert unquote(parts.fragment) in headings(dest), (path, link)
            checked += 1
    print(f"{checked} local Markdown links resolved and public prose scan passed")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--freeze", action="store_true", help="create a new checksum inventory once")
    parser.add_argument("--public-only", action="store_true")
    args = parser.parse_args()
    if args.freeze:
        freeze()
    if not args.public_only:
        verify_manifest()
    verify_public()


if __name__ == "__main__":
    main()
