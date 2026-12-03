#!/usr/bin/env python3
"""Generate publication-grade matplotlib figures for PQ-Slipstream READMEs directly from results/."""
from __future__ import annotations

import csv
import json
import re
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np

ROOT = Path(__file__).resolve().parents[1]
RESULTS = ROOT / "results"
ASSETS = ROOT / "assets"

# Clean, modern publication palette (colorblind-safe)
C_SLATE = "#64748b"
C_BLUE = "#0284c7"
C_AMBER = "#d97706"
C_GREEN = "#16a34a"
C_TEAL = "#0f766e"
C_RED = "#dc2626"
C_DARK = "#0f172a"
C_GRID = "#e2e8f0"
C_BG = "#ffffff"


def setup_style() -> None:
    plt.rcParams.update({
        "font.family": "sans-serif",
        "font.sans-serif": ["DejaVu Sans", "Arial", "Helvetica"],
        "axes.facecolor": C_BG,
        "figure.facecolor": C_BG,
        "axes.edgecolor": "#cbd5e1",
        "axes.linewidth": 0.9,
        "axes.grid": True,
        "grid.color": C_GRID,
        "grid.linewidth": 0.7,
        "grid.linestyle": "--",
        "axes.axisbelow": True,
        "axes.titlesize": 12.5,
        "axes.titleweight": "bold",
        "axes.labelsize": 10.5,
        "axes.labelcolor": C_DARK,
        "xtick.color": "#334155",
        "ytick.color": "#334155",
        "xtick.labelsize": 9.8,
        "ytick.labelsize": 9.8,
        "legend.frameon": True,
        "legend.facecolor": "#f8fafc",
        "legend.edgecolor": "#e2e8f0",
        "legend.fontsize": 9.3,
    })


def style_ax(ax: plt.Axes, grid_axis: str = "x") -> None:
    ax.spines["top"].set_visible(False)
    ax.spines["right"].set_visible(False)
    ax.grid(False)
    ax.grid(True, axis=grid_axis, color=C_GRID, linestyle="--", linewidth=0.75)


def load_ranked_summary() -> dict[tuple[int, str, str], dict[str, str]]:
    out = {}
    with (RESULTS / "ranked_summary.csv").open() as f:
        for row in csv.DictReader(f):
            out[(int(row["mtu"]), row["cell"], row["arm"])] = row
    return out


