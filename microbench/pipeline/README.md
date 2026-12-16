# 单卡流水、片上搬运与同步

2026-12-15 ｜ Ascend950DT_9582，32 AIC、64 AIV，CANN 9.3.0 B066，torch 2.12.0+cpu，torch_npu 2.12.0.post2。单卡物理 6，四卡物理 0、1、6、7。设备与拓扑见 [device.txt](../../datasets/950dt-9582/pipeline/evidence/device.txt)、[platform.txt](../../datasets/950dt-9582/pipeline/evidence/platform.txt) 和 [topology.txt](../../datasets/950dt-9582/hccl/evidence/topology.txt)。

[交互式实测图表](950DT.html) · [跨卡 MTE 专项补测](../../communication/mte/README.md)

**优先试验三件事**。MXFP8 的 128×128 输出块从 K=128 的 L0 双缓冲起步，MXFP4 从 K=256 起步。GMM1 的结果优先尝试 Fixpipe 直写 UB，再由两个 AIV 并行写回 L1。通信分块按每个目的 rank 的有效字节数评估，并同时看最忙 rank 的发送量。这些是由测量选出的候选，最终需要在同版本融合算子里做对照。

## 1　128×128 输出块的低精度流水

下表单位为每个 K 块的等效周期。两路输入每次都从 L1 加载，MX 路径含 E8M0 scale。纯计算行在 L0 驻留，单缓冲每步等计算完成再复用，双缓冲交替使用两组 L0A/B。每次在同一 L0C 上连续累加，完整核验所有结果。

| 数据格式 | K | 只搬 A+B | 纯 MMAD | 单缓冲 | 双缓冲 | 双缓冲比纯 MMAD 多耗时 |
|---|---:|---:|---:|---:|---:|---:|
| FP16 | 128 | 262.0 | 512.1 | 907.6 | 512.1 | 约 0% |
| FP8 E4M3 | 128 | 134.0 | 256.0 | 526.4 | 256.1 | 约 0% |
| MXFP8 E4M3 | 64 | 96.0 | 128.0 | 347.6 | 168.4 | 31.5% |
| MXFP8 E4M3 | 128 | 176.1 | 256.0 | 562.7 | 256.0 | 约 0% |
| MXFP8 E4M3 | 256 | 336.2 | 512.2 | 980.1 | 512.1 | 约 0% |
| MXFP4 E2M1 | 64 | 64.0 | 64.0 | 254.3 | 127.1 | 98.5% |
| MXFP4 E2M1 | 128 | 112.0 | 128.0 | 363.0 | 181.5 | 41.8% |
| MXFP4 E2M1 | 256 | 208.1 | 256.1 | 598.9 | 258.6 | 1.0% |

K=128 时，MXFP8 与普通 FP8 的双输入搬运相差约 42 周期，这是两种 LoadData 路径的总差异，包含 scale 搬运与指令差异。单看搬运与计算二者的最大值会低估小块耗时，例如 MXFP4 K=128 估计 128 周期，实测 181.5。输出缩为 64×64 时，MXFP4 K=256 双缓冲仍需 154.3 周期。大块规律不能直接套在专家尾块上。低精度微核用同一 L1 数据块作两路输入，FP16 用分开的 L1 源地址。数据全部为 1，验证了累加和，未验证非均匀尺度的布局。

[低精度搬运](../../datasets/950dt-9582/pipeline/derived/mxload_fit.csv) · [不同尺寸和缓冲深度](../../datasets/950dt-9582/pipeline/derived/mxpipe_fit.csv) · [FP16 与 GM 路径](../../datasets/950dt-9582/pipeline/derived/pipebench_fit.csv)

## 2　片上通路与可隐藏的搬运

### 片上搬运带宽

**单核或单组**使用 `cores=1` 的实测斜率。L1 → L0 以一个 AIC 为单位，涉及 UB 的路径以一个 AIC 和配对的 AIV 为一组。双 AIV 行给出两路合计。**全卡**使用 `cores=32` 的独立测量，按 32 组的总载荷计算。两列周期均为对应并发度下每步的等效周期。

