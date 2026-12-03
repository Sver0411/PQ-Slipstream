# Primitive conformance and timing evidence

The Rust core contains the cryptographic implementations. They use stack arrays, caller-owned slices and safe Rust. The host-side tests link OpenSSL only in a separate C process.

## Conformance

Run the Rust vectors and OpenSSL cross-check from the repository root.

```sh
cargo test -p pq-slipstream --lib primitives::
scripts/primitives_interop.sh
```

- SHA-256 covers empty, single-block, two-block-padding and million-byte vectors. Split updates exercise the transcript hashing path. [NIST hash example values](https://csrc.nist.gov/projects/cryptographic-standards-and-guidelines/example-values)
- HMAC-SHA-256 includes short and long keys. HKDF verifies the pseudorandom key and 42 output bytes across a block boundary. Boundary tests exercise zero output, the 255-block maximum and rejection before writes. [RFC 4231 §4](https://www.rfc-editor.org/rfc/rfc4231#section-4), [RFC 5869 Appendix A](https://www.rfc-editor.org/rfc/rfc5869#appendix-A)
- X25519 checks both public keys and both directions of the published agreement, masked high bits, a noncanonical encoding and low-order rejection by the agreement interface. [RFC 7748 §§5–6](https://www.rfc-editor.org/rfc/rfc7748#section-5)
- IETF ChaCha20-Poly1305 checks the published ciphertext and detached tag, authenticated decryption, every position of a corrupted tag, AAD substitution and ciphertext preservation on rejection. [RFC 8439 §2.8.2](https://www.rfc-editor.org/rfc/rfc8439#section-2.8.2)

The independent oracle reads 16 binary records produced by Rust. Message lengths include 0, 15–17, 55–56, 63–65 and 1024 bytes. AAD lengths vary independently within the test set. OpenSSL computes SHA-256, HMAC, HKDF, the X25519 public key and shared secret, and AEAD ciphertext and tag. All fields matched with OpenSSL 3.6.3. The script needs a C compiler and OpenSSL development headers. For a nonstandard installation set `OPENSSL_PREFIX`.

## Host timing audit

```sh
cargo run --release -p pq-slipstream --example primitives_timing -- 5000 /tmp/pqs_timing_raw.csv > /tmp/pqs_timing.csv
```

The saved run used rustc 1.98.0, LLVM 22.1.8, the workspace release profile and aarch64-apple-darwin on macOS 15.7.7. Each probe discards 128 warm-up pairs and measures both classes 5,000 times. A reproducible xorshift test generator with seed `0xeace202612021731` randomizes class order within each pair. Inputs are prepared before the timer starts. The output reports elapsed nanoseconds divided by batch size. Each batch, including all wall-clock outliers, contributes one observation. The raw CSV records the pair, actual measurement order, class, batch size and elapsed nanoseconds. Order is recoverable from row position.

Welch’s statistic is the difference of the two class means divided by the square root of the sum of their variance estimates divided by the respective sample counts. The preselected flag is |t| ≥ 4.5. The command exits with an error if a measured primitive crosses it, the deliberately leaky control misses it or a statistic is undefined.

| Probe | Class 0 / class 1 |
| --- | --- |
| Early-exit positive control | First / last differing byte in 512 |
| Full-length comparison | First / last differing byte in 512 |
| HMAC-SHA-256 | Fixed / random 32-byte key |
| X25519 public key | Fixed / random scalar |
| ChaCha20-Poly1305 seal | Fixed / random key, fixed AAD and message |
| ML-KEM-512 decapsulation | Valid / byte-zero corruption |
| ML-KEM-512 decapsulation | First / last byte corrupt, both invalid |

The release audit independently recomputes the seven statistics from the 70,000 raw batch timings. The archived summary gives each signed t value, class mean and threshold decision for the recorded build. [Recorded statistics](../results/primitives_timing.csv)

The two decapsulation probes use a fixed decapsulation key and a pool of 32 independently encapsulated ciphertexts. Both classes derive a shared secret through the full decapsulation API. The X25519 ladder uses 255 steps and masked swaps. Poly1305 and the curve arithmetic normalize with fixed carry passes. Equal-length comparisons accumulate all byte differences, and AEAD open authenticates the ciphertext before writing plaintext.

The host detected the positive control. All six implementation probes fell below the threshold in this run. The result applies to these input classes, the compiled host build and this sample size. CPU scheduling and frequency changes affect the measured variance. Other microarchitectures, compiler transformations, higher-order leakage, embedded power and electromagnetic leakage require separate evaluation. [Timing summary](../results/primitives_timing.csv), [raw observations](../results/primitives_timing_raw.csv.gz)
