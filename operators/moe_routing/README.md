# 负载不均和空专家对 MXFP8 GMM 的影响

[实验结果](REPORT.md) · [七轮计时和完整直方图](../../datasets/950dt-9582/moe_routing/raw/) · [每个投影](../../datasets/950dt-9582/moe_routing/derived/summary.csv) · [投影配对](../../datasets/950dt-9582/moe_routing/derived/routing_cost.csv)

本组回答“相同路由总行数，活跃专家数和组内不均衡分别改变多少时延”。沿用[行数边界实验](../moe_tail/README.md)的 48 个本地专家。每个平均行数 r 取 16、64、128，固定总行数 M=48r，权重形状和内容固定。每个专家最多 8r 行。一次前向的路由、跨卡收发、共享专家和激活不在测量范围内。

| profile | 48 个专家的行数分布 | 要比较的效应 |
|---|---|---|
| uniform | 全部 r | 参考 |
| plus_minus | r−1、r+1 交替 | 轻微尾块 |
| hot_first、hot_last | 前或后 6 个为 4.5r，其余 42 个为 0.5r | 固定全部活跃，6 个专家占 56.25% 的行 |
| front24 | 前 24 个各 2r，后 24 个为空 | 减少活跃专家 |
| spread24 | 0 与 2r 交替 | 对照相同分布的组位置变化 |
| hot24 | 6 个 5r、18 个 r、24 个空 | 固定 24 个活跃，热点占 62.5% |
| only6 | 前后各 21 个空，中间 6 个各 8r | 集中路由极端对照 |

Gate+Up 的 K×N 为 5120×4608，Down 为 2304×5120。均通过 `torch_npu.npu_grouped_matmul` 调用。E5M2 输入和转置权重，K 方向每 32 个值一个 E8M0 scale，BF16 输出。种子 9501217，计时为 ±1、单位 scale。所有组保留在累积行数中，空组对应重复边界。抽取每个非空组的首尾、内部和块边界行，逐组与 CPU FP32 矩阵乘再转 BF16 的 11 列结果比较。另按专家和 token 改变 scale 至 0.5、1、2 验证归属。要求抽样误差为 0，计时后另一次调用复查。

每个投影单独启动进程，按平均行数循环。在同一平均行数下共享输入和权重，预热 10 次，使用独立随机顺序的 7 轮 NPU Event，每轮每种分布调用 20 次。合计吞吐为两个矩阵乘总 FLOPs 除以两个中位时间之和。比较不均衡时对齐活跃专家数。差异小于点间波动时应保留判断。

## 复算与复测

在仓库根目录执行 `python3 bench.py reproduce moe_routing`。如需上机，使用 Linux、Ascend950DT_9582、CANN 9.3.0 B066、torch 2.12.0+cpu、torch_npu 2.12.0.post2。导出已经获准使用的物理卡号 `CARD` 以及 `CANN_ROOT`、`PY_ENV`。每次生成独立目录。

```bash
set -e
work=$(python3 bench.py prepare moe_routing)
cd "$work"
bash run.sh
python3 -B analyze.py
```

脚本在初始、探测、两个投影开始前、退出时分别采样两次，核验可见卡、进程、健康度、利用率和 HBM。需要保留设备记录、原始 CSV、构建信息与源码摘要。校验只保证上述合成数据的数值与边界样本。
