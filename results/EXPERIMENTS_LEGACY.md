# Offline benchmark

At a 64-byte MTU and 30% independent loss, PQ-Slipstream completed 217/256 handshakes. WholeFlight-PQ completed 0/256. Compared with Slipstream-NoFEC, PQ-Slipstream's mean failure-scored completion time changed by -1.486 s. The paired 95% bootstrap interval was [-2.229, -0.736] s and the Holm-adjusted sign-test p-value was 1.15e-06.

## Experiments and outputs

Run `python3 scripts/run_experiments.py` from the repository root with Python 3.10 or newer. The default seed is 20261202. The script records all 49,152 trial outcomes and runs deterministic checks for MTU accounting, XOR recovery, lost acknowledgements, partial-flight retention, challenge tiers and statistical calculations. Optional arguments include `--trials`, `--bootstrap`, `--seed`, `--out` and `--assets`.

| File | Contents |
|---|---|
| [handshake_trials.csv.gz](handshake_trials.csv.gz) | Each paired trial, success flag, terminal stage, simulated elapsed and failure-scored time, transmitted bytes, packets and repeated rounds |
| [handshake_summary.csv](handshake_summary.csv) | Each design and condition, completion counts, stage failures, mean scored time, successful-only latency quantiles and unconditional wire totals |
| [paired_comparisons.csv](paired_comparisons.csv) | All 168 paired effects on mean scored time, pointwise intervals, exact sign tests and family-wise adjustments |
| [dos_load.csv](dos_load.csv) | Ingress, responses, state and selected verification operations over 10,000 abstract events per row |
| [telemetry.csv](telemetry.csv) | Epoch changes, receipts and wire bytes for a lossless 256-record transfer |
| [parameters.json](parameters.json) | Machine-readable link and measurement parameters |
| [link_conformance.csv](link_conformance.csv) | Independent compiled-driver results for 231 PQ-Slipstream traces across the three MTUs |
| [Latency figure](../assets/handshake_latency.svg) · [Admission figure](../assets/admission_load.svg) | Vector figures generated from the same results |

## Compiled endpoint conformance

Run `python3 scripts/check_link_driver.py --out results/link_conformance.csv` to drive the Rust endpoints with the same directional loss tapes as the simulator. The check covers the first eight default-seed traces of each link condition plus 13 fixed schedules per MTU. The schedules include lost control feedback, parity recovery, selective retransmission and retry exhaustion in every stage. Both sides authenticate actual packets, and every completed session verifies a sealed application record outside the handshake accounting. The audit compares terminal stage, directional packet counts, total wire bytes and retransmission rounds. This comparison exercises PQ-Slipstream. The seven comparators are simulator policies.

## Loss and timing model

The MTU is the datagram budget after any outer link headers. Each of 64, 128 and 256 bytes is tested at IID erasure probabilities of 0%, 5%, 10%, 15%, 20%, 25% and 30%, plus a two-state Gilbert–Elliott condition. Each direction has an independent packet-clock chain initialized in stationarity. The probabilities of changing state after each transmission are 0.05 from good to bad and 0.20 from bad to good. Erasure probabilities in those states are 0.02 and 0.80, respectively. Stationary mean erasure is 17.6%. Idle intervals freeze the chain. Trials are independent. All designs in a trial see the same directional packet-ordinal tapes. Their different schedules can consume different portions of those tapes.

Each successful request/response round costs a 100 ms propagation RTT plus 8 bits of serialization per byte at 38,400 bit/s. A round without delivered feedback costs 300 ms plus airtime. All datagrams sent, including erased frames and retransmissions, count toward traffic. Each stage has six attempts. A failed handshake contributes 20 s to the primary completion-time score, even when the implementation could abandon it earlier. The script checks that every simulated termination precedes that reporting horizon. A different failure penalty can be applied to the raw data. Successful-only medians and p95s exclude failures and appear blank when no trial completed. There is no Internet transport, crypto execution time, CPU contention, outer framing, energy or device measurement in this link model.

New legitimate handshakes start at the beginning of a 60 s cookie bucket at low load with zero puzzle bits. The successful guard exchanges consume 64+41 and 61+36 bytes. OFFER and REPLY carry 832 and 816 bytes respectively, then FINISH/DONE consumes 36+36 bytes. Each fragment costs 37 framing bytes. One 40-byte aggregate bitmap is returned per nonempty selective burst. The first burst of each FEC-enabled flight includes one full-MTU XOR packet. The receiver retains data and parity, recovering one missing data fragment when possible. A partial ACK requests missing data. A missing ACK repeats the current data set. Every profile caches completed flights to permit idempotent re-acknowledgement.

## Comparator definitions

These are executable policy variants in the same simulator. Names identify these definitions rather than existing standardized deployments.

| Design | Distinguishing behavior |
|---|---|
| PQ-Slipstream | Guard, both hybrid bodies, selective retransmission and one parity frame per body |
| WholeFlight-PQ | Direct hybrid start, full-burst retry, partial data discarded, feedback only on completion, no parity |
| RetainFrag-PQ | Direct hybrid start, full-burst retry, partial data retained, feedback only on completion, no parity |
| Classical-X25519 | Same guarded selective FEC pipeline, 32-byte offer and 48-byte reply containing the public key and server confirmation, classical key agreement |
| PQ-NoCookie-Stateful | Direct first fragment claims a receiver slot before its MAC check. Both hybrid bodies use selective feedback and parity |
| Slipstream-NoFEC | Same guarded hybrid pipeline with parity omitted. Retransmission remains selective |
| Slipstream-NoRatchet | Same handshake byte for byte, with one traffic-key epoch throughout the telemetry workload |
| Naive-MAC-Only | One 36-byte PSK-authenticated request and one 36-byte response. It offers request authentication and omits traffic secrecy and ephemeral key agreement |

