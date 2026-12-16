# 均匀专家 GMM 的行数边界

[实测解读](REPORT.md) · [48 组七轮原始样本](../../datasets/950dt-9582/moe_tail/raw/tail.csv) · [24 项结果](../../datasets/950dt-9582/moe_tail/derived/summary.csv) · [投影配对](../../datasets/950dt-9582/moe_tail/derived/pairs.csv) · [边界变化](../../datasets/950dt-9582/moe_tail/derived/boundaries.csv)

问题是每个专家从 16、32、64、128 行再加一行，是否会引起明显的时延跳变。使用[先导投影](../moe_projection/README.md)的同一份 `compute.py`，每种形状固定 48 组，每组行数相同。测试点为中心值和两侧各一行。先升序再降序，共 12 种行数 × 2 种投影 × 2 次独立采集。一次采集进程测同一边界的六个配置。两个方向都先测 Gate+Up，再测 Down。每次按相同种子生成 ±1 数据。形状顺序改变时，具体元素可不同。

| 投影 | 每组逻辑形状 | 精度 |
|---|---|---|
| Gate+Up | [r,5120] × [5120,4608] | MXFP8 E5M2 × E5M2 → BF16 |
| Down | [r,2304] × [2304,5120] | 同上 |

转置权重，沿 K 每 32 个值一份 E8M0 scale。计时使用单位 scale，另用非均匀 scale 单独校验。CPU 对所有组的边界位置和固定种子随机行列进行 FP32 点积再转为 BF16，要求与采样输出逐元素一致。每个形状预热 10 次，NPU Event 计时 7 轮，每轮 20 次。每轮先除以调用次数，主表取正反两次共 14 个样本的中位数，另保留每次中位数以及各自相对 MAD 中较大的一项。

吞吐按 `2 × 48 × r × K × N / (µs × 10⁶)` 计算。两段投影用独立输入，汇总值等于两个中位时间的和。EP8 只描述 384 个路由专家中的本地 48 组。没有测真实权重、激活、通信或端到端推理。非均匀路由需另测。

## 使用

仓库根目录运行 `python3 bench.py reproduce moe_tail` 离线复算。真实复测使用 Linux、Ascend950DT_9582、CANN 9.3.0 B066、torch 2.12.0+cpu、torch_npu 2.12.0.post2。选择已获准的空闲卡，设置 `CARD`、`CANN_ROOT`、`PY_ENV` 并导出。每次使用独立目录。

```bash
set -e
work=$(python3 bench.py prepare moe_tail)
cd "$work"
bash run.sh
python3 -B analyze.py
```

启动、探测、每批配置前和结束时，指定卡都要通过两次健康、进程、利用率与 HBM 检查。设备探针核对逻辑 0 的物理映射。本机同用户同卡的两套扫描共用锁，不能代替资源预约。离线脚本按采集时实际使用的文件摘要复核输入。
