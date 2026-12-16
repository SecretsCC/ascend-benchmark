# MegaMoE 4P prefill 通信去重对比

适用于单机 4 张 Ascend 950DT、CANN 9.3.0-beta.1，使用包内 `cann_ops_transformer.ops.mega_moe`。实测使用 torch 2.10.0 和 torch_npu 2.10.0.post7。请激活匹配的 Python 环境并加载 CANN，或分别设置 `PY_ENV` 和 `CANN_ROOT`。

## 单机四卡实测

每卡 16 个本地专家，隐藏维度 4096，中间维度 1024，全局 64 个专家，Top-K 为 8。

| 每卡 token 数 | 关闭 Combine 去重 | 开启 Combine 去重 | 时延降幅 | 加速比 |
|---:|---:|---:|---:|---:|
| 2048 | 1643.65 μs | 1151.55 μs | 29.94% | 1.43× |
| 4096 | 3128.66 μs | 2084.54 μs | 33.37% | 1.50× |
| 8192 | 6255.89 μs | 3778.07 μs | 39.61% | 1.66× |

[运行配置](../../datasets/950dt-9582/mega_moe/evidence/config.json) · [分卡原始时延](../../datasets/950dt-9582/mega_moe/raw/raw.csv) · [汇总与精度](../../datasets/950dt-9582/mega_moe/derived/summary.csv)

## 复测

在脚本目录执行以下命令。

```bash
bash run.sh --check-only
bash run.sh
# 自定义每卡 token 数、维度、专家数、Top-K 及采样次数
bash run.sh --tokens 2048 4096 8192 --hidden 4096 --intermediate 1024 --experts 64 --topk 8 --warmup 10 --rounds 6 --iters 30
```

- 使用 `run.sh` 进入测试。它自动加载 CANN，用 `npu-smi info` 间隔 3 秒采样两次。两次都健康、没有进程、利用率 0%、HBM 已用不超过 8192 MB、可用至少 32768 MB 的卡才可用。少于 4 张会退出（状态码 3）。检查不提供跨用户的设备预约。若需指定其他同版本安装目录或 Python 环境，设置 `CANN_ROOT` 或 `PY_ENV`。
- 默认 4P EP，SwiGLU，BF16 输入，A8W8-FP（MXFP8 E5M2 权重，E8M0 缩放），`dispatch_quant_mode=4`、`combine_quant_mode=0`、`topk_weights_type=0`，仅用单机 MTE。按固定种子生成各 rank 的权重、输入和路由。每个 token 取随机分数最高的 8 个不同专家，并对分数做 softmax。
- 每个形状为两组分别创建通信域和 SymmBuffer。控制变量为 `combine_comm_mode`，0 关闭 Combine 去重，1 开启。Dispatch 由 CANN 自动决策。两组共用数据，先检查四卡的专家计数完全一致、输出非零、最差相对 L2 误差小于 0.02。这是两种模式间的一致性检查，没有独立金标。
- 每组预热 10 次，正式 6 轮，奇数轮先关后开，偶数轮先开后关。每个计时段前额外执行一次对应模式并同步。每卡用 NPU Event 计时连续 30 次调用，除以 30 后取四卡最大值。各轮最大值的中位数为报告时延。时延降幅为 `(1 - on/off) × 100%`，加速比为 `off/on`。吞吐量按四卡输入 token 总数除以时延计算，不乘 Top-K。结果反映此合成路由下的算子调用，不能直接等价为模型端到端速度。
- 每次运行单独存放在 `results/<时间戳>_<随机串>/`，包括两次占用快照、运行日志、配置、每轮各 rank 时延 `raw.csv` 和汇总 `summary.csv`。时延单位为微秒。
