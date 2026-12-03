# ML-KEM-512 implementation and validation

The Rust core implements the FIPS 203 ML-KEM-512 internal key generation, encapsulation and decapsulation algorithms with the FIPS 202 hash and XOF functions. The caller supplies two independent uniform 32-byte key-generation seeds and a fresh uniform 32-byte encapsulation message. Public keys occupy 800 bytes, expanded private keys 1,632 bytes, ciphertexts 768 bytes and shared secrets 32 bytes. [FIPS 203](https://nvlpubs.nist.gov/nistpubs/FIPS/NIST.FIPS.203.pdf)

The NTT operates in place on 256 unsigned 16-bit coefficients. SHAKE emits each public matrix entry directly into its quadratic products, so the implementation never allocates a 2×2 matrix. At most a two-polynomial secret vector and one accumulator are live within encryption. Decapsulation regenerates the ciphertext one byte at a time and folds all byte differences into one mask. The implementation clears explicit secret polynomial arrays, sponge lanes, seeds and shared-key candidates using safe Rust and an optimization barrier. Physical erasure of compiler-generated copies and register spills has not been established. [Implementation](../rust_core/src/mlkem.rs)

## Known-answer tests

The offline release test reads binary fixtures containing the exact NIST ACVP input and expected output fields. The Rust suite compares the full serialized keys, ciphertext and shared secrets. Group 4 case 76 exercises implicit rejection and case 77 exercises successful decapsulation. The fallback secret also has a separate check against SHAKE256(z || ciphertext). [Test source and field offsets](../rust_core/src/mlkem_tests.rs)

| NIST FIPS203 vector set | Group / case | Fixture field order |
|---|---|---|
| keyGen | 1 / 1 | d, z, ek, dk |
| encapDecap, encapsulation | 1 / 1 | ek, m, c, k |
| encapDecap, decapsulation | 4 / 76 and 77 | dk, c, k |

The ACVP sample files were retrieved on 2026-12-02. The fixture directory contains the decoded bytes from the corresponding prompt.json and expectedResults.json files. [NIST keyGen vectors](https://github.com/usnistgov/ACVP-Server/tree/master/gen-val/json-files/ML-KEM-keyGen-FIPS203) · [NIST encapDecap vectors](https://github.com/usnistgov/ACVP-Server/tree/master/gen-val/json-files/ML-KEM-encapDecap-FIPS203)

From the repository root, run

```sh
cargo test --offline -p pq-slipstream --lib --release mlkem::tests
python3 scripts/mlkem_interop.py
```

The second command requires an OpenSSL installation that supports ML-KEM and its deterministic test inputs. OpenSSL 3.6.3 matched twelve release Rust cases for both serialized keys, the full ciphertext, both directions of shared-secret derivation, and implicit rejection after corruption. Both commands ran after the explicit-buffer clearing changes. This is interoperability evidence for a research implementation. Formal module validation and target-specific side-channel testing remain open. [OpenSSL test driver](../scripts/mlkem_interop.py) · [OpenSSL KEM test parameter](https://docs.openssl.org/3.6/man7/EVP_KEM-ML-KEM/)

## Materialized matrix comparison

Run the paired release builds, KATs and C handshake measurements with

```sh
scripts/matrix_stack.sh
```

The opt-in `materialized-matrix` benchmark expands all four public NTT polynomials into a 2×2 array of 256 unsigned 16-bit coefficients, then reads the 2,048-byte array for the dot products. Both variants use the same SHAKE coefficient order, modular multiplication, ciphertext packing, and implicit rejection. Independent Cargo target directories keep the two builds separate. [Benchmark script](../scripts/matrix_stack.sh) · [Matrix generation and multiplication](../rust_core/src/mlkem.rs)

| Host full-exchange stack high-water | MTU 64 | MTU 128 | MTU 256 |
|---|---:|---:|---:|
| Streamed matrix, default | 3,584 B | 3,584 B | 3,584 B |
| Materialized matrix | 5,592 B | 5,592 B | 5,592 B |
| Reduction | 2,008 B | 2,008 B | 2,008 B |

On Darwin arm64, the streamed variant used 35.9% less stack for the largest observed complete C exchange. Each cell is the maximum across 16 seeded runs on a prefilled alternate stack. Both builds passed all release ML-KEM tests and completed every exchange, including key confirmation, a ratchet and authenticated traffic. Caller-owned FFI state and packet buffers occupied static storage in both measurements. Compiler register allocation and frame layout also contribute to the observed delta. [Host measurements](../results/matrix_stack.txt) · [C harness](../c11_ffi/harness.c)

## Cortex-M0 stack evidence

With the thumbv6m-none-eabi Rust target installed, run

```sh
python3 scripts/thumb_stack.py
```

The probe compiles the full protocol library at release optimization level 3, sums ARM saved-register and stack-padding directives for each frame, and follows direct calls among the emitted functions. The stored ML-KEM application-frame subtotals are 2,632 bytes for key generation, 2,672 for encapsulation and 2,920 for decapsulation. The deepest recorded endpoint path is 3,240 bytes in client reply processing. External helper routines, C wrappers, caller-owned buffers, interrupt handlers, and device startup stack are outside these figures. [Probe](../scripts/thumb_stack.py) · [Measured paths, individual frames and unresolved calls](../results/thumb_stack.json)

The installed Rust toolchain lacked the target component and the package host was unreachable. For the recorded run, rustc 1.98.0 emitted actual Thumb-1 assembly using a temporary target core rebuilt from its matching bundled rustdoc sources. The reconstruction omitted the unused unstable core I/O module, supplied empty documentation includes, and used metadata-only compiler builtins. No firmware was linked or executed on a microcontroller. The probe defaults to the installed standard target for independent reproduction.