def plot_blackout_handshake() -> None:
    summary = load_ranked_summary()
    arms = ["retained", "xor", "fixed", "rateless"]
    labels = [
        "Retained\n(plain retransmits)",
        "Single-XOR\n(light repair)",
        "Fixed-Rate\n(static FEC)",
        "PQ-Slipstream\n(rateless coding)",
    ]
    colors = [C_SLATE, C_BLUE, C_AMBER, C_GREEN]

    normal_pct = [int(summary[(64, "iid30", a)]["timely192"]) / 128.0 * 100.0 for a in arms]
    normal_cnt = [int(summary[(64, "iid30", a)]["timely192"]) for a in arms]
    blackout_pct = [int(summary[(64, "iid30_bitmap", a)]["timely192"]) / 128.0 * 100.0 for a in arms]
    blackout_cnt = [int(summary[(64, "iid30_bitmap", a)]["timely192"]) for a in arms]
    blackout_pkts = [float(summary[(64, "iid30_bitmap", a)]["packets_per_attempt"]) for a in arms]
    blackout_bytes = [float(summary[(64, "iid30_bitmap", a)]["bytes_per_attempt"]) / 1000.0 for a in arms]

    fig, (ax1, ax2) = plt.subplots(
        1, 2, figsize=(12.4, 5.1), gridspec_kw={"width_ratios": [1.18, 1.0], "wspace": 0.16}
    )
    fig.patch.set_facecolor(C_BG)

    # Panel A: Completion rate by slot 192
    y = np.arange(len(arms))
    h = 0.34
    bars_norm = ax1.barh(
        y + h / 2, normal_pct, height=h, color="#cbd5e1", edgecolor="#94a3b8",
        linewidth=0.8, label="Normal feedback (30% loss)"
    )
    bars_blk = ax1.barh(
        y - h / 2, blackout_pct, height=h, color=colors, edgecolor="none",
        label="72-slot blackout (30% loss)"
    )
    ax1.axvline(90.0, color=C_RED, linestyle=":", linewidth=1.4, label="90% floor")

    for bar, cnt, pct in zip(bars_norm, normal_cnt, normal_pct):
        ax1.text(
            pct + 1.5, bar.get_y() + bar.get_height() / 2,
            f"{cnt}/128 ({pct:.1f}%)", va="center", ha="left", fontsize=8.8, color="#475569"
        )
    for bar, cnt, pct, a in zip(bars_blk, blackout_cnt, blackout_pct, arms):
        weight = "bold" if a == "rateless" else "normal"
        col = C_GREEN if a == "rateless" else C_DARK
        ax1.text(
            pct + 1.5, bar.get_y() + bar.get_height() / 2,
            f"{cnt}/128 ({pct:.1f}%)", va="center", ha="left", fontsize=9.1, fontweight=weight, color=col
        )

    ax1.set_yticks(y)
    ax1.set_yticklabels(labels)
    ax1.set_xlim(0, 134)
    ax1.set_xlabel("Handshakes finished on time by slot 192 (%)")
    ax1.set_title("A. Success Under 72-Slot Feedback Blackout", pad=32, loc="left")
    style_ax(ax1, grid_axis="x")
    ax1.legend(loc="lower left", bbox_to_anchor=(0.0, 1.01), ncol=3, fontsize=8.2, columnspacing=1.0, handlelength=1.4)

    # Panel B: Packets sent per attempt during blackout
    bars_pkt = ax2.barh(y, blackout_pkts, height=0.50, color=colors, alpha=0.92)
    for bar, pkts, kb, a in zip(bars_pkt, blackout_pkts, blackout_bytes, arms):
        weight = "bold" if a == "rateless" else "normal"
        col = C_GREEN if a == "rateless" else C_DARK
        ax2.text(
            pkts + 3.5, bar.get_y() + bar.get_height() / 2,
            f"{pkts:.1f} pkts ({kb:.1f} KB)", va="center", ha="left", fontsize=9.1, fontweight=weight, color=col
        )

    ax2.set_yticks(y)
    ax2.set_yticklabels(["" for _ in labels])
    ax2.set_xlim(0, 295)
    ax2.set_ylim(-0.55, 3.85)
    ax2.annotate(
        "-56.8 pkts/attempt vs. Retained (-30.0% bytes)",
        xy=(blackout_pkts[3], y[3] + 0.25),
        xytext=(148, 3.55),
        ha="center",
        fontsize=8.9,
        fontweight="bold",
        color=C_GREEN,
        bbox=dict(boxstyle="round,pad=0.32", facecolor="#f0fdf4", edgecolor="#86efac", lw=1.0),
        arrowprops=dict(arrowstyle="->", color=C_GREEN, lw=1.4, connectionstyle="arc3,rad=0.14"),
    )
    ax2.set_xlabel("Average packets sent per attempt (blackout)")
    ax2.set_title("B. Radio Traffic Cost (64 B MTU Blackout)", pad=32, loc="left")
    style_ax(ax2, grid_axis="x")

    fig.suptitle(
        "Post-Quantum Handshake on Tiny 64 B Lossy Links (X25519 + ML-KEM-512 · 128 Paired Runs)",
        fontsize=13.5, fontweight="bold", color=C_DARK, y=0.99
    )
    plt.subplots_adjust(top=0.80, bottom=0.13, left=0.14, right=0.98)
    fig.savefig(ASSETS / "fig_blackout_handshake.png", dpi=260, bbox_inches="tight")
    plt.close(fig)


