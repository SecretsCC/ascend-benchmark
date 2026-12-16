# 单卡 MoE 投影与搬运对照

[23 项实测分析](REPORT.md) · [用例清单](pilot.json) · [原始七轮计时](../../datasets/950dt-9582/moe_projection/raw/) · [派生表](../../datasets/950dt-9582/moe_projection/derived/) · [设备与采集记录](../../datasets/950dt-9582/moe_projection/evidence/)

使用 DeepSeek-V4.1-Flash 的投影形状，在同一卡上比较 BF16 GEMM、均匀分组 MXFP8 GMM 和轮换地址的 Copy。合成数据用于评估每专家行数、权重访问和分块的影响。EP8 仅定义单卡形状，未加载 FP4 专家权重，未执行分布式通信。

## 离线核对

仓库根目录执行 `python3 bench.py reproduce moe_projection`。复算检查用例 ID、形状、精度、采集源码与原始样本哈希，再按七轮时间计算汇总。原始 `pilot.json` 保留设计阶段的状态字段，运行结果见 [run.json](../../datasets/950dt-9582/moe_projection/derived/run.json)。

| 分组 | 配置数 | 计时与精度 |
|---|---:|---|
| R0 | 5 | BF16 8192³ 抽查 8×8 输出。双 AIV ↔ L1 和双缓冲 MXFP4 在三档循环长度拟合斜率、校验回读。相对偏差超过 5% 或相对 MAD 超过 3% 停止 |
| F1 | 6 | Gate+Up 和 Down 各 3 档 M，固定权重，逐元素对照 CPU FP32 再转 BF16 |
| F2 | 6 | 48 个本地专家，E5M2 输入和权重，E8M0 scale，每专家抽查边界及随机位置，另测非均匀 scale |
| B2 | 6 | GM → UB → GM 双缓冲，按一读一写合计 `2D/t`，完整轮换后回读校验 |

## 上机复测

在已获准的 Linux 950DT_9582 环境运行。需要 CANN 9.3.0 B066、PyTorch 2.12.0+cpu、torch_npu 2.12.0.post2 和可用的 `npu-smi`。从仓库根目录准备新副本。设置 `CANN_ROOT`、`PY_ENV` 和已获准的物理卡号 `CARD`，保留已有的可见卡限制。

```bash
set -e
work=$(python3 bench.py prepare moe_projection)
cd "$work"
export CARD CANN_ROOT PY_ENV
python3 guard.py initial "$CARD"
bash build_all.sh
bash run.sh all
python3 -B analyze.py
python3 -B derive.py
python3 -B plot_bandwidth.py
```

`guard.py` 连续两次检查指定卡的健康、进程、利用率与 HBM。各阶段前再次检查。设备探针核对 ACL 逻辑设备 0 的物理映射。文件锁只协调同一用户执行的同类脚本，不能代替集群预约。计时与校验都在副本中进行，保留 CSV 原始顺序。每次运行使用新目录，避免覆盖旧记录。
