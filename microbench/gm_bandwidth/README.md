# 单卡 GM 轮换地址带宽

[实测报告](REPORT.md) · [原始轮次](../../datasets/950dt-9582/gm_bandwidth/raw/) · [逐点带宽](../../datasets/950dt-9582/gm_bandwidth/derived/bandwidth.csv) · [平台与阈值](../../datasets/950dt-9582/gm_bandwidth/derived/plateau.csv)

三条路径都用 64 个 AIV，每核连续分配，分块 32 KiB。D 是每次调用的单张量载荷，最小增量为 2 MiB。每个活跃方向按 `max(2, ceil(512 MiB / D))` 组独立地址轮换。用实际活跃地址跨度计算工作集，排除验证时附加的流量。

| 路径 | 计时动作 | 带宽分子 | 校验 |
|---|---|---:|---|
| Copy | GM → UB → GM，两个槽，MTE2 和 MTE3 之间使用事件 | 2D | 将源数据按偏移生成不同的位图，逐字核对整圈输出 |
| MTE2 读 | GM → UB，四个槽，每四块或末尾用同管线屏障保护复用 | D | 计时后启用同内核的 audit 分支，在覆盖前将 UB 内容回传，逐字核对 |
| MTE3 写 | UB → GM，向量指令填充一个按核编号生成的块并同步，循环写出 | D | 对每个地址按核号逐字核验 |

单读计时分支不执行回写，单写没有从 GM 读取种子，计时包含一次向量填充和同步。三条路径的缓冲数与控制开销不同。结果是这三种内核的有效带宽，不能直接换算成物理 HBM 事务或卡间带宽。

## 采集与复算

离线运行 `python3 bench.py reproduce gm_bandwidth`。原始 CSV 保留每轮顺序 `order0…6` 和单次平均时间 `us0…6`。每轮使用固定种子 9501216 生成的不同载荷顺序，预热一整圈，计时至少 8 次且覆盖整数圈。取七轮中位时间，按 `字节数 / (µs × 1000)` 换算十进制 GB/s。三个方向依次运行。计时外将目标置零，重跑完整一圈并回读。

最大四档带宽的中位数作为候选平台，极差超过中位数的 10% 时不发布该曲线的 D50、D90、D95。阈值分别按平台的 50%、90%、95% 计算。`first` 是首个达到阈值的实测点。`sustained` 要求该点和全部更大点均达标，且后面至少还有两个更大点。`previous` 是持续达标点的前一个实测点。门槛依赖采样网格，不能外推到未测载荷。

## 在设备上运行

在 Linux 昇腾 950DT_9582 上设置并导出 `CARD`、`CANN_ROOT`、`PY_ENV`。沿用 CANN 9.3.0 B066 及指定 Python 环境，使用独立工作目录。启动、设备探测、每个方向前及退出时均进行两次占用检查。脚本拒绝超出可见卡范围的卡号。离线重建用归档中的采集脚本按字节验证历史哈希，上机总是从 `bench.py prepare` 获取当前版本。

```bash
set -e
work=$(python3 bench.py prepare gm_bandwidth)
cd "$work"
bash run.sh
python3 -B analyze.py
python3 -B plot.py
```

可选复测在新副本生成相同内核和计时逻辑，改变载荷列表与缓冲区容量，保留首次结果。任一轮结束时发现设备不空闲时，保留诊断材料并将该轮排除在基线外。

```bash
set -e
second=$(python3 -B confirmation.py)
bash "$second/run.sh"
python3 -B analyze.py --confirmation "$second"
python3 -B plot.py
```

初始扫描每个缓冲区 1536 MiB，扩展扫描为 2048 MiB。每个方向只统计实际覆盖的工作集。两个网格单独判断平台，重复测点按载荷对应比较，不把两次不同时间的计时混成一套样本。