def plot_sleep_wake_bytes() -> None:
    rows = {}
    with (RESULTS / "wake_summary.csv").open() as f:
        for r in csv.DictReader(f):
            rows[(int(r["mtu"]), r["channel"], r["arm"])] = r

    mtus = [64, 128, 256]
    x = np.arange(len(mtus))
    width = 0.25

    fresh_b = [float(rows[(m, "iid10", "fresh")]["bytes_per_wake"]) for m in mtus]
    comp8_b = [float(rows[(m, "iid10", "compact8")]["bytes_per_wake"]) for m in mtus]
    comp32_b = [float(rows[(m, "iid10", "compact")]["bytes_per_wake"]) for m in mtus]

    fresh_tx = [float(rows[(m, "iid10", "fresh")]["tx_per_wake"]) for m in mtus]
    comp8_tx = [float(rows[(m, "iid10", "compact8")]["tx_per_wake"]) for m in mtus]
    comp32_tx = [float(rows[(m, "iid10", "compact")]["tx_per_wake"]) for m in mtus]

    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(11.6, 4.6))
    fig.patch.set_facecolor(C_BG)

    # Panel A: Wire bytes per scheduled wake (log scale for huge contrast)
    b1 = ax1.bar(x - width, fresh_b, width, label="Fresh PQ handshake every wake", color=C_SLATE)
    b2 = ax1.bar(x, comp8_b, width, label="8-report encrypted lease", color=C_AMBER)
    b3 = ax1.bar(x + width, comp32_b, width, label="32-report PQ-Slipstream lease", color=C_GREEN)

    ax1.set_yscale("log")
    ax1.set_ylim(60, 14000)
    for bars, col, bold in ((b1, "#475569", False), (b2, "#92400e", False), (b3, C_GREEN, True)):
        for bar in bars:
            val = bar.get_height()
            ax1.text(
                bar.get_x() + bar.get_width() / 2, val * 1.13,
                f"{val:,.0f} B", ha="center", va="bottom",
                fontsize=8.6, fontweight="bold" if bold else "normal", color=col
            )

    # Callout for 128 B MTU
    reduction = (1.0 - comp32_b[1] / fresh_b[1]) * 100.0
    ax1.annotate(
        f"-{reduction:.1f}% bytes\n(3,384 B → 159 B)",
        xy=(x[1] + width, comp32_b[1] * 1.55),
        xytext=(x[1] + 0.30, 1450),
        ha="center",
        fontsize=8.8,
        fontweight="bold",
        color=C_GREEN,
        bbox=dict(boxstyle="round,pad=0.3", facecolor="#f0fdf4", edgecolor="#86efac", lw=1.0),
        arrowprops=dict(arrowstyle="->", color=C_GREEN, lw=1.4),
    )

    ax1.set_xticks(x)
    ax1.set_xticklabels([f"{m} B MTU" for m in mtus])
    ax1.set_ylabel("Wire bytes per scheduled wake (log scale)")
    ax1.set_title("A. Wire Traffic per Wake (10% Link Loss)", pad=10, loc="left")
    style_ax(ax1, grid_axis="y")
    ax1.legend(loc="upper right", fontsize=8.4)

    # Panel B: Radio transmissions per wake
    t1 = ax2.bar(x - width, fresh_tx, width, label="Fresh PQ handshake", color=C_SLATE)
    t2 = ax2.bar(x, comp8_tx, width, label="8-report lease", color=C_AMBER)
    t3 = ax2.bar(x + width, comp32_tx, width, label="32-report PQ-Slipstream lease", color=C_GREEN)

    for bars, col, bold in ((t1, "#475569", False), (t2, "#92400e", False), (t3, C_GREEN, True)):
        for bar in bars:
            val = bar.get_height()
            ax2.text(
                bar.get_x() + bar.get_width() / 2, val + 1.8,
                f"{val:.1f}", ha="center", va="bottom",
                fontsize=8.8, fontweight="bold" if bold else "normal", color=col
            )

    ax2.set_ylim(0, 108)
    ax2.set_xticks(x)
    ax2.set_xticklabels([f"{m} B MTU" for m in mtus])
    ax2.set_ylabel("Average packets sent per wake")
    ax2.set_title("B. Radio Packets per Wake (99.3%+ On-Time Delivery)", pad=10, loc="left")
    style_ax(ax2, grid_axis="y")
    ax2.legend(loc="upper right", fontsize=8.4)

    fig.suptitle(
        "Battery-Friendly Sleep-Wake Resumption via Encrypted Lease Journal (1,536 Scheduled Wakes / Arm)",
        fontsize=13.2, fontweight="bold", color=C_DARK, y=0.99
    )
    plt.tight_layout(rect=[0, 0, 1, 0.94])
    fig.savefig(ASSETS / "fig_sleep_wake_bytes.png", dpi=260, bbox_inches="tight")
    plt.close(fig)


