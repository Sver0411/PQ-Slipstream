# PQ-Slipstream

[English](README.md) | **简体中文**

[![64B丢包握手](https://img.shields.io/badge/64B%20丢包握手-127%2F128%20vs.%2056%2F128-16a34a?style=flat-square)](#核心实测效果)
[![休眠唤醒省流量](https://img.shields.io/badge/休眠唤醒流量--95.3%25%20字节-0284c7?style=flat-square)](#核心实测效果)
[![C11栈内存](https://img.shields.io/badge/C11%20栈占用-3%2C632%20B%20%C2%B7%200%20B%20堆分配-b9770e?style=flat-square)](#核心实测效果)
[![离线审计](https://img.shields.io/badge/离线审计-33%2F33%20全部通过-6c3483?style=flat-square)](#一键复现)
[![License: MIT](https://img.shields.io/badge/License-MIT-475569?style=flat-square)](LICENSE)

> **让抗量子加密真正跑得动在“小数据包、常丢包、低内存”的物联网设备上。**  
> 采用零堆分配 `no_std` Rust 编写，提供干净的 C11 接口，原生适配 64、128、256 字节小数据包。

[工作原理](#工作原理) · [核心效果](#核心实测效果) · [接入方式](#接入步骤) · [一键复现](#一键复现) · [边界与硬件路线](#范围说明与硬件路线)

---

## 为什么需要 PQ-Slipstream

抗量子加密握手（比如 `X25519 + ML-KEM-512`）一次要发上千字节，远远超过 Wi-Fi、LoRa 或低功耗物联网单个小数据包的容量。一旦把握手拆成十几片发出去，只要无线链路稍微丢掉几片，设备就会反复重传握手，把电量全耗在建连上。

**PQ-Slipstream** 用三个很直接的办法解决了这个问题：
1. **先验身份，再给内存：** 网关入口放一个仅 **40 字节** 的无状态 Guard，先确认来源和设备密钥才分配会话槽位；伪造包洪泛既占不到内存，也不会把流量放大（回复比仅 `0.64×`）。
2. **发修复包，不等每个确认：** 发送端顺手混发带认证的修复分片，哪怕中途反馈包全丢、链路丢包 30%，接收端也能直接拼出缺失数据，不用推倒重来。
3. **一次握手，休眠复用 32 次：** 设备建好加密通道后，把状态写进掉电安全的加密日志；以后每次定时醒来直接发一条加密读数再睡，不必每次重新握手，节省 **95.30%** 的通信字节。

---

## 工作原理

```mermaid
flowchart LR
    A["物联网终端<br/>(64 / 128 / 256 B 小包)"] -->|"1. HELLO / OPEN"| B["40 B 无状态 Guard<br/>(先验来源与 PSK)"]
    B -->|"2. 准入分配槽位"| C["混合抗量子握手<br/>(X25519 + ML-KEM-512)"]
    C -->|"3. 数据片 + 认证修复片<br/>(丢包直接重建)"| D["确认后的加密通道<br/>(ChaCha20-Poly1305)"]
    D -->|"4. 掉电安全加密日志"| E["32 次休眠唤醒租约<br/>(省 95.3% 唤醒流量)"]
```

![72 时隙反馈中断下的后量子握手成功率与通信开销](assets/fig_blackout_handshake.png)

---

## 核心实测效果

| 测试项 | 实测结果 |
|---|---|
| 64 B 小包丢包握手 | 30% 丢包 + 72 槽部分反馈黑障下，192 槽内完成 **127/128**（对比保留分片重传仅 **56/128**） |
| 握手发包开销 | 256 槽预算内平均每次握手少发 **56.81 个包**（配对 95% 区间 `[53.59, 60.05]`） |
| 休眠唤醒设备 | 每次定时唤醒省 **95.30% 通信字节**（紧凑续传准时回执 1,526/1,536，对比每次重新握手 1,534/1,536） |
| C11 内存占用 | 流式矩阵实测栈峰值 **3,632 B**，无状态 Guard 仅 **40 B**，准入前不保存任何单设备状态 |
| 抗洪泛放大比 | 背景 HELLO 洪泛测试下回复字节比仅 **0.64×**（不放大流量） |
| 动态内存分配 | 全路径 C11 测试 **0 次堆分配**（同时检出故意植入的阳性分配对照） |
| 时序侧信道门禁 | 87 项预定义原始 Welch 检验 **0 处生产路径越界**（同时稳定检出泄露阳性对照） |

上述反馈黑障场景屏蔽了部分秩反馈、保留飞行完成帧；完整测试网格还覆盖了双向反馈全丢、非对称丢包、突发长丢包和末包丢失，所有对比策略均共享同一套密码学、时钟、MTU 与预算。详见 [完整实验报告](results/EXPERIMENTS.md)。

![不同 MTU 下每次定时唤醒的链路字节与发包数对比](assets/fig_sleep_wake_bytes.png)

![零堆分配嵌入式 C11 栈峰值与常驻内存占用](assets/fig_c11_stack_memory.png)

---

## 接入步骤

1. **预置密钥：** 为每台设备分配高熵预共享密钥（PSK），由上层传输适配器负责寻址、提供可信时间桶、密码学随机数及准入调度。
2. **完成握手：** 初始化 C11/Rust 端点，重传 `OPEN` 直到收到 `READY`，发送数据与修复分片并按顺序交换 `OFFER_COMPLETE` / `TURN` / `TURN_ACK`，最后重试 `FINISH` 直到收到 `DONE`。
3. **直接通信或休眠续传：** 既可以直接发送加密遥测数据，也可以将已确认通道转成掉电安全的 32 次上报租约（配合受保护防回滚锚点与独立胶囊密钥，接收端按稳定 ID 去重）。

[部署与适配器契约](docs/DEPLOYMENT.md) · [C11 接口头文件](c11_ffi/include/pq_slipstream.h) · [协议与安全证明](docs/THEORY_AND_PROOFS.md)

---

## 一键复现

```sh
python3 scripts/audit_all.py
```

离线审计需要 Rust（含 Clippy 与 rustfmt）、Python 3.11+、C11 编译器、LLVM objdump 以及 OpenSSL 3.5+ 开发头文件（自动探测 Homebrew 或系统安装，也可用 `OPENSSL_PREFIX` 指定）。加 `--record` 会在 `target/audit/` 下写入审计回执，每次运行都会自动核验 [results/SHA256SUMS](results/SHA256SUMS) 中的全部源码与证据摘要。

```sh
sh scripts/check_ffi.sh
python3 scripts/check_frontier.py
python3 scripts/embedded_cortex_m0.py
python3 scripts/embedded_esp32c3.py
```

---

## 范围说明与硬件路线

宿主机离线审计完整覆盖了协议正确性、38 项真实进程强杀掉电恢复、零堆分配 C11 运行以及 1,048,576 条原始 Welch 时序样本；**STM32F072RB（Cortex-M0）** 与 **ESP32-C3** 交叉编译链接提供了真实的 Flash 与 RAM 预算证据。后续实板测试计划包括片上真实时钟周期测量、中断栈水位、真实无线空口功耗以及基于硬件防回滚锚点的实机断电测试。详见 [构建与时序范围说明](docs/TIMING_AND_TARGET.md)。

---

## 开源许可与四层研究技术栈

本项目采用 [MIT 协议](LICENSE) 开源。

`PQ-Slipstream` 属于可复现四层 AIoT & CPS 研究栈中的 **L3 · 安全与有损链路层**：
- **L1 · 感知层：** [ShiftProof-CSI](https://github.com/Sver0411/ShiftProof-CSI) · [SensorTrust](https://github.com/Sver0411/SensorTrust)
- **L2 · 自适应观测层：** [TAIS](https://github.com/Sver0411/TAIS) · [AdaptiveSense](https://github.com/Sver0411/AdaptiveSense)
- **L3 · 新鲜度、安全与有损链路层：** [PQ-Slipstream](https://github.com/Sver0411/PQ-Slipstream) · [IoT-MPQUIC-Scheduler](https://github.com/Sver0411/IoT-MPQUIC-Scheduler) · [sqrtw-aoi-csit-artifacts](https://github.com/Sver0411/sqrtw-aoi-csit-artifacts) · [NetAdapt-IoT](https://github.com/Sver0411/NetAdapt-IoT) · [EventGuard-LoRa](https://github.com/Sver0411/EventGuard-LoRa)
- **L4 · 韧性与 CPS 控制层：** [SafeAge-ROS2](https://github.com/Sver0411/SafeAge-ROS2) · [AgriTinyVision](https://github.com/Sver0411/AgriTinyVision) · [EdgeFaultLab](https://github.com/Sver0411/EdgeFaultLab) · [TinyEdgeBench](https://github.com/Sver0411/TinyEdgeBench)
