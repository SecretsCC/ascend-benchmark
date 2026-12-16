# 昇腾 950DT 9582 单卡微架构实测与推断

2026-12-15 · CANN 9.3.0 B066 · [复测说明](README.md)

**本机的 Cube 在大块上可以按每核每周期一个 16×16×K₀ 计算单元建模，FP16、FP8 和 MXFP4 的 K₀ 分别为 16、32 和 64。** 这能解释大 GEMM 接近 1∶2∶4 的吞吐比例。小块连续累加存在额外的最小间隔。以 FP16 的 16×16×16 输入为例，按算术量只需 1 个周期，同一 L0C 连续累加却测到约 11 个周期。下文给出可用于估时的分段模型。

![昇腾 950DT 微架构图](../../visualization/architecture/Ascend950DT.png)

![单卡测量曲线](overview.png)

## 1. 这张卡与测量口径

[华为《昇腾 950 NPU 架构白皮书》表 3-1](https://public-download.obs.cn-east-2.myhuaweicloud.com/ascend/%E6%98%87%E8%85%BE950%20NPU%E6%9E%B6%E6%9E%84%E7%99%BD%E7%9A%AE%E4%B9%A6.pdf#page=13) 给出 950DT 的 36、32、28 核三个档位。[ACL 实机查询](../../datasets/950dt-9582/core/evidence/device.txt)和 [CANN 平台字段](../../datasets/950dt-9582/core/evidence/platform.txt)将本次样本定位为 9582、架构 3510、32 AIC、64 AIV。每个 AI Core 包含一个 Cube 和两个 Vector。设备报告 96 GiB 物理 HBM，ACL 返回的全局可用容量为 93,952 MiB，二者口径不同。物理卡 6 映射为逻辑 0。[四卡 MegaMoE 测试](../../operators/mega_moe/README.md)使用另一台机器和 CANN 9.3.0-beta.1，数据单独列出。

- **计算通路**。按[白皮书图 4-1、表 4-2](https://public-download.obs.cn-east-2.myhuaweicloud.com/ascend/%E6%98%87%E8%85%BE950%20NPU%E6%9E%B6%E6%9E%84%E7%99%BD%E7%9A%AE%E4%B9%A6.pdf#page=17)及平台配置，Cube 从 GM 经 MTE2 到 L1（512 KiB），经 MTE1 到 L0A、L0B（各 64 KiB），用 MMAD 累加到 L0C（256 KiB），再经 Fixpipe 回写。L0C 也可以送到 UB。本次 Cube 实验只在循环开始时加载操作数、结束时回写。
- **向量通路**。每个 AIV 有单独的 UB，SIMD 经 UB 装入寄存器再计算。寄存器向量宽度为 256 B，等于 64 个 FP32。平台给出 16 个 UB bank、8 个组。SIMT 的 warp 为 32 线程，ACL 返回每个 Vector 最大线程数 2048。没有测量 SIMT 占用率。
- **UB 容量有三种口径**。白皮书每组两个 AIV 合计 512 KiB，即每 AIV 物理 256 KiB。平台配置的 `ub_size` 为 248 KiB，`ACL_DEV_ATTR_UBUF_PER_VECTOR_CORE` 实际返回 216 KiB。两者差 32 KiB，未通过实验确定具体预留用途。不要把任一值直接当作任意模式的可用空间。本次双缓冲最多使用 128 KiB。
- **计时**。使用 NPU Event，预热后每点取 7 批单次平均耗时的中位数。手写指令测试对三个循环长度测量，用最长与最短两点做差，以消除大部分固定启动及搬运成本。中间点残差见汇总 CSV。`T_cycles = 1650 × Δt_μs / Δreps`。1.65 GHz 是设备与平台公布的标称频率，未锁频或直接读取流水线周期计数器。所有周期均为等效值，吞吐直接从时间计算。

## 2. Cube 的完整 GEMM 与驻留 L0 指令吞吐

[同输入 GEMM 记录](../../datasets/950dt-9582/core/raw/quant.csv) · [L0 原始记录](../../datasets/950dt-9582/core/raw/low.csv) · [Cube 斜率](../../datasets/950dt-9582/core/derived/cube_summary.csv) · [设备反汇编](../../datasets/950dt-9582/core/evidence/low.asm)

| 类型 | 4096³ TFLOPS | 8192³ μs | 8192³ TFLOPS | 该档 Cube 标称 TFLOPS | 达成率 |
|---|---:|---:|---:|---:|---:|
| BF16 | 423.33 | 2553.37 | 430.61 | 432 | 99.68% |
| FP8 E4M3 | 802.69 | 1300.17 | 845.67 | 865 | 97.77% |
| FP8 E5M2 | 803.06 | 1300.21 | 845.64 | 865 | 97.76% |
| MXFP8 E4M3 | 842.15 | 1284.44 | 856.02 | 865 | 98.96% |
| MXFP4 E2M1 | 1632.01 | 652.65 | 1684.70 | 1730 | 97.38% |

所有维度均按逻辑元素统计，吞吐 = 2MNK / 时间。普通 FP8 使用单位行列 scale，MX 两侧均为每 32 个元素一组的单位 E8M0 scale。MXFP4 每字节打包两个 E2M1，未测试不带 MX 的 FP4。输入在 CPU 预先生成，所有格式同尺寸共享相同随机 ±1 序列，右矩阵转置，输出 BF16。预处理不计时，算子内部读 scale、回写等开销在内。每个形状的 8×8 输出样本与 CPU 点积转 BF16 完全相同。这里只验证数据路径，不代表真实量化精度。另用正态随机输入测得 FP16 8192³ 为 430.27 TFLOPS，见 [sweep.csv](../../datasets/950dt-9582/core/raw/sweep.csv)。

**为什么要分两种测法**。8192³ 下 MXFP4 相对 BF16 提升 3.91×，但 1024³ 时 MXFP4 仅 136.43 TFLOPS，BF16 达 229.48 TFLOPS。小形状可能受发射、算子调度、数据搬运和分块影响，不能只按峰值比例推算。手写内核改用全 1 输入、FP32 累加、相同 L0C 地址，检查每个输出是否等于 K×重复次数。32 个 AIC 同时执行，以下是同一个 128×128×128 块的稳态测量。

| CANN 反汇编 | 每个 MMAD 等效周期 | 全卡等效 TFLOPS | 折合每核每周期 MAC |
|---|---:|---:|---:|
| MMAD.f162f32 | 512.09 | 432.46 | 约 4096 |
| MMAD.e4m3e4m3 | 256.20 | 864.38 | 约 8192 |
| MMAD_MX.e4m3e4m3 | 256.13 | 864.63 | 约 8192 |
| MMAD_MX.e2m1e2m1 | 128.11 | 1728.70 | 约 16384 |

数据支持 K 方向等效吞吐翻倍。MX 反汇编还包含 `LOAD_L1_TO_L0A_MX_2DV2` 和对应 L0B 指令。这些指令来自手写内核，未对 PyTorch 的内部实现做反汇编。按 32×1.65 GHz×2×4096 得到 432.54 TFLOPS，白皮书取整为 432。差值无须解释为超频。

## 3. 反推小矩阵的 MMAD 周期

把 M、N 按 16 分块，较短边为 a、较长边为 b。z = K/K₀。FP16 先按 K₀=16 拟合，FP8 和 MXFP8 取 32，MXFP4 取 64。对当前编译器生成的同一累加器连续 MMAD 循环，实验得到下面的经验式。

```text
a = min(M, N) / 16
b = max(M, N) / 16
z = K / K₀

a = 1    T = max(a·b·z, 8 + 3z, 11 + (z − 1)·b)
a = 2    T = max(a·b·z, 8 + 3z, 6z)
a ≥ 3    T = max(a·b·z, 8 + 3z)
```

- **拟合**。[rect.csv](../../datasets/950dt-9582/core/raw/rect.csv) 覆盖 M、N 各取 16、32、48、64、96、128，K 取 16、32、64、128，共 144 个形状。最大相对误差 0.071%。[rect.asm](../../datasets/950dt-9582/core/evidence/rect.asm) 显示循环内为同一目标上的 MMAD 和标量循环控制。
- **留出验证**。在测量前将公式保存到 [check_model.py](check_model.py)。随后更换 M、N 的取值组合，并把 K 全部换为 48、80、96、112。[80 个新形状](../../datasets/950dt-9582/core/raw/holdout.csv) 相对误差中位数 0.065%，最大 0.130%。误差按 |预测−实测|/实测计算。
- **低精度交叉检查**。用 K₀ 归一化后，[low.csv](../../datasets/950dt-9582/core/raw/low.csv) 中 3 种精度 × 4 种方块边长 × 3 种 K × 2 种核数，共 72 项最大误差 0.147%。这些点是低精度交叉检查，只有上述 FP16 的 80 个形状是单独留出的验证集。
- **解读**。FP16 的 16×16×128 需要约 32 周期，理想算术量只有 8 周期；32×32×128 为 48 对 32；64×64×128 为 128 对 128。小输出无法完全摊薄连续累加的固定开销。相同 M、N 分别交换时结果近似对称。

公式只描述本机实测范围内对齐、驻留、同目标累加的稳态吞吐。它把循环、相关性、发射限制等合并成有效间隔，无法唯一推断物理流水级数；不要将其外推到非对齐尾块、GEMV、交替累加器或整个图执行时间。

## 4. Vector 依赖与混合指令

[向量内核](simd_mix.asc) · [反汇编](../../datasets/950dt-9582/core/evidence/simd_mix.asm) · [逐组结果](../../datasets/950dt-9582/core/derived/vector_summary.csv)

内层按 8 次展开，FP32 每向量 64 个元素，外层重复 1024、4096、8192 次。1 和 64 个 block 分别测量。64 block 条件下，按标称频率得到以下每 AIV 数据。反汇编核对到 VLOOP、VADD、VMUL、VMULA。每轮把结果写回，检查抽样 lane 与 CPU 参考值。

| 指令 | 单链每次相关更新的等效周期 | 16 条独立链的指令/周期 | 首次到达峰值的实测链数 |
|---|---:|---:|---:|
| VADD.f32 | 3.00 | 2.00 | 4 |
| VMUL.f32 | 4.00 | 2.00 | 8 |
| VMULA.f32 | 4.00 | 1.00 | 4 |

VADD 的 4 链与 5 链分别约 2.00、1.67 条/周期，6 链恢复约 2.00。单链间隔不能直接乘以峰值来定最佳展开数。16 链下 1∶1 混合 ADD+MUL、ADD+MULA、MUL+MULA 的合计吞吐分别为 1.83、1.31、1.33 条/周期。不能按各自孤立峰值相加。混合结果与共享执行或发射资源相容，也受编译排布影响，不能唯一确定端口图。VMULA 是每元素一次乘加，计为两次浮点操作。

## 5. 片上缓存与数据搬运

[白皮书 §4.3.2](https://public-download.obs.cn-east-2.myhuaweicloud.com/ascend/%E6%98%87%E8%85%BE950%20NPU%E6%9E%B6%E6%9E%84%E7%99%BD%E7%9A%AE%E4%B9%A6.pdf#page=26) 描述双计算 Die、统一地址空间、带有局部亲和性的分布式 L2、512 B 缓存行与 128 B 扇区。实机 ABI 和工作集实测共同支持 128 MiB 的容量判断。实验未单独测量缓存行、扇区大小或跨 Die 延迟。

- [固定长度换址](../../datasets/950dt-9582/core/raw/cache.csv)。每次复制 32 MiB，输入和输出一起轮换 1、2、3 组，工作集为 64、128、192 MiB，分别测得 5.84、5.78、3.01 TB/s。16 MiB 分组也会出现更早的下滑，说明有效容量还受地址排布、调度和缓存策略影响。
- [同址长流](../../datasets/950dt-9582/core/raw/sweep.csv)。1 GiB 单输入的 copy 按 1 读 1 写计算为 3.28 TB/s；FP32 add 按 2 读 1 写为 3.42 TB/s。这里是有效字节数，未读硬件 HBM 计数器。缓存命中时可超过标称 4 TB/s。
- [手写 MTE2→UB→MTE3](../../datasets/950dt-9582/core/raw/mte.csv)。512 MiB 单向载荷、32 KiB 分块时，单 AIV 的单槽与双槽为 74.38、140.80 GB/s；64 AIV 是 2.65、3.24 TB/s。双槽从 48 到 64 个 block 只从 3.14 提升到 3.24 TB/s；同一测试下 48 MiB 载荷的双槽从 6.51 升至 7.95 TB/s。说明大工作集先逼近共享访存瓶颈，小工作集仍受益于更多并行度。64 AIV 搬 512 MiB 时，双槽的 4、16、32、64 KiB 分块分别达到 1.40、2.87、3.24、3.30 TB/s。分块和软件流水可影响吞吐，不能把带宽差直接换算成物理总线宽度。

## 6. 对 MegaMoE 的含义

在 4P、64 专家、Top‑8、均匀路由下，每卡 2048 token 平均每个本地专家获得 1024 行。大块的 FP8 GMM 有机会接近 Cube 平台，但专家负载不均、尾块、权重加载和同步都会影响实际时间。评估分块时，先按上面的 T 估算 L0 常驻下限，再单独计算 GM→L1、MTE1、Fixpipe、Vector 和跨卡路径。只有确认重叠的部分才取最大值。不要把单卡 HBM 带宽替代跨卡互联带宽。

以 9.3.0-beta.1 仓库中的 [Combine 去重实现](https://gitcode.com/cann/ops-transformer/blob/9.3.0-beta.1/mc2/mega_moe/op_kernel/arch35/stage/mega_moe_gmm2_combine_dedup.h) 为例，同卡重复命中在本卡先做 FP32 累加再回传。大块 MTE 可能接近带宽上限，因此只增加搬运 block 的边际收益有限；减少重复发送和保持足够的独立累加链值得优先验证。本次单卡实验没有测量远端读写或重跑四卡通信。

### 参考与证据边界

- [华为《昇腾 950 NPU 架构白皮书》](https://public-download.obs.cn-east-2.myhuaweicloud.com/ascend/%E6%98%87%E8%85%BE950%20NPU%E6%9E%B6%E6%9E%84%E7%99%BD%E7%9A%AE%E4%B9%A6.pdf)，表 3-1、图 4-1、表 4-2、§4.3.2 给出公开峰值、存储和拓扑。
- [Ascend C 指针式 SIMD 编程说明](https://www.hiascend.com/en-sg/document/detail/en/CANNCommunityEdition/920/programug/Ascendcopdevg/asc-devkit/docs/en/guide/programming_guide/programming_model/ai_core_simd_programming/c_pointer_programming/c_programming_overview.md)说明架构 3510 的 GM、UB 与寄存器路径。[Mmad API](https://www.hiascend.com/doc_center/source/zh/CANNCommunityEdition/910beta2/API/ascendcopapi/atlasascendc_api_07_0249.html)说明矩阵积累加语义和参数。
- [torch_npu.npu_quant_matmul 接口示例](https://gitcode.com/Ascend/op-plugin/blob/master/docs/zh/custom_APIs/torch_npu/torch_npu-npu_quant_matmul.md)给出 FP8、MX 量化与 FP4 打包的接口约定。
- 实际指令以本次编译后的 .asm 为准。所有推导是这些访问模式下的性能模型，未确认物理执行端口数、发射队列深度、晶体管级实现或未测试指令的行为。