def parse_matrix_stack() -> dict[str, dict[str, int]]:
    text = (RESULTS / "matrix_stack.txt").read_text()
    sections = text.split("materialized matrix")
    parsed: dict[str, dict[str, int]] = {}
    for name, block in (("streaming", sections[0]), ("materialized", sections[1])):
        d: dict[str, int] = {}
        m_res = re.search(r"resident Rust bytes guard=(\d+) client=(\d+) server=(\d+)", block)
        assert m_res
        d["res_guard"], d["res_client"], d["res_server"] = map(int, m_res.groups())
        m_comp = re.search(r"MTU 64 complete C handshake stack watermark=(\d+)", block)
        m_coded = re.search(r"MTU 64 coded C handshake stack watermark=(\d+)", block)
        assert m_comp and m_coded
        d["complete"] = int(m_comp.group(1))
        d["coded"] = int(m_coded.group(1))
        for role in ("client", "server", "guard"):
            m_r = re.search(rf"MTU 64 {role} stack watermark init=(\d+) exchange=(\d+) rejected=(\d+)", block)
            assert m_r
            d[f"{role}_init"], d[f"{role}_exchange"], d[f"{role}_rejected"] = map(int, m_r.groups())
        parsed[name] = d
    return parsed


def plot_c11_stack_memory() -> None:
    data = parse_matrix_stack()
    s = data["streaming"]
    m = data["materialized"]

    fig, (ax1, ax2) = plt.subplots(
        1, 2, figsize=(12.2, 5.1), gridspec_kw={"width_ratios": [1.08, 1.12], "wspace": 0.28}
    )
    fig.patch.set_facecolor(C_BG)

    # Panel A: Streaming vs Materialized peak stack watermark
    cats = ["Plain C11\nHandshake", "Coded C11\nHandshake", "Client\nExchange", "Server\nExchange"]
    stream_vals = [s["complete"], s["coded"], s["client_exchange"], s["server_exchange"]]
    mat_vals = [m["complete"], m["coded"], m["client_exchange"], m["server_exchange"]]
    x = np.arange(len(cats))
    w = 0.34

    b_mat = ax1.bar(x - w / 2, mat_vals, w, label="Materialized matrix (naive)", color=C_SLATE, alpha=0.88)
    b_str = ax1.bar(x + w / 2, stream_vals, w, label="Streaming (PQ-Slipstream)", color=C_BLUE)

    ax1.axhline(8192, color=C_RED, linestyle=":", linewidth=1.4, label="8 KiB MCU budget")

    for bar in b_mat:
        v = bar.get_height()
        ax1.text(bar.get_x() + bar.get_width() / 2, v + 140, f"{v:,} B", ha="center", va="bottom", fontsize=8.4, color="#475569")
    for bar in b_str:
        v = bar.get_height()
        ax1.text(bar.get_x() + bar.get_width() / 2, v + 140, f"{v:,} B", ha="center", va="bottom", fontsize=8.7, fontweight="bold", color=C_BLUE)

    saved = m["coded"] - s["coded"]
    pct = saved / m["coded"] * 100.0
    ax1.annotate(
        f"-{saved:,} B (-{pct:.1f}%) · 0 B heap",
        xy=(x[1] + w / 2, s["coded"] + 460),
        xytext=(x[1] + 0.85, 7350),
        ha="center",
        fontsize=8.8,
        fontweight="bold",
        color=C_BLUE,
        bbox=dict(boxstyle="round,pad=0.3", facecolor="#eff6ff", edgecolor="#93c5fd", lw=1.0),
        arrowprops=dict(arrowstyle="->", color=C_BLUE, lw=1.3),
    )

    ax1.set_ylim(0, 9100)
    ax1.set_xticks(x)
    ax1.set_xticklabels(cats)
    ax1.set_ylabel("Measured peak stack watermark (bytes)")
    ax1.set_title("A. Streaming vs. Materialized ML-KEM Stack", pad=44, loc="left")
    style_ax(ax1, grid_axis="y")
    ax1.legend(loc="lower left", bbox_to_anchor=(0.0, 1.01), ncol=2, fontsize=8.2, columnspacing=1.0)

    # Panel B: Per-role resident RAM and stack by phase (streaming build)
    roles = ["Admission Guard\n(DoS filter)", "Server Endpoint\n(gateway)", "Client Endpoint\n(IoT sensor)"]
    res_vals = [s["res_guard"], s["res_server"], s["res_client"]]
    exch_vals = [s["guard_exchange"], s["server_exchange"], s["client_exchange"]]
    rej_vals = [s["guard_rejected"], s["server_rejected"], s["client_rejected"]]
    y = np.arange(len(roles))
    h = 0.25

    r1 = ax2.barh(y + h, res_vals, height=h, label="Resident state (RAM)", color=C_TEAL)
    r2 = ax2.barh(y, exch_vals, height=h, label="Peak handshake stack", color=C_BLUE)
    r3 = ax2.barh(y - h, rej_vals, height=h, label="Rejected-packet stack", color=C_AMBER)

    for bars, col in ((r1, C_TEAL), (r2, C_BLUE), (r3, "#b45309")):
        for bar in bars:
            v = bar.get_width()
            ax2.text(v + 70, bar.get_y() + bar.get_height() / 2, f"{v:,} B", va="center", ha="left", fontsize=8.7, fontweight="bold", color=col)

    ax2.set_yticks(y)
    ax2.set_yticklabels(roles)
    ax2.set_xlim(0, 4700)
    ax2.set_xlabel("Memory footprint (bytes · 0 heap allocations)")
    ax2.set_title("B. Per-Role Memory Budget (Streaming C11 Build)", pad=44, loc="left")
    style_ax(ax2, grid_axis="x")
    ax2.legend(loc="lower left", bbox_to_anchor=(0.0, 1.01), ncol=2, fontsize=8.2, columnspacing=1.0)

    fig.suptitle(
        "Zero-Allocation Embedded Memory Footprint (no_std Rust Core + ISO C11 ABI)",
        fontsize=13.2, fontweight="bold", color=C_DARK, y=0.99
    )
    plt.subplots_adjust(top=0.75, bottom=0.14, left=0.08, right=0.98)
    fig.savefig(ASSETS / "fig_c11_stack_memory.png", dpi=260, bbox_inches="tight")
    plt.close(fig)


def main() -> None:
    setup_style()
    ASSETS.mkdir(exist_ok=True, parents=True)
    plot_blackout_handshake()
    plot_sleep_wake_bytes()
    plot_c11_stack_memory()
    print("Generated 3 matplotlib figures in", ASSETS)


if __name__ == "__main__":
    main()