<!-- onchip begin -->
| 通路 | 每组载荷 | 单组 ns | 单组周期 | 单组 GB/s | 单组 B/cycle | 全卡周期 | 全卡 TB/s |
|---|---:|---:|---:|---:|---:|---:|---:|
| L1 → L0A | 32 KiB | 79.36 | 130.95 | 412.88 | 250.23 | 130.99 | 13.21 |
| L1 → L0B | 32 KiB | 79.40 | 131.02 | 412.67 | 250.10 | 131.02 | 13.21 |
| L1 → L0A + L0B | 64 KiB | 158.77 | 261.97 | 412.77 | 250.16 | 262.02 | 13.21 |
| L0C → 双 UB | 64 KiB | 186.63 | 307.93 | 351.16 | 212.83 | 308.10 | 11.23 |
| L0C → 双 UB + 回执 | 64 KiB | 198.75 | 327.93 | 329.75 | 199.85 | 328.17 | 10.54 |
| L1 → 单 AIV UB | 32 KiB | 155.13 | 255.97 | 211.22 | 128.01 | 256.00 | 6.76 |
| L1 → 双 AIV UB | 64 KiB | 310.23 | 511.87 | 211.25 | 128.03 | 512.22 | 6.76 |
| 单 AIV UB → L1 | 32 KiB | 155.13 | 255.96 | 211.23 | 128.02 | 256.11 | 6.76 |
| 双 AIV UB → L1 | 64 KiB | 155.13 | 255.96 | 422.47 | 256.04 | 256.08 | 13.51 |
<!-- onchip end -->

**换算方法**　设每组每步有效载荷为 B 字节，单组和全卡的拟合斜率分别为 t₁ 和 t₃₂，单位为 ns/步。KiB 按 1024 B 换算，GB/s、TB/s 采用十进制。

- 单组 GB/s = B / t₁。按标称 1.65 GHz 折算，单组 B/cycle = B / (1.65 × t₁)。
- 全卡 TB/s = 32 × B / (1000 × t₃₂)。计算保留拟合原值，表中结果四舍五入。
- 例如双 AIV 各向 L1 写入 32 KiB，合计 65,536 B。单组每步约 155.125 ns，折合 **422.47 GB/s、256.04 B/cycle**。32 组并行时每步约 155.199 ns，合计 **13.51 TB/s**。

L1 → L0 每个操作数为 128 × 128 个 FP16。Fixpipe 将 128 × 128 个 FP32 按 M 切分到两份 UB，总计 64 KiB。带回执的测试包含每步等待两个 AIV 的时间。B/cycle 表示这组访问模式的有效载荷吞吐，不能据此确定物理总线宽度。片上 UB 指 Unified Buffer，拓扑表中的 UB 指卡间互联。

