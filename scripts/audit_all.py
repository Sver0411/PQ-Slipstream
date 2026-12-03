#!/usr/bin/env python3
"""Run the complete offline host gate and preserve per-step diagnostics."""
import argparse
import csv
import gzip
import io
import json
import math
import os
from pathlib import Path
import platform
import re
import statistics
import subprocess
import sys
import tempfile
import time
import traceback
from xml.etree import ElementTree

from openssl_local import locate
from release_manifest import digest
from timing_evidence import PAIRS, analyze, sources_digest

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "target" / "audit"
RESULTS = ROOT / "results"
PYTHON = sys.executable


def raw_bytes(path):
    return gzip.decompress(path.read_bytes()) if path.suffix == ".gz" else path.read_bytes()


def equivalent(actual, saved):
    if raw_bytes(actual) != raw_bytes(saved):
        raise AssertionError(f"artifact differs from saved evidence: {saved.name}")


def verify_timing(summary, raw):
    classes = {}
    for row in csv.DictReader(io.StringIO(raw_bytes(raw).decode())):
        probe, pair, k = row["probe"], int(row["pair"]), int(row["class"])
        assert pair >= 0 and k in (0, 1)
        sample = classes.setdefault(probe, [{}, {}])[k]
        assert pair not in sample
        sample[pair] = int(row["total_ns"])/int(row["batch"])
    rows = list(csv.DictReader(summary.splitlines()))
    assert len(rows) == len(classes) == 7
    for row in rows:
        a, b = classes.pop(row["probe"])
        n = int(row["n_per_class"])
        assert n >= 5000 and set(a) == set(b) == set(range(n))
        var = (statistics.variance(a.values())+statistics.variance(b.values()))/n
        t = (statistics.mean(a.values())-statistics.mean(b.values()))/math.sqrt(var)
        assert math.isclose(t, float(row["welch_t"]), abs_tol=0.000051)
        control = row["probe"] == "leaky_early_exit_first_last"
        assert (abs(t) >= 4.5) == control
    return len(rows)


