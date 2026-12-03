#!/usr/bin/env python3
"""Compare release Rust ML-KEM-512 against the independent OpenSSL 3.5+ CLI."""
import hashlib
import subprocess
import tempfile
from pathlib import Path

from openssl_local import locate, preflight

ROOT = Path(__file__).resolve().parents[1]
CASES = 12
RECORD_BYTES = 800 + 1632 + 768 + 32 + 32


def check(case, field, actual, expected):
    if actual != expected:
        raise ValueError(f"ML-KEM-512 case {case}, {field} mismatch")


def openssl_key_fields(binary, directory):
    text = subprocess.check_output(
        [binary, "pkey", "-in", "key.pem", "-text", "-noout"], cwd=directory, text=True)
    fields = {}
    for line in text.splitlines():
        if line.startswith(" "):
            fields[name].extend(bytes.fromhex(line.replace(":", "")))
        else:
            name = line.rstrip(":")
            fields[name] = bytearray()
    return fields


def main():
    binary, _, version = locate()
    preflight()
    # All entropy and key material written here is deterministic public test data.
    coins = hashlib.shake_256(b"PQ-Slipstream FIPS 203 independent OpenSSL test").digest(96 * CASES)
    rows = subprocess.check_output(
        ["cargo", "run", "--offline", "--locked", "--quiet", "--release", "-p", "pq-slipstream",
         "--example", "mlkem_interop"], input=coins, cwd=ROOT)
    check(0, "output length", len(rows), RECORD_BYTES * CASES)
    with tempfile.TemporaryDirectory() as temp:
        work = Path(temp)

        def openssl(*arguments):
            return subprocess.check_output([binary, *arguments], cwd=work)

        for case in range(CASES):
            seed = coins[case * 96:(case + 1) * 96]
            row = rows[case * RECORD_BYTES:(case + 1) * RECORD_BYTES]
            ek, dk = row[:800], row[800:2432]
            ct, ss, rejected = row[2432:3200], row[3200:3232], row[3232:]
            openssl("genpkey", "-algorithm", "ML-KEM-512", "-pkeyopt",
                    "hexseed:" + seed[:64].hex(), "-out", "key.pem")
            fields = openssl_key_fields(binary, work)
            check(case, "encapsulation key", fields["ek"], ek)
            check(case, "expanded decapsulation key", fields["dk"], dk)
            ciphertext = openssl("pkeyutl", "-encap", "-inkey", "key.pem", "-pkeyopt",
                                 "hexikme:" + seed[64:].hex(), "-secret", "ss")
            check(case, "ciphertext", ciphertext, ct)
            check(case, "encapsulation secret", (work / "ss").read_bytes(), ss)
            for data, expected in ((ct, ss), (bytes([ct[0] ^ 1]) + ct[1:], rejected)):
                (work / "ct").write_bytes(data)
                actual = openssl("pkeyutl", "-decap", "-inkey", "key.pem", "-in", "ct")
                check(case, "decapsulation secret", actual, expected)
    print(f"{CASES} ML-KEM-512 cases passed, including implicit rejection. {version}")


if __name__ == "__main__":
    main()
