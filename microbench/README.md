# 单卡微架构

- [core](core/README.md) 研究 L0 驻留 MMAD、Vector 指令依赖、工作集和完整 GEMM。用于估算计算下限和检查数据通路。
- [pipeline](pipeline/README.md) 将加载、计算、回写和同步组合起来，测量双缓冲、Fixpipe、AIC/AIV 配对、索引和同步。用于检查独立通路的峰值能否在流水中保持。

选择分块时，先用 [MMAD 经验式](core/REPORT.md) 排查计算开销，再用[单组和全卡带宽表](pipeline/README.md#片上搬运带宽)估计搬运时间。只有在相同数据依赖和资源使用条件下得到验证的重叠才能用于整算子估时。

两个目录共用 [single_card](../framework/single_card/) 的设备查询、空闲检查和环境脚本。若要把用例单独搬到开发机，先用 `python3 bench.py prepare core` 或 `python3 bench.py prepare pipeline` 生成带完整脚本的副本。