def main():
    if not __debug__ or os.environ.get("PYTHONOPTIMIZE"):
        raise RuntimeError("the audit requires Python assertions")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--record", action="store_true",
                        help="save a named local receipt after the audit passes")
    parser.add_argument("--host-only", action="store_true", help="skip hardware-target rebuilds")
    args = parser.parse_args()
    OUT.mkdir(exist_ok=True, parents=True)
    os.chdir(ROOT)
    report = {"host": platform.platform(), "python":platform.python_version(), "checks":[], "targets":{}}
    capture = Path(tempfile.mkdtemp(prefix="timing-", dir=OUT))
    env = dict(os.environ, CARGO_NET_OFFLINE="true")
    def step(name, cmd, *, display=True):
        print(f"[audit] {name}",flush=True)
        start = time.monotonic()
        run = subprocess.run(cmd, cwd=ROOT, env=env, capture_output=True, text=True)
        (OUT/(name+".log")).write_text(run.stdout+run.stderr)
        report["checks"].append({"name":name,"returncode":run.returncode,
                                 "status":"failed" if run.returncode else "passed",
                                 "seconds":round(time.monotonic()-start,3)})
        if run.returncode:
            print(run.stdout+run.stderr,file=sys.stderr)
            raise RuntimeError(f"{name} exited {run.returncode}")
        if display and run.stdout.strip():
            print(run.stdout.strip(), flush=True)
        return run.stdout
    def save(status):
        report["status"] = status
        (OUT/"report.json").write_text(json.dumps(report,indent=2)+"\n")
    try:
        step("release-checksums-and-public-links", [PYTHON, "scripts/release_manifest.py"])
        report.update(rustc=subprocess.check_output(["rustc", "-V"], text=True).strip(), openssl=locate()[2])
        meta = json.loads(step("dependency-graph", ["cargo","metadata","--offline","--locked","--format-version=1"],display=False))
        assert {p["name"] for p in meta["packages"]} == {"pq-slipstream","pq-slipstream-ffi"}
        assert all(p["source"] is None for p in meta["packages"])
        step("format",["cargo","fmt","--all","--","--check"])
        step("core-lints",["cargo","clippy","--offline","--locked","--release","-p","pq-slipstream","--all-targets","--","-D","warnings"])
        step("timing-lints",["cargo","clippy","--offline","--locked","--release","-p","pq-slipstream",
                              "--features","timing-probes","--example","primitives_timing","--","-D","warnings"])
        step("ffi-lints",["cargo","clippy","--offline","--locked","--release","-p","pq-slipstream-ffi","--lib","--","-D","warnings"])
        for profile, flags in (("debug",[]),("release",["--release"])):
            step(profile+"-tests",["cargo","test","--locked","--offline",*flags,"-p","pq-slipstream","--lib"])
        step("openssl-preflight",[PYTHON,"scripts/openssl_local.py"])
        step("openssl-primitives",["sh","scripts/primitives_interop.sh"])
        step("openssl-mlkem",[PYTHON,"scripts/mlkem_interop.py"])
        proof = step("reachability-and-bounds",[PYTHON,"scripts/verify_theorems.py","--out",str(OUT/"theorems.json")],display=False)
        equivalent(OUT/"theorems.json",RESULTS/"theorems.json")
        step("ranked-models",[PYTHON,"scripts/ranked_models.py","--out",str(OUT/"ranked_models.json")])
        equivalent(OUT/"ranked_models.json", RESULTS/"ranked_models.json")
        report["models"] = {k:v for k,v in json.loads(proof).items() if k in ("admission","transcript","fragments","handshake","traffic")}
        stack = step("ffi-and-matrix-stack",["sh","scripts/matrix_stack.sh"])
        report["stack"] = stack.strip().splitlines()
        variants = re.findall(r"MTU (?:64|128|256) complete C handshake stack watermark=(\d+) bytes",stack)
        assert len(variants) == 6 and max(map(int,variants[:3])) < 8192 and min(map(int,variants)) > 0
        assert max(map(int,variants[:3])) < max(map(int,variants[3:]))
        coded = re.findall(r"MTU (?:64|128|256) coded C handshake stack watermark=(\d+) bytes",stack)
        assert len(coded) == 6 and all(0 < int(n) < 8192 for n in coded)
        assert max(map(int,coded[:3])) < max(map(int,coded[3:]))
        assert stack.count("ranked C11 allocation gate: 0 allocations, positive control detected") == 2
        assert stack.count("ranked C11 endpoint refinement passed") == 2
        assert len(re.findall(r"stack watermark init=\d+ exchange=\d+ rejected=\d+", stack)) == 18
        cargo_target = Path(env.get("CARGO_TARGET_DIR", ROOT/"target")).resolve()
        step("ffi-production-archive", ["cargo","build","--locked","--offline","--release","-p","pq-slipstream-ffi"])
        step("allocator-imports", [PYTHON, "scripts/check_allocation.py", str(cargo_target/"release/libpq_slipstream_ffi.a")])
        cargo_example = ["cargo","run","--offline","--locked","--quiet","--release","-p","pq-slipstream","--example"]
        for name, example, evidence in (("multi-peer-guard","guard_service","ranked_guard.csv"),
                                         ("repair-spectrum","coding_spectrum","ranked_spectrum.csv"),
                                         ("retry-authentication-candidate","retry_evaluation","retry_evaluation.csv")):
            stdout = step(name,[*cargo_example,example],display=False)
            assert stdout == (RESULTS/evidence).read_text()
        with tempfile.TemporaryDirectory(dir=OUT) as journal:
            stdout = step("filesystem-crash-replay",[*cargo_example,"lease_crash","--",journal])
            assert stdout == (RESULTS/"lease_crash.csv").read_text()
        observations = step("adversarial-traces",["cargo","run","--offline","--locked","--quiet","--release",
                                                 "-p","pq-slipstream","--example","adversarial","--","20001"])
        assert "20001 completed hybrid handshake traces, 0 heap allocations, 0 invariant failures" in observations
        report["compiled_traces"] = observations.strip().splitlines()
        with tempfile.TemporaryDirectory(dir=OUT) as temp:
            temp = Path(temp)
            step("link-experiments",[PYTHON,"scripts/run_experiments.py","--out",str(temp/"results"),"--assets",str(temp/"assets")])
            for group in ("results","assets"):
                for evidence in (temp/group).iterdir():
                    equivalent(evidence,ROOT/group/evidence.name)
            for svg in ("handshake_latency.svg","admission_load.svg"):
                assert ElementTree.parse(temp/"assets"/svg).getroot().tag.endswith("}svg")
            step("compiled-link-conformance",[PYTHON,"scripts/check_link_driver.py","--out",str(temp/"links.csv")])
            equivalent(temp/"links.csv",RESULTS/"link_conformance.csv")
            data = temp / "ranked"
            charts = temp / "charts"
            step("ranked-held-out-replay",[PYTHON,"scripts/ranked_experiments.py","--out",str(data),"--assets",str(charts)])
            for artifact in data.iterdir():
                equivalent(artifact, RESULTS/artifact.name)
            for svg in charts.iterdir():
                equivalent(svg, ROOT/"assets"/svg.name)
            step("exact-rational-frontiers", [PYTHON, "scripts/check_frontier.py", "--results", str(data)])
            ranked_link = temp/"ranked_link.csv.gz"
            step("ranked-rust-c11-wire-parity", [PYTHON, "scripts/check_ranked_link.py", "--out", str(ranked_link)])
            equivalent(ranked_link, RESULTS/ranked_link.name)
            with gzip.open(ranked_link, "rt") as linked, gzip.open(data/"ranked_trials.csv.gz", "rt") as raw:
                for observed, recorded in zip(csv.DictReader(linked), csv.DictReader(raw), strict=True):
                    for key in ("mtu", "cell", "replicate", "arm", "terminal", "slots", "up_packets", "down_packets", "bytes"):
                        assert observed[key] == recorded[key], (key, observed, recorded)
                    assert observed["repairs"] == recorded["repair"]
            trial = temp/"retry_transport.csv"
            step("paired-retry-candidate", [PYTHON, "scripts/check_retry_candidate.py", "--out", str(trial)])
            equivalent(trial, RESULTS/trial.name)
            for svg in (ROOT/"assets").glob("*.svg"):
                assert ElementTree.parse(svg).getroot().tag.endswith("}svg")
        for name, script, paths in (
            ("cortex_m0", "embedded_cortex_m0.py", {
                "elf_sha256":"cortex_m0.elf", "map_sha256":"cortex_m0.map",
                "helpers_sha256":"cortex_m0_helpers.s", "linked_disassembly_sha256":"cortex_m0_linked.s",
            }),
            ("esp32c3", "embedded_esp32c3.py", {
                "elf_sha256":"esp32c3.elf", "binary_sha256":"esp32c3.bin", "map_sha256":"esp32c3.map",
            }),
        ):
            archived = json.loads((RESULTS/f"{name}.json").read_text())
            assert all(digest(RESULTS/"firmware"/path) == archived[key] for key,path in paths.items())
            assert not archived["board_executed"]
            if args.host_only:
                report["targets"][name] = {"status":"skipped", "reason":"host-only run", "archive":"verified"}
                continue
            cross = OUT/f"{name}.json"
            cross.unlink(missing_ok=True)
            work = ROOT/"target"/("esp32c3" if name == "esp32c3" else "cortex-m0")
            command = [PYTHON, f"scripts/{script}", "--if-available", "--work", str(work), "--out", str(cross)]
            if name == "esp32c3":
                command.extend(["--assembly", str(OUT/"esp32c3_selection.s")])
            report["targets"][name] = {"status":"failed", "archive":"verified"}
            step(name+"-offline-link", command)
            if cross.exists():
                board = json.loads(cross.read_text())
                assert not board["board_executed"]
                if name == "cortex_m0":
                    assert board["linked"] and board["stack_region_bytes"] >= 8192
                else:
                    assert board["idf"] == "5.4.4" and board["binary_bytes"] > 0
                report["targets"][name] = {"status":"passed", "archive":"verified", "build":board}
            else:
                report["targets"][name] = {"status":"skipped", "reason":"toolchain unavailable", "archive":"verified"}
        verify_timing((RESULTS/"primitives_timing.csv").read_text(),RESULTS/"primitives_timing_raw.csv.gz")
        candidates = ["ranked_timing_exploratory", "ranked_timing"]
        if (RESULTS/"ranked_timing_final.json").exists():
            candidates.append("ranked_timing_final")
        for stem in candidates:
            recomputed = analyze(RESULTS/(stem+"_raw.csv.gz"),RESULTS/(stem+".csv"))
            archived = json.loads((RESULTS/(stem+".json")).read_text())
            assert all(archived[key] == value for key,value in recomputed.items())
        release = RESULTS/"timing-release"
        recorded = json.loads((release/"checkpoints.json").read_text())
        assert recorded["source_sha256"] == sources_digest(), "timing archive source mismatch"
        for key, filename in {
            "binary_sha256":"host-probe", "assembly_sha256":"linked-review.s",
            "linked_listing_sha256":"linked-full.s.gz",
        }.items():
            assert recorded[key] == digest(release/filename), filename
        assert recorded["binary_sha256"] in (release/"linked-review.s").read_text().splitlines()[0]
        reanalyzed = analyze(release/"raw.csv.gz", release/"summary.csv", strict=True)
        assert reanalyzed["passed"] and all(recorded[key] == value for key,value in reanalyzed.items())
        step("public-tables",[PYTHON,"scripts/publish_results.py","--check"])

        step("timing-binary",["cargo","build","--offline","--locked","--quiet","--release","-p","pq-slipstream",
                              "--features","timing-probes","--example","primitives_timing"])
        binary = cargo_target/"release/examples/primitives_timing"
        samples, summary, checkpoints = capture/"raw.csv", capture/"summary.csv", capture/"checkpoints.json"
        report["timing"] = {"capture":capture.name, "status":"inconclusive"}
        timing = step("host-welch",[str(binary),str(PAIRS),str(samples)],display=False)
        summary.write_text(timing)
        exec_snapshot = capture/"host-probe"
        exec_snapshot.write_bytes(binary.read_bytes())
        try:
            step("strict-welch-and-linked-review",[PYTHON,"scripts/timing_evidence.py",str(samples),str(summary),
                 str(checkpoints),"--strict","--binary",str(exec_snapshot),
                 "--assembly",str(capture/"linked-review.s"),"--linked",str(capture/"linked-full.s.gz")])
        finally:
            if checkpoints.exists():
                live = json.loads(checkpoints.read_text())
                report["timing"].update(status="passed" if live["passed"] else "failed", samples=live["samples"],
                    binary_sha256=live["binary_sha256"], source_sha256=live["source_sha256"],
                    production_crossings=live["raw_production_crossings"])
        save("passed")
        if args.record:
            receipt = OUT/"recorded-report.json"
            receipt.write_bytes((OUT/"report.json").read_bytes())
            print(f"Recorded {receipt.relative_to(ROOT)}")

        print(f"PASS · {len(report['checks'])} commands and all evidence cross-checks")
        return 0
    except Exception as error:
        report["error"] = traceback.format_exc()
        save("failed")
        print(f"FAIL · diagnostics in {OUT}\n{report['error']}",file=sys.stderr)
        return 1


if __name__ == "__main__":
    sys.exit(main())
