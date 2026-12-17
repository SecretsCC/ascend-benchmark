# Ascend 950DT Benchmark

这个仓库为昇腾 950DT 算子开发提供可复算的性能基线。我们希望开发者和代码生成工具能用同一组证据回答三个问题：一个算子在目标形状下能跑多快，时间花在哪里，改动后是否更快且结果正确。

目前已测 **Ascend 950DT 9582 的单卡和同机多卡**。可用的工具包括 MMAD 周期模型、跨卡 MTE 估时和离线复算工具。跨机、跨框、Attention 以及自动生成算子的评测流程列在[路线图](ROADMAP.md)中。

[开发指南](CONTRIBUTING.md) · [数据目录与版本](datasets/README.md) · [基准盘点与 V1/V2 规划覆盖](docs/coverage/README.md) · [算子候选清单](operators/coverage.csv) · [旧路径对照](datasets/legacy_paths.csv)

## 第一次使用

在仓库根目录执行。只需 Python 3.9+ 标准库，以下命令不会访问 NPU。

```bash
python3 bench.py list
python3 bench.py verify
python3 bench.py reproduce pipeline
python3 communication/mte/model.py read 8192 8 16
```

第三条命令从原始计时复算 369 组拟合和九条片上搬运通路，第四条估算 8 个 AIV 各读 16 个 8 KiB 包的耗时。用 `python3 bench.py reproduce` 核对全部基线。加 `--keep` 将副本和结果保存在 `runs/`。

## 按问题找实验