The direct hybrid variants model pre-provisioned fragment authentication and equal framing costs. Direct-start policies elide both guard round trips. They differ from guarded policies in several respects. The NoFEC comparison isolates parity and the NoRatchet comparison isolates epoch changes.

## Statistical interpretation

The primary contrast is PQ-Slipstream minus each comparator at the same MTU and channel. Negative milliseconds favor PQ-Slipstream. Each cell uses 256 independent paired trials. For its mean effect, 2,000 nonparametric paired bootstrap samples resample trial IDs with replacement. The table reports 2.5th and 97.5th percentiles. Identical differences have zero-width intervals. The intervals are pointwise. Exact two-sided sign tests use the conditional binomial distribution among non-ties. They test directional symmetry of paired outcomes. Their null and the mean-effect interval can give different answers. Holm adjustment spans all 168 tests together at family-wise level 0.05. Wire costs and successful-only quantiles are descriptive. Degenerate zero-loss results describe deterministic scheduling in this model.

## Burst-loss outcomes

Cells show completion percentage and mean failure-scored time.

| Design | 64 B | 128 B | 256 B |
|---|---:|---:|---:|
| PQ-Slipstream | 86.7% / 4.89 s | 84.0% / 4.89 s | 88.7% / 3.80 s |
| WholeFlight-PQ | 16.8% / 17.41 s | 82.8% / 5.32 s | 94.1% / 2.68 s |
| RetainFrag-PQ | 92.6% / 4.78 s | 91.4% / 3.58 s | 95.3% / 2.42 s |
| Classical-X25519 | 86.7% / 3.77 s | 84.0% / 4.31 s | 87.1% / 3.66 s |
| PQ-NoCookie-Stateful | 93.8% / 3.28 s | 91.4% / 3.14 s | 90.6% / 3.13 s |
| Slipstream-NoFEC | 84.8% / 5.24 s | 79.3% / 5.74 s | 88.7% / 3.75 s |
| Slipstream-NoRatchet | 86.7% / 4.89 s | 84.0% / 4.89 s | 88.7% / 3.80 s |
| Naive-MAC-Only | 96.5% / 0.98 s | 92.6% / 1.80 s | 95.7% / 1.15 s |

PQ-Slipstream cells below 95% empirical completion were 64 B / IID-25 (93.0%), 64 B / IID-30 (84.8%), 64 B / GE (86.7%), 128 B / IID-30 (94.5%), 128 B / GE (84.0%), 256 B / IID-30 (93.4%), 256 B / GE (88.7%). This threshold describes the finite experiment. Long erasure runs, a lost final acknowledgement and retry exhaustion at any intermediate stage can defeat the handshake. One XOR packet handles only one missing fragment without retransmission. At zero loss it always adds two full-MTU packets. Against lighter security services or direct starts the guard and the larger hybrid keys carry a latency and traffic cost.

## Admission and epoch experiments

The admission fixture represents 10 seconds at 1,000 input events/s with one server slot, a 1 s challenge bucket and 1 s expiry for an occupied incomplete slot. Expiry and arrival rate are caller-selected assumptions. All packets use the reference MTU of 64 B. Types, validity and counters are modeled as local values. Only selected operation counts are recorded, so the table gives neither total instructions nor wall-clock throughput.

- **Spoofed starts.** Each guarded design receives 10,000 syntactically valid 64-byte HELLOs, emits 410,000 response bytes and takes zero pre-authentication slots. Each bucket assigns difficulty 0, 4, 8 and 12 to successive arrivals at cutoffs 32, 128 and 512. The expected solve-work column counts hashes if all issued challenges were solved, with zero cost at difficulty zero. Spoofed sources perform no such solves. Direct hybrid profiles receive 10,000 invalid-MAC native first fragments. Each briefly occupies a slot before MAC rejection and immediate release. The MAC-only design validates each native 36-byte request before issuing a response. These are protocol-native workloads with different ingress and reply semantics.
- **Forged OPEN.** In a separate 10,000-event case, guarded profiles receive current-bucket, syntactically valid OPEN messages with invalid cookies. Each incurs one cookie MAC check with zero response bytes, PQ operations or admissions.
- **Credentialed partial sessions.** Fresh valid clients in guarded profiles each send HELLO and a valid OPEN, then stop. Direct clients send only a valid first fragment and stop. The one-slot endpoint can accept ten partial sessions in ten seconds. Valid credentials can thus occupy a guarded endpoint and it can still spend work verifying valid OPEN messages before returning busy. The direct baseline cheaply rejects new claims when occupied. MAC-only valid requests complete immediately without reserving a half-open handshake. These rows use 5,000 guarded versus 10,000 direct attempts at equal input packet count.
- **Epoch cost.** A lossless sender emits 256 application records of 24 bytes, advancing before records 65, 129 and 193. Each record adds 29 bytes and each advancement elicits one authenticated 21-byte receipt. The ratcheted sender transmits 13,631 bytes against 13,568 without rotation. The exposure span by key falls from 256 to 64 records in this schedule. The calculation excludes CPU cycles and assumes prompt receipts. Lost receipts postpone the next advance. A one-way symmetric chain provides no recovery from a current-key compromise without fresh key material.

The per-input anti-amplification property 41/64 holds for unauthenticated HELLO only. Repeated requests can still consume bandwidth and cookie MAC work. A lost or expired cookie can delay legitimate traffic. The credentialed fixture grants valid solutions and credentials as inputs. It does not estimate real puzzle time, a public-network attack rate, or on-device memory in bytes.
