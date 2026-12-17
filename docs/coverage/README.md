# 昇腾 950DT Benchmark 盘点与规划差距

**2026-12-17　·　Ascend950DT_9582**　｜　[主线 88e904f](https://github.com/SecretsCC/ascend-benchmark/tree/88e904f8de3a8d5597ff684e6cf69f098367fde3)　｜　[测试分支 d167d18](https://github.com/SecretsCC/ascend-benchmark/tree/d167d186a6f50e42b86bd2021e01b2f90c9d5237)　｜　[版本差异](https://github.com/SecretsCC/ascend-benchmark/compare/88e904f8de3a8d5597ff684e6cf69f098367fde3...d167d186a6f50e42b86bd2021e01b2f90c9d5237)

**当前最有用的是单卡搬运和 MoE 计算的实测选型数据。** 可以比较 950DT 上核数、块长、核间地址间距及专家分布的影响。还不能据此估算完整 V4.1 Flash 层、八卡任意卡对或跨机时延，也缺少一套把生成的内核和手写实现放到同一条件下验收的流程。

[数据文件索引](data_index.csv) · [两版分组对账](group_summary.csv) · [V1 逐项](v1_cases.csv) · [V2 逐项](v2_cases.csv) · [对账脚本](audit.py)

## 1　现在有哪些数据

本次盘点比较两个数据快照。88e904f 包含 6 组基线、97 个归档文件。其后的 3 个提交新增 5 组，至 d167d18 合计 11 组、195 个文件。根据 `bench.py reproduce`，这 11 组均已通过离线复算。195 个文件分成 62 份原始 CSV、47 个派生文件、71 份环境或配置证据和 15 份诊断材料。62 份 CSV 共有 43,140 行，粒度包括单轮、单 rank、批量计时、不同重复长度，不能直接作为用例数。

### 主线已有

| 套件及数据入口 | 有什么证据 | 使用边界 |
|---|---|---|
| [core](https://github.com/SecretsCC/ascend-benchmark/blob/d167d186a6f50e42b86bd2021e01b2f90c9d5237/microbench/core/REPORT.md) | Cube、SIMD、低精度 GEMM、缓存、Copy、Add、小 M。10 份原始表，1487 行 | 可估特定条件的稳态成本。任务分配和流水启动还需要单独建模 |
| [pipeline](https://github.com/SecretsCC/ascend-benchmark/blob/d167d186a6f50e42b86bd2021e01b2f90c9d5237/microbench/pipeline/README.md) | 369 组拟合，9 条片上通路，有单核或单组、全卡、ns、周期与有效 B/cycle。含同步、双缓冲及流水重叠 | 旧 UB → L1 单路 32 KiB、双路 64 KiB。载荷不同，不能直接当成等量加速比 |
| [mte](https://github.com/SecretsCC/ascend-benchmark/blob/d167d186a6f50e42b86bd2021e01b2f90c9d5237/communication/mte/README.md) | 同机直接 MTE，6→7、0→1 表示发起卡和对端，另有 0 同访 1/6/7。测核内时间、ACL Event、包长、核数、饱和、握手与留出误差 | 读数据方向与发起方向相反。约 50.25 GB/s 为特定单对端大包参考，不能外推到整机或跨机 |
| [hccl](https://github.com/SecretsCC/ascend-benchmark/blob/d167d186a6f50e42b86bd2021e01b2f90c9d5237/communication/hccl/README.md) | 4 卡 AllToAllV，27 个通信与重叠汇总点、30 个包量对照。含随机、本地、热点、逐专家和合并传输 | 行宽 8 KiB。七轮批均值不支持逐调用 P99 |
| [moe_components](https://github.com/SecretsCC/ascend-benchmark/blob/d167d186a6f50e42b86bd2021e01b2f90c9d5237/operators/moe_components/README.md) | 16 个本地专家，18 项 GMM 和 21 项激活、量化、行重排等组件测试 | 4096 隐层、1024 中间层、Top-8 |
| [mega_moe](https://github.com/SecretsCC/ascend-benchmark/blob/d167d186a6f50e42b86bd2021e01b2f90c9d5237/operators/mega_moe/README.md) | 4 卡 Prefill，2048、4096、8192 token/卡，Combine 去重降低时延 29.94%–39.61% | CANN 9.3.0-beta.1。其他十组使用 B066。不同设备和协议的时间不能直接相减 |

### 测试分支新增

| 套件及报告 | 已完成的测试 | 对优化的用途 |
|---|---|---|
| [moe_projection](https://github.com/SecretsCC/ascend-benchmark/blob/d167d186a6f50e42b86bd2021e01b2f90c9d5237/operators/moe_projection/REPORT.md) | 23/23 先导通过，5 回归、6 BF16、6 MXFP8 GMM、6 个轮换 Copy。与历史回归点最大偏差约 0.073% | 核对版本与测量口径。模型采用投影形状，未加载实际 FP4 权重 |
| [moe_tail](https://github.com/SecretsCC/ascend-benchmark/blob/d167d186a6f50e42b86bd2021e01b2f90c9d5237/operators/moe_tail/REPORT.md) | 16、32、64、128 行前后各一行，12 档 × 两个投影，正反两次采集 | 48 组均匀分配，越过四个边界时两段合计时延增幅均小于 0.5% |
| [gm_bandwidth](https://github.com/SecretsCC/ascend-benchmark/blob/d167d186a6f50e42b86bd2021e01b2f90c9d5237/microbench/gm_bandwidth/REPORT.md) | 单读、单写、Copy 各 67 个不同载荷，两批合计 294 条记录，最大 1 GiB | 扩展扫描有效平台约 3.818、3.687、3.280 TB/s。Copy 按一读一写，单向只计一次。没有物理 HBM 事务计数 |
| [moe_routing](https://github.com/SecretsCC/ascend-benchmark/blob/d167d186a6f50e42b86bd2021e01b2f90c9d5237/operators/moe_routing/REPORT.md) | 768、3072、6144 总行数 × 8 种分布 × 两个投影，共 48 项。实际验证了空组、交错空组和不同热点位置 | 3072 行、48 个活跃专家，前 6 个热点时比均匀分布慢 17.2%。选型要记录完整分布 |
| [gm_access](https://github.com/SecretsCC/ascend-benchmark/blob/d167d186a6f50e42b86bd2021e01b2f90c9d5237/microbench/gm_access/REPORT.md) | 7 档核数、6 档分块、地址平移、核间距、交错，633 条核数与分块、306 条布局、158 条复测 | 142 MiB 保持同量，核间距 2272 → 2304 KiB 时单读下降 13.54% / 14.08%。底层仲裁位置尚未定位。额外 8 KiB 步进验证只有脚本 |

这些实验有交叉。比如 16 行均匀 GMM 既出现在先导，也出现在边界和路由实验。1097 条搬运记录中也有重复验证。下面按设计清单逐个配置去重。

## 2　与最初的 475 项相比

[V1 参数清单](plans/v1.json) 含单卡 207、同机通信 268。V2 保留 367 个 V1 ID，调整了 108 个旧配置的优先级或形状，新增 2571 个 ID，形成 2938 项。版本之间按继承关系管理。

| V1 规划 | 今天的状态 |
|---|---|
| R0，5 项回归 | 全部复测通过 |
| S1，90 项 BF16 小 M | V2 保留 6 个 4096 回归点。历史有 M=160、192，159、161、191、193 仍缺。固定与轮换权重的完整对照未完成 |
| S2，24 项固定块任务尾波 | 未测 16/32 AIC 在任务块数 C±1、2C±1 附近的分配、空闲核和最慢核。专家行数边界与硬件任务波次是两个问题 |
| S3，24 项等总量单/双路 | 按条件有 8 项历史参考，其中 2 项通过 R0 复测。固定同一组总量、只切换 1/2 个 AIV 的配对仍缺 |
| S4，40 项搬运与 VADD | 旧流水有纯搬运等参考。缺独立计算、串行、无依赖并发、真实双缓冲组成的完整等量对照 |
| S5，24 项 16 专家 GMM | 实验重点转为 48 个本地专家，空组、热点、边界问题已有新证据。16 专家原形状没有按原矩阵补齐 |
| M1/M2/M3，268 项 | 仍主要沿用两组卡对和四卡 HCCL。没有新增 8×7 全有向卡对、第二个四卡组、八卡全互发和逐调用长尾 |

最初的 15 项先导包含 5 个 R0、6 个 S1、4 个 S3。后来执行的 23 项改为 R0、F1、F2、B2。不能将两份先导清单视为全部跑完。

## 3　与 V4.1 Flash 修订版 2938 项相比

[V2 参数清单](plans/v2.json) 为单卡 2004 项、同机通信 934 项。最近四项 P0 聚焦核数、分块、布局、非均匀 GMM，已完成对应扫描。完整 V2 还包含 57 个留出配置和 56 个能力探测。只以新增五组为来源，按原 ID 和核心配置能直接对应 **116 项**。余下有 2 项与回归锚点重复、148 项槽数不同、53 项历史参考、2619 项未找到对应配置。这个盘点衡量参数交集，不能解释成项目完成率或逐项验收通过率。

| V2 | 清单 | 新增可直接对应 | 当前差距 |
|---|---:|---:|---|
| R0 | 5 | 5 | 复测完成 |
| S1–S4 | 94 | 0 | 另有 2 项 S3 与 R0 重合。优先等总量双路、任务尾波、算搬重叠 |
| F1 | 120 | 6 | 已测两个 BF16 专家投影，M=1/128/1024。缺 Router、Q、KV、O、单支 Gate/Up 和更多 M |
| F2 | 166 | 14 | 同直方图命中 EP8 均匀 8 项、±1 行 6 项。新测 6 个热点及 24 个空组与计划中的单热点及 16 个空组不同。缺 EP4/64、8 个 FP4 权重探测 |
| F3 | 22 | 18 | 缺每专家 255、257 行两种投影。256 行已被规划去重到 F2，同样未测。三档合计需补 6 个形状 |
| B1 | 88 | 0 | 旧版有固定块。仍需 L1→L0A/B、L0C→UB、L1↔UB 多档分块与布局合法性 |
| B2 | 1158 | 73 | 新增命中 73 个轮换 Copy。另 142 个读写点槽数不同。缺大量小包、同址与轮换成对测试 |
| B3 | 144 | 0 | 新分块扫描主测 64 AIV，原设计要 1/8/32 AIV 两槽。6 项只差槽数。需补等量 10/40/160/640 MiB |
| B4 | 406 | 0 | 0/1 卡对旧档存在部分相同包参数。缺同卡对 8/10 KiB 等行数与等字节的独立双计时 |
| B5 | 207 | 0 | 旧 GM→L1、ND→NZ、L0C→GM 流水有固定块斜率。缺 1/8/32 AIC 载荷爬坡 |
| M1/M4 | 448 | 0 | 56 个有向卡对 × 读写 × 两档流量 × 两种包长 |
| M2/M5 | 72 | 0 | 旧四卡有 8 KiB 参考。缺另一组四卡、八卡及 10 KiB 行宽 |
| M3 | 8 | 0 | 每配置 1000 次逐调用、逐 rank 样本，按序号取最慢 rank 后计算 P50/P95/P99 |

**计数说明。** 23 项来自先导原 ID，93 项按参数键回查。每个计划 ID 在一个版本内只归入一类。GMM 以总行数、K/N、本地专家数、完整有序行数分布和精度核对。搬运以方向、核数、载荷、块长、地址策略、工作集、轮换数、槽数和计时法核对。带间隙或交错访问的扩展不挤入连续访问的原设计。新实测的主路径为单读 4 槽、单写 1 槽，原设计要求 2 槽。历史参考仅表示主要参数存在交集，未逐项验收新计时或校验协议。“无对应”表示脚本在指明的数据源未匹配到相同配置，不能据此断言整个方向没有相关数据。跨卡历史映射采用 [replay.sh](https://github.com/SecretsCC/ascend-benchmark/blob/d167d186a6f50e42b86bd2021e01b2f90c9d5237/communication/mte/replay.sh) 的物理卡顺序，不直接将 CSV 内的逻辑编号当物理号。

**留出集风险。** F3-0017/0018 对应每专家 129 行，已在公开的升降序扫描中出现。若这些结果已用于选取方案，应另设未见形状。原先标为 holdout 的跨卡数据也应隔离，不能一边用来调参一边作为最终成绩。

## 4　离自动生成算子还差什么

[仓库路线图](https://github.com/SecretsCC/ascend-benchmark/blob/d167d186a6f50e42b86bd2021e01b2f90c9d5237/ROADMAP.md)还包括跨机、跨框和候选内核验收，这些都不在单机 2938 项的分母里。[算子候选表](https://github.com/SecretsCC/ascend-benchmark/blob/d167d186a6f50e42b86bd2021e01b2f90c9d5237/operators/coverage.csv)包含 169 个目录，12 个 P0、27 个 P1。当前只有 grouped_matmul 和 mega_moe 两行填了关联套件。新增的 GMM 证据需要同步到算子索引。该表中的 P0 算子和最近四项实验的 P0 是两套优先级。

| 建议顺序 | 交付物 | 为什么优先 |
|---|---|---|
| 1　单卡即可推进 | S3 同总量单/双路、S4 真实依赖重叠、S2 任务尾波，合计 88 个原设计点。再补 255/256/257 行两种投影 | 直接决定拆分、流水和尾块策略，能减少从峰值吞吐外推的误差 |
| 2　补模型算子与正确性 | Router、TopK、Dispatch/Combine、RMSNorm、RoPE、Softmax、Attention Prefill/Decode、分页 KV 和真实 FP4 专家路径 | 把合成投影和独立组件连到同版、带独立金标的真实算子 |
| 3　按空卡窗口推进通信 | 两卡先做 B4 和 M1/M4 子矩阵，四卡复查 M3 和 M2/M5，整机空闲再测全矩阵，随后按同框跨机、跨框、跨域分别建档 | 不能用同机单对端速率代表整机或跨框。长尾需逐调用记录 |
| 4　与新增算子同步做 | 建立候选源码、形状、tiling、核分配、UB/L1 预算、校验状态与耗时的统一记录，独立留出，按同环境比较库实现与手写实现 | 当前 CLI 可校验和复算，仍缺自动编译、正确性筛选、搜索和性能回归闭环 |

## 5　怎样复核

在仓库根目录执行以下命令。脚本会先核对本次盘点的基线清单与输入文件，再重新生成本目录中的四份 CSV。复算不启动 NPU，不写入原始测试数据。数据索引的“主线已有”和“测试分支新增”分别表示 88e904f 已有的数据和至 d167d18 增加的数据。

```bash
python3 bench.py reproduce
python3 docs/coverage/audit.py
```

[版本目录](https://github.com/SecretsCC/ascend-benchmark/blob/d167d186a6f50e42b86bd2021e01b2f90c9d5237/datasets/catalog.json)记录了套件路径、软件版本和复算步骤。CSV 中 evidence 相对 `datasets/950dt-9582`，link 指向首个证据文件。
