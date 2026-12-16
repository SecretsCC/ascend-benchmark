# 单卡 MoE 组件

Ascend 950DT 9582 · CANN 9.3.0 B066 · torch 2.12.0+cpu / torch_npu 2.12.0.post2 · [设备](../../datasets/950dt-9582/pipeline/evidence/device.txt)

## 单卡模拟 16 个本地专家

沿用 4P prefill 的 H=4096、I=1024、64 专家、Top‑8。假设收发均衡，单卡处理 8T 行。FFN1 为 4096→2048，FFN2 为 1024→4096。分组矩阵乘使用 MXFP8 E5M2 输入和权重，单位 E8M0 scale，BF16 输出。各列独立测量，单位 µs。

| 每卡 T | 均匀 FFN1 | 均匀 FFN2 | 两段合计 | 每组 ±1 行合计 | 单专家 4 倍合计 | SwiGLU 后接 MX 量化 | BF16 按索引扩成 8T 行 |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 2048 | 328.25 | 169.93 | 498.18 | 511.33 | 506.92 | 45.95 | 43.69 |
| 4096 | 648.20 | 331.79 | 979.98 | 992.90 | 993.32 | 96.54 | 95.47 |
| 8192 | 1287.92 | 654.94 | 1942.85 | 1962.83 | 1956.29 | 188.34 | 229.66 |

8192 档均匀 FFN1/FFN2 为 853.71/839.40 TFLOPS。这里的专家倾斜保持每张卡总行数不变，均匀分组与非均匀分组的差距在这三档约为 0.7%–2.6%。跨卡负载失衡另见 [HCCL 实验](../../communication/hccl/README.md)。两段合计为独立中位数之和，SwiGLU 后接量化是两次连续调用。没有计入完整调度或通信。

GMM 用随机 ±1，逐专家抽首尾各两行、前八列与 CPU 点积对照，最大绝对误差 0。SwiGLU 对照 CPU FP32；量化按 E8M0 解码后抽样相对 L2 约 5.3%–5.7%。行置换抽三段对照。独立算子均预热 6 次，7 轮 × 20 次取事件中位数。包含框架调度影响。

[分组矩阵乘](../../datasets/950dt-9582/moe_components/raw/gmm.csv) · [激活、量化、索引](../../datasets/950dt-9582/moe_components/raw/components.csv)

## 复测

从仓库根目录开始，先激活配套 Python 环境并加载 CANN。原始 39 组结果各含七轮计时，运行 `python3 bench.py reproduce moe_components` 即可离线核对中位数。

```bash
set -e
cd "$(python3 bench.py prepare moe_components)"
export CARD=6
bash run_app.sh gmm
bash run_app.sh components
```

实际融合调用的对照实验见 [MegaMoE Prefill](../../operators/mega_moe/README.md)。两组结果的运行环境不同。
