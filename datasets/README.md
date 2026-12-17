# 数据目录

[机器可读目录](catalog.json) 将测试 ID 映射到源码、软件版本、参与卡数、计时方法和离线脚本。当前设备为 Ascend 950DT 9582。首次整理以 [f06c99f](https://github.com/SecretsCC/ascend-benchmark/tree/f06c99f7db2ca53a7c89eec00efadc43fa6b9f09) 为快照，保留不同批次的独立实验条件。

| ID | 基线目录 | 测量内容 | 离线能核对什么 |
|---|---|---|---|
| core | [单卡微架构](950dt-9582/core/) | 1 卡，CANN 9.3.0 B066 | 两张指令汇总表，含 MMAD 留出误差 |
| pipeline | [单卡流水](950dt-9582/pipeline/) | 1 卡，同版 B066 | 九张拟合表、片上带宽及文档和 HTML 的对应区块 |
| mte | [跨卡 MTE](950dt-9582/mte/) | 同机 2 或 4 卡，B066 | 时间拟合、逐点预测、误差与饱和点 |
| hccl | [HCCL](950dt-9582/hccl/) | 同机 4 卡，B066 | 各轮最慢 rank 的时延中位数、通信量及吞吐 |
| moe_components | [MoE 组件](950dt-9582/moe_components/) | 1 卡，B066 | 39 组七轮时延的中位数 |
| moe_projection | [专家投影与搬运](950dt-9582/moe_projection/) | 1 卡，B066 | 5 个回归点、6 个 BF16 投影、6 个 MXFP8 GMM 和 6 个轮换 Copy 点 |
| moe_tail | [GMM 行数边界](950dt-9582/moe_tail/) | 1 卡，B066 | 24 项 MXFP8 GMM 的正反两轮采集及跨边界时延 |
| gm_bandwidth | [单卡搬运](950dt-9582/gm_bandwidth/) | 1 卡，B066 | 轮换地址 Copy 与 MTE 单向读写的时延、离散爬坡阈值与平台判定 |
| moe_routing | [专家行数分布](950dt-9582/moe_routing/) | 1 卡，B066 | 48 组 MXFP8 投影及总行数不变时的热点和空组对照 |
| gm_access | [地址布局与并行度](950dt-9582/gm_access/) | 1 卡，B066 | 核数、分块、整体平移、分片间距与交错访问的三方向对照及复测 |
| mega_moe | [MegaMoE](950dt-9582/mega_moe/) | 同机 4 卡，9.3.0-beta.1 | 六轮时延、吞吐、加速比与降幅。精度和路由统计仅保留采集值 |

单卡流水、HCCL 和 MoE 组件来自同一轮补测，共用[设备记录](950dt-9582/pipeline/evidence/device.txt)、[设备检查](950dt-9582/pipeline/evidence/idle_checks.txt)和[拓扑](950dt-9582/hccl/evidence/topology.txt)。四卡融合算子使用另一台机器。跨环境的独立测试可用来选择候选方案，不能拼成一次调用的时间线。

## 数据分层

每个 ID 在 `950dt-9582/<id>/` 下保存实际存在的数据。首次迁移包括 97 个文件。

| 目录 | 首次迁移 | 解释 |
|---|---:|---|
| raw | 38 | 采集程序直接写出的 CSV，可能已含批次的最小值、中位数等。保留其原始粒度 |
| derived | 23 | 从计时计算的汇总、模型拟合、误差或带宽。MegaMoE 汇总还含仅上机可得的精度字段 |
| diagnostics | 5 | 跨卡映射异常、边界探测与中断记录，排除在性能拟合之外 |
| evidence | 31 | 设备、版本、拓扑、运行配置、状态记录和设备端反汇编 |

`us` 为微秒，`cycles` 为标称频率折算的等效周期。带宽用十进制 GB/s、TB/s，容量用二进制 KiB、MiB。各测试对搬运字节、计时区间和核数的定义以本组 README 为准。单核、配对组、单对端和全卡分开使用。少量轮次仅支持描述该样本，不能代替长时间尾延迟统计。

## 离线重建和新增基线

从仓库根目录运行 `python3 bench.py verify` 校验 [SHA256SUMS](SHA256SUMS) 和目录。运行 `python3 bench.py reproduce` 时，脚本把采集输入复制到临时目录，在那里重建派生表并逐行比较。数值允许相对或绝对误差 1e-9，便于不同 Python 版本处理浮点末位差异，归档文件本身按字节校验。复算不执行 NPU 内核。

新结果先保留在 `runs/`。复测时若硬件、版本、计时定义或拓扑改变，保留旧基线并为新批次分配独立 ID。先审查内容，再更新清单。以下命令在根目录生成候选摘要，不会覆盖基线。

```bash
mkdir -p runs
python3 bench.py checksums > runs/SHA256SUMS.new
diff -u datasets/SHA256SUMS runs/SHA256SUMS.new
```

确认每一项变更都有对应的采集记录后再将新清单复制到 `datasets/SHA256SUMS`，并运行离线检查。清单仅覆盖平台数据目录，不含源代码。采集和分析代码版本由 Git 记录。

## 从原路径迁移

[逐文件映射](legacy_paths.csv) 包含快照中两个原测试目录的所有文件。原 `ascend950dt_microbench/` 的主体迁到 [core](../microbench/core/)，`diagram/` 迁到 [architecture](../visualization/architecture/)，`mte/` 迁到 [communication/mte](../communication/mte/)。原 `stage2/` 的报告按主题拆分至 [pipeline](../microbench/pipeline/)、[moe_components](../operators/moe_components/) 和 [hccl](../communication/hccl/)。原 `megamoe_4p_prefill/` 迁到 [mega_moe](../operators/mega_moe/)。

[历史校验文件](history/) 按原样留档，内部路径仅对应迁移前的 Git 快照。请用现行的 `verify` 校验当前布局。
