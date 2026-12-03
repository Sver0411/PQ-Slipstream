# PQ-Slipstream manuscript outline

## Problem and protocol

Small datagrams multiply the packet count of a post-quantum handshake. A receiver may still be missing handshake fragments after several transmissions, and the sender may have little recent feedback about which fragments arrived. PQ-Slipstream combines a bounded source-and-credential gate, authenticated repair, an explicit transfer of sending responsibility, and an optional compact lease for sensors that sleep between reports. [Protocol and security argument](THEORY_AND_PROOFS.md)

## Transport experiment

Use the coded C11 consumer as the primary implementation and its native Rust counterpart for parity. The comparison holds admission, X25519 and ML-KEM-512, datagram size, tag formats, control retry limits, and directional slot tapes fixed. Compare retained selective replay, one XOR row, four fixed repair rows, and feedback-sensitive rateless repair. A slot is an opportunity for one protocol datagram or an idle interval. The tight deadline counts authenticated DONE, and cost covers all attempts through the full budget. [Frozen design](../results/ranked_design.json) · [Compiled conformance](../results/ranked_link.csv.gz)

Report completion, packet counts, elapsed slots, protocol bytes, and bytes per timely result. Include normal feedback, partially and fully suppressed feedback, asymmetric loss, short and long bursts, permanent reverse outage, and missing DONE. [Generated results](../results/EXPERIMENTS.md)

## Inference and figures

The lead figure shows both regimes and their completion floor. At each deadline the empirical comparator hull comes from mixtures of the three baseline policies. The rational checker clips the comparator simplex against both floor constraints and reconstructs cost and feasibility directly from integer trial counts and byte totals. Separate paired mean comparisons use simultaneous Gaussian intervals across the prespecified comparisons. The row-wise bootstrap reselects the comparator and checks feasibility inside each draw. Report the number of jointly feasible draws with the conditional cost interval. The floor describes the empirical mixture and its sampled uncertainty. [Frontier figure](../assets/ranked_frontier.svg) · [Frontier inference](../results/ranked_frontier_inference.csv) · [Rational checker](../scripts/check_frontier.py)

Group the sleep–wake byte figure, host coded C11 stack figure, and firmware evidence with their units and measurement scope. Fresh bootstrap and lease resumption use different key lifetimes. The timing screen measures the identified host executable. [Wake figure](../assets/wake_bytes.svg) · [C11 stack figure](../assets/matrix_stack.svg) · [Timing and targets](TIMING_AND_TARGET.md)

## Physical validation

Use the same transport clock, radio links, and hardware budget across each implementation. Record airtime and energy, sleep current, physical cycle counts, interrupt-aware stack, and flash endurance. Cut power at slot and anchor writes on hardware with protected monotone storage. Test loaded ingress and fragmented traffic across independently scheduled peers. [Deployment contract](DEPLOYMENT.md)