| 你要判断什么 | 测试与方法 | 数据入口 |
|---|---|---|
| Cube 小块为何达不到峰值？Vector 需要多少独立指令链？ | [core · 指令、缓存与 GEMM](microbench/core/README.md) | [MMAD 留出验证](datasets/950dt-9582/core/derived/cube_summary.csv) · [完整报告](microbench/core/REPORT.md) |
| 双缓冲能否隐藏搬运？单个配对组每周期能搬多少字节？ | [pipeline · 片上带宽与同步](microbench/pipeline/README.md#片上搬运带宽) | [单组和全卡对照](datasets/950dt-9582/pipeline/derived/onchip.csv) |
| 访问远端 GM 需要多少个 AIV？ | [mte · 同机直接读写](communication/mte/README.md) | [饱和点](datasets/950dt-9582/mte/derived/saturation.csv) · [预测误差](datasets/950dt-9582/mte/derived/errors.csv) |
| 路由热点如何影响最慢 rank？ | [hccl · 四卡 AllToAllV](communication/hccl/README.md) | [通信与计算重叠](datasets/950dt-9582/hccl/derived/communication.csv) |
| 专家行数、激活和量化各自如何影响耗时？ | [moe_components · 单卡分阶段](operators/moe_components/README.md) | [GMM](datasets/950dt-9582/moe_components/raw/gmm.csv) · [激活与重排](datasets/950dt-9582/moe_components/raw/components.csv) |
| 专家行数怎样影响 GMM？多大载荷能接近流式带宽上限？ | [moe_projection · 单卡形状对照](operators/moe_projection/README.md) | [23 个先导结果](operators/moe_projection/REPORT.md) · [搬运曲线](datasets/950dt-9582/moe_projection/derived/bandwidth.svg) |
| 在专家分块边界多一行的时间代价是多少？ | [moe_tail · 行数边界](operators/moe_tail/README.md) | [两次独立采集对比](operators/moe_tail/REPORT.md) |
| 同卡 MTE2、MTE3 与 Copy 各要多大载荷？ | [gm_bandwidth · 三条通路](microbench/gm_bandwidth/README.md) | [带宽爬坡与回落](microbench/gm_bandwidth/REPORT.md) · [离散阈值](datasets/950dt-9582/gm_bandwidth/derived/plateau.csv) |
| 热点与空专家分别如何影响本卡时延？ | [moe_routing · 固定总行数](operators/moe_routing/README.md) | [8 种行数分布](operators/moe_routing/REPORT.md) · [原始直方图](datasets/950dt-9582/moe_routing/raw/) |
| 哪些核数、分块和核间地址间距会影响搬运？ | [gm_access · 核间距对照](microbench/gm_access/README.md) | [回落原因与复测](microbench/gm_access/REPORT.md) · [核数](datasets/950dt-9582/gm_access/derived/cores.csv) · [分块](datasets/950dt-9582/gm_access/derived/tiles.csv) |
| Combine 去重能否降低融合算子时延？ | [mega_moe · 四卡 Prefill](operators/mega_moe/README.md) | [分卡计时](datasets/950dt-9582/mega_moe/raw/raw.csv) · [时延与精度](datasets/950dt-9582/mega_moe/derived/summary.csv) |

下载 [片上流水与 HCCL 图表](microbench/pipeline/950DT.html) 和 [MTE 带宽图表](communication/mte/950DT_MTE.html) 后可离线交互。真实设备复测见表内各组说明，先确认目标设备、CANN 版本和测试范围。

## 从测量到优化的例子

**先看形状，再比较低精度吞吐。** 同一组随机 ±1 输入、BF16 输出、不计输入预处理的 8192³ GEMM 如下。换成 1024³ 后，MXFP4 只有 136.43 TFLOPS，低于 BF16 的 229.48 TFLOPS。[原始七轮计时](datasets/950dt-9582/core/raw/quant.csv)

| 精度 | BF16 | FP8 E4M3 | FP8 E5M2 | MXFP8 E4M3 | MXFP4 E2M1 |
|---|---:|---:|---:|---:|---:|
| 时延（µs） | 2553.37 | 1300.17 | 1300.21 | 1284.44 | 652.65 |
| 吞吐（TFLOPS） | 430.61 | 845.67 | 845.64 | 856.02 | 1684.70 |

**双 AIV 并行写入 L1 值得优先验证。** 在单个配对组里，两路 UB 向 L1 不同地址搬运时合计约 256 B/cycle，反向合计约 128 B/cycle。设计 GMM1 → 激活 → GMM2 时，可以先比较两种回写方案，再测实际激活、同步与尾块的成本。该测量没有包含激活计算。

**按专家有效行数选择 GMM。** 在 48 个均匀分组的 MXFP8 测试中，每专家从 16 行到 32 行，两段投影时间合计只增加约 1.8%。从 32 行到 33 行，合计增加约 0.48%。比较生成的算子时应保留有效行数、填充行数和分组分布。[正反顺序复测](operators/moe_tail/REPORT.md)

**同卡 Copy 的带宽随载荷会有回落。** 64 AIV、32 KiB 分块时，首轮 52 MiB 首次达到样本平台的 95%，448 MiB 却回落到约 92%。估算特定形状的搬运成本时可以优先查询[实测曲线](microbench/gm_bandwidth/REPORT.md)，并区分单读、单写和同时读写。

**保持总量不变也能复现回落。** 142 MiB 由 64 个 AIV 等分，起点间距从 2272 KiB 改成 2304 KiB 后，两次单读带宽分别下降 13.54% 和 14.08%。改成 2336 KiB 后恢复。算子选型应同时保留源与目标的核间距。[核数、分块和地址对照](microbench/gm_access/REPORT.md)

**MoE 的总行数相同，分组成本也会不同。** 3072 行、48 个活跃专家的两段投影合计从均匀分布的 589 µs 变成前 6 个热点专家占 56.25% 时的 691 µs。比较不同实现时请保留完整行数分布。[热点与空组](operators/moe_routing/REPORT.md)

**区分链路和集合通信。** 同机 MTE 大包搬运到单个对端时，有效带宽约 50.25 GB/s。一张卡并发访问三个对端时合计约 150.5 GB/s。两项都是单向有效载荷，不能直接用作四卡全互发的带宽。

**通信优化要看最忙的 rank。** 在四卡 HCCL 的 8192 token 档，随机和热点路由的平均跨卡发送量均约 383 MiB，最忙卡的发送量从 385 MiB 增至 850 MiB，时延从 3.00 ms 增至 6.09 ms。若只记录均值，就会漏掉这次退化。

**最终收益以同一环境的融合算子对照为准。** 四卡 MegaMoE 使用 CANN 9.3.0-beta.1，合成 Top-8 路由下，每卡 2048、4096、8192 token 的去重时延降幅分别为 29.94%、33.37%、39.61%。独立 HCCL 测试使用另一台机器和 CANN 9.3.0 B066，不能从整算子时延中直接扣除。

## 硬件速查

![950DT 9582 架构与片上带宽](visualization/architecture/Ascend950DT.png)

[矢量图](visualization/architecture/Ascend950DT.svg) · [生成代码](visualization/architecture/draw.py) · [设备实测](datasets/950dt-9582/core/evidence/device.txt) · [平台字段](datasets/950dt-9582/core/evidence/platform.txt) · [性能曲线](microbench/core/overview.png)

## 如何参与

先选一个能改变优化决策的问题，例如“当 M 从 32 增加到 33，尾块对 GMM 有多大影响”。按[贡献指南](CONTRIBUTING.md)定义对照组、输入、精度和计时方法，保留原始样本和未参与调优的形状。新测试在 `microbench/`、`communication/` 或 `operators/` 下按对象命名，已发布的基线单独存放在 `datasets/`。