[九条通路的派生数据](../../datasets/950dt-9582/pipeline/derived/onchip.csv) · [L1 → L0 拟合](../../datasets/950dt-9582/pipeline/derived/pipebench_fit.csv) · [Fixpipe 拟合](../../datasets/950dt-9582/pipeline/derived/cv_fit.csv) · [L1 ↔ UB 拟合](../../datasets/950dt-9582/pipeline/derived/bridge_fit.csv) · [交互对比](950DT.html#onchip)

在仓库根目录运行 `python3 bench.py reproduce pipeline --keep` 可从原始计时复算，并核对本节表格和 HTML 中的片上带宽数据。进入输出目录后可单独执行 `python3 onchip.py --check`。更新架构图请继续执行 [SVG 和 PNG 生成步骤](../core/README.md#离线分析)。

**双 AIV 在两个方向表现不同。** 两个 AIV 向 L1 不同地址并行写入时，总吞吐几乎翻倍，反向总吞吐几乎不变。单 AIV 档的另一 AIV 在计时循环外等效搬一次，固定成本由截距吸收。Fixpipe 写 UB 只测写入和通知，未加入真实激活计算或反压。桥接测试使用不同的源值并经反向回读验证两半数据。

### 全局存储搬运带宽

下表为全卡有效带宽。片上重复搬运的吞吐不能用来推算 HBM 带宽。

| GM 路径 | 重复同址 TB/s | 大工作集 TB/s | 大工作集说明 |
|---|---:|---:|---|
| GM→L1，原样复制 | 5.28 | 4.06 | 256 MiB |
| GM→L1，ND→NZ | 5.28 | 3.33 | 256 MiB |
| L0C→GM，FP32 Fixpipe | 4.58 | 2.08 | 512 MiB |
| GM→UB，64 AIV | 5.28 | 3.95 | 512 MiB |
| UB→GM，64 AIV | 5.11 | 3.72 | 512 MiB |
| GM↔UB，独立读写合计 | 9.46 | 3.31 | 读写各 512 MiB |

L2 为 128 MiB。大工作集跨过 L2 容量，仍可能命中缓存，未采集物理 HBM 事务计数。流式 ND→NZ 耗时比原样复制高约 21.7%。单独读与单独写之和不能当作并发吞吐。双向测试的 GM→UB 使用四槽，每四次执行一次 MTE2 屏障，之前未加屏障的版本出现过尾块回读不一致，已剔除。GM→L1 测试用恒定输入，最终点积只能验证值，无法区分相等值的先后顺序。

对 128³ FP16，流式 GM→L1 与独立 MMAD 共发约 512 周期，单独分别约 427 和 512 周期。流式 Fixpipe 与独立 MMAD 共发约 1650 周期，单独分别约 1666 和 512 周期，约 1% 波动。共发测试的计算使用驻留输入，实际存在数据依赖的流水还要付出同步和排队开销。

[方向与并发](../../datasets/950dt-9582/pipeline/derived/bridge_fit.csv) · [Fixpipe 与跨核](../../datasets/950dt-9582/pipeline/derived/cv_fit.csv) · [MTE2/MTE3](../../datasets/950dt-9582/pipeline/derived/duplex_fit.csv)

## 3　Vector 运算、UB 索引和同步

64 AIV，FP32 向量每组 64 个元素。单位为每次向量操作或每组组合操作的等效周期。单链反映循环依赖代价，12 条独立链给出该并行度下的平均发射间隔。

| 操作 | 单链 | 12 链 |
|---|---:|---:|
| Abs / Max | 2.00 | 0.50 |
| 1/x，以 Div 实现 | 14.00 | 2.00 |
| Sqrt | 14.00 | 2.00 |
| Exp(x) − 2 | 17.00 | 2.00 |
| ReduceMax | 13.00 | 1.08 |
| 比较 + Select | 4.00 | 1.00 |
| 寄存器内反序 Gather | 13.00 | 4.00 |
| FP32→BF16→FP32 | 6.00 | 1.00 |
| Sigmoid，负乘、Exp、加一、Div | 36.01 | 4.25 |

Exp 与减法一起测量以保持迭代数值有限。归约校验首通道，其他操作对活动输出逐元素校验。单链延迟、独立链吞吐和标量时延含义不同。

| FP32 索引步长，元素 | 1 | 2 | 4 | 8 | 16 | 32 | 33 | 64 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| UB Gather + Add | 2.00 | 4 | 8 | 16 | 32 | 64 | 4 | 64 |
| UB Scatter | 2.25 | 4 | 8 | 16 | 32 | 64 | 4 | 64 |

反汇编确认循环内各有 8 条索引访存，Gather 交替改变基址，避免编译器把重复读取移到循环外。若路由临时表沿列访问，优先验证 32→33 的填充，连续行复制不适用该结论。步长变化与存储体冲突相符，无法唯一确定硬件地址映射。

空流水上的 MTE2↔V、V↔MTE3、MTE2↔MTE3 各一次往返约 4.5 周期。PIPE_ALL 约 7.0 周期。一个 AIC 的 FIX 与两个 AIV 的 MTE3 通过 mode 4 做一次通知并收齐回执约 14.0 周期。SyncAll 从 1、8、32 到 64 AIV 分别约 117、229、262、319 周期。全局同步的实时代价还受最慢核拖尾影响。

[Vector](../../datasets/950dt-9582/pipeline/derived/vector_ops_fit.csv) · [UB 步长](../../datasets/950dt-9582/pipeline/derived/ub_index_fit.csv) · [同步](../../datasets/950dt-9582/pipeline/derived/fences_fit.csv) · [机器指令计数](../../datasets/950dt-9582/pipeline/evidence/instructions.txt)

## 4　复测与数据口径

- 9 个 Ascend C 微基准，369 组拟合，1107 行不同循环长度的时间统计。每档 4 次预热，7 个批次各执行 8 次，用 ACL Event 取每次调用的中位数、最小值和最大值。每组以三个循环长度做含截距的线性回归，用斜率消除固定启动成本。Vector 按展开次数和链数归一，UB 索引按 8 次展开归一。按 1.65 GHz 折算周期，全部拟合 R² ≥ 0.99984。R² 反映这三个点的线性程度，不能证明真实硬件延迟或长时间稳定性。

[设备空闲检查](../../datasets/950dt-9582/pipeline/evidence/idle_checks.txt) · [测试后状态](../../datasets/950dt-9582/pipeline/evidence/after.txt) · [单卡 MoE 组件](../../operators/moe_components/README.md) · [四卡 HCCL](../../communication/hccl/README.md)

从仓库根目录开始，先加载 CANN 9.3.0 B066 和配套 Python 环境。新目录中不含历史 CSV，避免将新旧结果混合。

```bash
set -e
cd "$(python3 bench.py prepare pipeline)"
export CARD=6
bash probe.sh
for t in mxload pipebench mxpipe vector_ops ub_index fences duplex cv bridge
do
    bash run_one.sh "$t"
done
python3 analyze.py
python3 onchip.py
```

`onchip.py` 仅更新当前副本里的九条通路数据、表格和图表对应区块。其他图表和正文仍展示已发布的参考批次。
