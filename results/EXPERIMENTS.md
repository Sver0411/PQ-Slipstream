# Experiment results

| Measurement | Result |
|---|---|
| Timely handshake, 64 B datagrams | **127/128 vs 56/128** by slot 192 with 30% independent loss and a 72-slot partial-feedback blackout |
| Handshake traffic | **56.81 fewer packets per attempt**, paired 95% interval [53.59, 60.05], across the full 256-slot budget |
| Sleeping devices | **95.30% fewer wire bytes per scheduled wake**, with 1,526/1,536 timely receipts for compact resumption and 1,534/1,536 for a fresh handshake on each wake |
| C11 memory | **3,632 B** observed streaming stack high-water and **40 B** resident Guard with no per-peer state before admission |
| Pre-admission reply cost | **0.64×** protocol-byte amplification during the background HELLO cohort |
| Linked allocation gate | **0 heap allocations** on the exercised ranked C11 paths, with the linked positive control detected |
| Host timing gate | **0 production timing crossings** across 87 prespecified raw checks, with the leaky control detected |

The ranked Rust and linked C11 drivers agree on **27,648** attempts. A fingerprint covers length-prefixed bytes, direction, and transmission slot. The check also compares terminal stage, control attempts, directional packet counts, repairs, and idle slots.

## 64 B handshake results

Completion is counted when the client validates DONE. Packets, slots and protocol bytes are means over all attempts through the 256-slot budget. A slot can be idle or carry one datagram. The 192-slot deadline is evaluated on those same runs.

| Channel | Policy | By slot 192 | By slot 256 | Packets/attempt | Slots/attempt | Bytes/attempt |
|---|---|---:|---:|---:|---:|---:|
| 30% independent loss | retained | 125/128 | 125/128 | 125.23 | 128.23 | 7,339.64 |
| 30% independent loss | xor | 127/128 | 127/128 | 125.87 | 129.54 | 7,357.06 |
| 30% independent loss | fixed | 126/128 | 126/128 | 123.82 | 127.01 | 7,239.80 |
| 30% independent loss | rateless | 123/128 | 123/128 | 129.65 | 132.46 | 7,633.18 |
| Long bursts | retained | 84/128 | 91/128 | 106.56 | 111.73 | 6,289.97 |
| Long bursts | xor | 83/128 | 89/128 | 104.15 | 109.92 | 6,115.75 |
| Long bursts | fixed | 87/128 | 93/128 | 105.64 | 110.84 | 6,232.29 |
| Long bursts | rateless | 84/128 | 91/128 | 106.13 | 110.70 | 6,275.78 |
| 30% loss + bitmap blackout | retained | 56/128 | 126/128 | 190.55 | 193.69 | 11,321.58 |
| 30% loss + bitmap blackout | xor | 103/128 | 127/128 | 176.66 | 180.34 | 10,460.96 |
| 30% loss + bitmap blackout | fixed | 108/128 | 124/128 | 173.60 | 176.71 | 10,291.95 |
| 30% loss + bitmap blackout | rateless | 127/128 | 127/128 | 133.73 | 136.16 | 7,921.39 |
| Long bursts + bitmap blackout | retained | 60/128 | 91/128 | 138.99 | 143.95 | 8,294.85 |
| Long bursts + bitmap blackout | xor | 69/128 | 93/128 | 135.39 | 140.81 | 8,056.30 |
| Long bursts + bitmap blackout | fixed | 61/128 | 79/128 | 128.34 | 133.62 | 7,617.93 |
| Long bursts + bitmap blackout | rateless | 85/128 | 90/128 | 113.12 | 117.16 | 6,724.74 |
| 30% loss + all feedback blackout | retained | 54/128 | 126/128 | 191.81 | 194.93 | 11,398.12 |
| 30% loss + all feedback blackout | xor | 103/128 | 127/128 | 177.16 | 180.77 | 10,494.33 |
| 30% loss + all feedback blackout | fixed | 103/128 | 125/128 | 177.34 | 180.55 | 10,510.40 |
| 30% loss + all feedback blackout | rateless | 100/128 | 126/128 | 180.90 | 183.42 | 10,790.33 |
| Reverse outage | retained | 0/128 | 0/128 | 16.00 | 16.00 | 840.00 |
| Reverse outage | xor | 0/128 | 0/128 | 16.00 | 16.00 | 840.00 |
| Reverse outage | fixed | 0/128 | 0/128 | 16.00 | 16.00 | 840.00 |
| Reverse outage | rateless | 0/128 | 0/128 | 16.00 | 16.00 | 840.00 |
| DONE outage | retained | 0/128 | 0/128 | 92.00 | 92.00 | 5,104.00 |
| DONE outage | xor | 0/128 | 0/128 | 92.00 | 92.00 | 5,104.00 |
| DONE outage | fixed | 0/128 | 0/128 | 92.00 | 92.00 | 5,104.00 |
| DONE outage | rateless | 0/128 | 0/128 | 92.00 | 92.00 | 5,104.00 |

[Full loss grid](ranked_summary.csv) · [Paired differences](ranked_inference.csv) · [Raw Rust/C11 conformance rows](ranked_link.csv.gz) · [Frozen design](ranked_design.json)

## Sleep–wake and storage

At 128 B MTU with 10% independent loss, compact resumption sent 158.98 protocol B per scheduled wake and fresh retained bootstrap sent 3,383.69 B. Compact encoding sends one 12 B measurement in a 29 B report and a 17 B receipt. The arms have different key lifetimes and bootstrap schedules.

[Wake summary](wake_summary.csv) · [Raw wake trajectories](wake_trials.csv.gz) · [Journal and sink publication](lease_crash.csv)

## Host and target builds

The matched materialized C11 build used 5,784 B of observed host stack. Per-role initialization, exchange and rejection watermarks are in the build log.

[C11 watermarks](matrix_stack.txt) · [Timing capture](timing-release/checkpoints.json) · [STM32F072RB](cortex_m0.json) · [ESP32-C3](esp32c3.json) · [Release checksums](SHA256SUMS)
