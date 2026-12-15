# Ascend 950DT 微架构与算子性能

在 Ascend 950DT 9582 上测量 Cube、Vector 和存储通路，并对比四卡 MegaMoE Prefill 的 Combine 通信去重性能。仓库包含 Ascend C 内核、复跑脚本、原始数据和可编辑架构图。

![昇腾 950DT 9582 微架构](ascend950dt_microbench/diagram/Ascend950DT.png)

[高清 PNG](ascend950dt_microbench/diagram/Ascend950DT.png) · [矢量 SVG](ascend950dt_microbench/diagram/Ascend950DT.svg) · [架构图生成代码](ascend950dt_microbench/diagram/draw.py)

## 单卡微基准

测试设备有 32 个 Cube 核和 64 个 Vector 核，使用 CANN 9.3.0。下表是 8192 × 8192 × 8192 矩阵乘的实测结果，输出为 BF16，输入预处理不计时。

| 数据类型 | 时延（μs） | 吞吐（TFLOPS） |
|---|---:|---:|
| BF16 | 2553.37 | 430.61 |
| FP8 E4M3 | 1300.17 | 845.67 |
| FP8 E5M2 | 1300.21 | 845.64 |
| MXFP8 E4M3 | 1284.44 | 856.02 |
| MXFP4 E2M1 | 652.65 | 1684.70 |

[分析报告与 MMAD 周期模型](ascend950dt_microbench/REPORT.md) · [复测步骤](ascend950dt_microbench/README.md) · [性能曲线](ascend950dt_microbench/overview.png) · [GEMM 数据](ascend950dt_microbench/quant.csv)

## 四卡 MegaMoE Prefill

CANN 9.3.0-beta.1，EP=4，隐藏维度 4096，中间维度 1024，64 个专家，Top‑8。每卡 2048、4096、8192 个 token 时，开启 Combine 去重后算子时延分别降低 **29.94%、33.37%、39.61%**。Dispatch 由算子自动决策，结果仅适用于本次合成路由和测试配置。

[四卡测试说明](megamoe_4p_prefill/README.md) · [原始时延](megamoe_4p_prefill/measurements/raw.csv) · [汇总与精度](megamoe_4p_prefill/measurements/summary.csv)

两套用例分别在各自的目录下执行 `bash run.sh --check-only` 检查空闲设备，执行 `bash run.sh` 复测。运行前请按对应说明加载 CANN 和 Python 环境。
