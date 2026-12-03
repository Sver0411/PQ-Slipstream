# PQ-Slipstream

**English** | [简体中文](README.zh-CN.md)

[![64 B Handshake](https://img.shields.io/badge/64B%20Lossy%20Handshake-127%2F128%20vs.%2056%2F128-16a34a?style=flat-square)](#results)
[![Sleep-Wake Savings](https://img.shields.io/badge/Sleep--Wake%20Traffic--95.3%25%20Bytes-0284c7?style=flat-square)](#results)
[![C11 Stack](https://img.shields.io/badge/C11%20Stack-3%2C632%20B%20%C2%B7%200%20B%20Heap-b9770e?style=flat-square)](#results)
[![Audit](https://img.shields.io/badge/Offline%20Audit-33%2F33%20Checks%20Pass-6c3483?style=flat-square)](#reproduce)
[![License: MIT](https://img.shields.io/badge/License-MIT-475569?style=flat-square)](LICENSE)

> **Post-quantum security that actually fits on tiny, lossy IoT links.**  
> Built in allocation-free `no_std` Rust with a clean C11 interface for 64, 128, and 256 byte datagrams.

[How It Works](#how-it-works) · [Results](#results) · [Integration](#integration) · [Reproduce](#reproduce) · [Scope & Hardware Roadmap](#scope--hardware-roadmap)

---

## Why PQ-Slipstream Exists

Post-quantum handshakes send far more data than a tiny Wi-Fi, LoRa, or IoT packet can carry in one shot. Once you split a handshake into a dozen small fragments over a lossy link, dropping just a few pieces can trap a battery-powered device into repeating the handshake over and over again.

**PQ-Slipstream** fixes this in three simple ways:
1. **Verify before allocating memory:** A tiny **40-byte Guard** checks the sender and device key before the gateway gives up any session slot, stopping spoofed floods from draining memory or amplifying traffic (`0.64×`).
2. **Recover lost pieces without waiting for every ACK:** Instead of blindly re-sending whole flights, the sender mixes in authenticated repair packets so the receiver can rebuild missing fragments even when feedback packets go dark.
3. **Skip repeating the handshake on every wake-up:** After one confirmed hybrid handshake (`X25519 + ML-KEM-512`), an encrypted crash-safe journal lets a sleeping sensor wake up and send up to **32 protected reports** without starting over.

---

## How It Works

```mermaid
flowchart LR
    A["IoT Device<br/>(64 / 128 / 256 B Datagrams)"] -->|"1. HELLO / OPEN"| B["40 B Stateless Guard<br/>(Verify Source & PSK First)"]
    B -->|"2. Admitted Slot"| C["Hybrid PQ Handshake<br/>(X25519 + ML-KEM-512)"]
    C -->|"3. Systematic + Repair Packets<br/>(Rebuild Lost Fragments)"| D["Confirmed Encrypted Channel<br/>(ChaCha20-Poly1305)"]
    D -->|"4. Encrypted Journal"| E["32-Wake Sleep Lease<br/>(95.3% Fewer Wake Bytes)"]
```

![Post-quantum handshake success and traffic cost under 72-slot feedback blackout](assets/fig_blackout_handshake.png)

---

## Results

<!-- RESULTS:BEGIN -->

| Measurement | Result |
|---|---|
| Timely handshake, 64 B datagrams | **127/128 vs 56/128** by slot 192 with 30% independent loss and a 72-slot partial-feedback blackout |
| Handshake traffic | **56.81 fewer packets per attempt**, paired 95% interval [53.59, 60.05], across the full 256-slot budget |
| Sleeping devices | **95.30% fewer wire bytes per scheduled wake**, with 1,526/1,536 timely receipts for compact resumption and 1,534/1,536 for a fresh handshake on each wake |
| C11 memory | **3,632 B** observed streaming stack high-water and **40 B** resident Guard with no per-peer state before admission |
| Pre-admission reply cost | **0.64×** protocol-byte amplification during the background HELLO cohort |
| Linked allocation gate | **0 heap allocations** on the exercised ranked C11 paths, with the linked positive control detected |
| Host timing gate | **0 production timing crossings** across 87 prespecified raw checks, with the leaky control detected |

<!-- RESULTS:END -->

The blackout suppresses partial-rank feedback while allowing the distinct flight-completion frame through. The loss grid also covers loss of both kinds of feedback, asymmetric loss, burst loss, and a missing final confirmation. All policies share the same cryptography, directional clock, datagram sizes, and attempt budget. [Experiment results](results/EXPERIMENTS.md)

![Wire bytes and radio packets per scheduled wake across MTUs](assets/fig_sleep_wake_bytes.png)

![Zero-allocation embedded C11 stack and resident RAM footprint](assets/fig_c11_stack_memory.png)

---

## Integration

1. **Provision credentials:** Give each device a high-entropy pre-shared key (PSK). Your transport adapter maps the peer address, supplies a trusted time bucket and fresh randomness, and schedules admitted peers.
2. **Complete the handshake:** Initialize the C11/Rust endpoints, retry `OPEN` until `READY`, stream systematic + repair fragments, exchange `OFFER_COMPLETE` / `TURN` / `TURN_ACK`, and retry `FINISH` until `DONE`.
3. **Send or sleep-resume:** Send encrypted telemetry right away, or convert the confirmed channel into a crash-safe 32-report lease backed by a protected rollback anchor and capsule key.

[Deployment and adapter contract](docs/DEPLOYMENT.md) · [C11 interface](c11_ffi/include/pq_slipstream.h) · [Protocol and security argument](docs/THEORY_AND_PROOFS.md)

---

## Reproduce

```sh
python3 scripts/audit_all.py
```

The offline audit uses Rust (with Clippy and rustfmt), Python 3.11+, a C11 compiler, LLVM objdump, and OpenSSL 3.5+ with development headers (auto-detected from Homebrew or the system; override with `OPENSSL_PREFIX`). `--record` writes a local receipt under `target/audit/`, and every run verifies the frozen source and evidence checksums in [results/SHA256SUMS](results/SHA256SUMS).

```sh
sh scripts/check_ffi.sh
python3 scripts/check_frontier.py
python3 scripts/embedded_cortex_m0.py
python3 scripts/embedded_esp32c3.py
```

---

## Scope & Hardware Roadmap

Host reproductions verify protocol behavior, 38 real process-death crash recoveries, zero-heap C11 execution, and 1,048,576 raw Welch timing observations. Cross-compiled **STM32F072RB (Cortex-M0)** and **ESP32-C3** firmware builds verify linked flash and RAM budgets. Planned next steps on physical boards include on-chip cycle counts, interrupt-aware stack high-water marks, live radio airtime/energy measurements, and hardware-anchor power-cut testing. [Build and timing scope](docs/TIMING_AND_TARGET.md)

---

## License & Research Stack

Released under the [MIT License](LICENSE).

`PQ-Slipstream` sits in **L3 · Secure & Lossy IoT Links** of a reproducible 4-layer AIoT & CPS systems stack:
- **L1 · Sensing:** [ShiftProof-CSI](https://github.com/Sver0411/ShiftProof-CSI) · [SensorTrust](https://github.com/Sver0411/SensorTrust)
- **L2 · Adaptive Observation:** [TAIS](https://github.com/Sver0411/TAIS) · [AdaptiveSense](https://github.com/Sver0411/AdaptiveSense)
- **L3 · Freshness, Security & Lossy Links:** [PQ-Slipstream](https://github.com/Sver0411/PQ-Slipstream) · [IoT-MPQUIC-Scheduler](https://github.com/Sver0411/IoT-MPQUIC-Scheduler) · [sqrtw-aoi-csit-artifacts](https://github.com/Sver0411/sqrtw-aoi-csit-artifacts) · [NetAdapt-IoT](https://github.com/Sver0411/NetAdapt-IoT) · [EventGuard-LoRa](https://github.com/Sver0411/EventGuard-LoRa)
- **L4 · Resilience & CPS Control:** [SafeAge-ROS2](https://github.com/Sver0411/SafeAge-ROS2) · [AgriTinyVision](https://github.com/Sver0411/AgriTinyVision) · [EdgeFaultLab](https://github.com/Sver0411/EdgeFaultLab) · [TinyEdgeBench](https://github.com/Sver0411/TinyEdgeBench)
