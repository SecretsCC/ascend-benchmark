# Ascend 950DT 9582 单卡微架构实测

2026-12-15 · CANN 9.3.0 B066 · torch 2.12.0+cpu / torch_npu 2.12.0.post2

[微架构图](../../visualization/architecture/Ascend950DT.svg) · [结论与周期模型](REPORT.md) · [性能曲线](overview.png) · [低精度 GEMM](../../datasets/950dt-9582/core/raw/quant.csv) · [MMAD 汇总](../../datasets/950dt-9582/core/derived/cube_summary.csv) · [向量指令汇总](../../datasets/950dt-9582/core/derived/vector_summary.csv)

在开发机上执行下列命令。默认使用 6 号卡，也可通过 `CARD=6` 指定单卡。每次复跑在独立的 `runs/` 子目录中生成数据。

```bash
cd microbench/core
bash run.sh --check-only
bash run.sh
```

依赖 Linux、CANN 9.3.0 开发工具链、g++、flock 和匹配的 PyTorch / torch_npu。先加载 CANN，或设置 `CANN_ROOT` 指向包含 `set_env.sh` 的目录。默认使用当前 Python 3 环境，也可用 `PY_ENV` 指定虚拟环境目录。绘图依赖 matplotlib 和 Pillow，允许通过 `PLOT_PYTHON` 指定绘图解释器。

每项测试前间隔 2 秒检查 2 次设备。设备需健康、无进程、利用率 0%、HBM 占用不超过 8192 MiB 且空闲至少 32 GiB。检查与进程启动之间没有设备预留。CANN 逻辑 0 映射到所选物理卡。测试运行脚本只用于该型号的开发机。

### 离线分析

从仓库根目录运行 `python3 bench.py reproduce core --keep`。进入打印的目录执行 `python3 plot.py` 可生成吞吐曲线。在 [架构图目录](../../visualization/architecture/) 下执行 `python3 draw.py` 可从已归档的片上带宽表生成 SVG。安装 Node.js 和 sharp 后执行 `node render.cjs` 可导出 PNG，系统需要中文字体。

### 数据索引

[原始记录](../../datasets/950dt-9582/core/raw/) · [汇总表](../../datasets/950dt-9582/core/derived/) · [反汇编与设备信息](../../datasets/950dt-9582/core/evidence/)

| 文件 | 意义 |
|---|---|
| device.txt、platform.txt | ACL 查询与 CANN 平台字段 |
| quant.py、quant.csv | 同一随机 ±1 输入，FP8 E4M3/E5M2、MXFP8 E4M3、MXFP4 E2M1 和 BF16，输出 BF16 |
| sweep.py、sweep.csv | BF16/FP16 GEMM、窄 M、FP32 copy/add 同址工作集。GEMM 的 GB_s 仅是逻辑最小字节数除时间 |
| cache.py、cache.csv | 固定传输大小，轮换多个地址组 |
| mte.asc、mte.csv | 自写 MTE2 / MTE3 搬运、块数和单双缓冲。每组完整校验复制结果 |
| cube.asc、rect.asc、holdout.asc、low.asc | L0 常驻，FP16 正方形、矩形、留出组、低精度。每项有同名原始 CSV，输出全量校验 |
| simd.asc、simd_mix.asc | 第一版寄存器依赖链与扩展版。后者含奇数链和混合指令，用于分析 |
| *.asm | 用 CANN llvm-objdump 从实测可执行文件提取的设备指令。主机代码不在其中 |
| check_model.py、analyze.py、plot.py | 周期模型、斜率分析和图表生成。已有 CSV 时可离线运行，无需使用 NPU |

上述 CSV 中 us 为单次调用耗时中位数，单位微秒。矩阵吞吐按 2MNK 统计。所有带宽使用十进制 GB/s、TB/s，容量和工作集用二进制 MiB、GiB。算子级测试保留 7 批原始时延，手写内核保留各配置的中位、最小和最大值。`cycles` 表示用标称时钟换算的等效周期。首次采集按模块逐项执行，`run.sh` 将相同的步骤组合用于复测。
