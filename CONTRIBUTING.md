# 开发指南

新实验先写下它能改变哪项实现选择。比如验证“多一个 AIV 是否值得”，固定有效数据量、目标地址分布和同步方式，分别测单 AIV、双 AIV 和真实算子。如果每核数据量固定而总量翻倍，也要在报告中明确。

## 放在哪里

| 测试对象 | 路径 | 参考实现 |
|---|---|---|
| 指令、缓存、流水、同步 | `microbench/<主题>/` | [单卡流水](microbench/pipeline/README.md) |
| 远端读写、集合通信、资源争用 | `communication/<主题>/` | [HCCL](communication/hccl/README.md) |
| 独立及融合算子 | `operators/<算子家族>/` | [MoE 组件](operators/moe_components/README.md) |
| 通用环境与空闲检查 | `framework/` | [单卡探测](framework/single_card/) |
| 归档数据、配置及反汇编 | `datasets/` | [分类与迁移](datasets/README.md) |

将成本模型与对应实验放在一起，保持来源可追溯。等多个家族需要复用时再抽成共享模块。目录按测试对象命名，避免用实验轮次或日期命名测试代码。

## 新增一组测试

1. 在对应目录添加 README、采集入口和独立的离线分析脚本。看 [HCCL 聚合代码](communication/hccl/aggregate.py) 和 [七轮时延校验](operators/moe_components/check_samples.py)。离线脚本只从当前目录读写，用 Python 标准库即可运行。采集入口先检查设备，保留可见卡限制，不自动切换到其他机器。
2. 记录设备型号、软件精确版本、源码版本、编译参数、输入形状与分布、dtype、布局、种子、分块和计时边界。分布式实验再记录匿名拓扑和逐 rank 样本。发布前去掉地址、账号、凭据与私有负载。
3. 在独立运行目录验证精度与性能。新算子要写明独立参考、有效元素、容差和特殊值。没有金标时明确限制。保存预热次数、每轮调用次数、原始计时与摘要。把收集失败、精度失败以及异常诊断与正式样本分开。
4. 按[数据规范](datasets/README.md)注册基线。在 [catalog.json](datasets/catalog.json) 添加稳定 ID、源目录、卡数、CANN、指标与有序的 `offline` 脚本列表。脚本应从原始文件生成同名派生表，或像 MoE 组件一样直接验证样本。当前 `prepare` 复制一级目录下的源码和说明，并展开共享脚本链接。用 `inputs` 声明额外配置文件，`evidence_inputs` 仅在离线复算时复制归档的环境记录。引入子目录或其他输入格式时同步扩展 `stage()` 和测试。
5. 在首页增加一个“问题 → 方法 → 数据”的入口，标明支持范围、反例与不适用的拓扑。新测试可先贡献代码和计划，实际数据通过校验后再登记为已测。

## 提交前检查

```bash
python3 bench.py verify
python3 bench.py reproduce
python3 -m unittest discover -s tests
git diff --check
```

需要上机时从仓库根目录运行 `python3 bench.py prepare pipeline`，进入打印的新目录，按对应测试说明执行。该命令只生成副本，不启动硬件。核对卡号、可用空间和版本，目录内文件锁不能跨目录或跨用户预约设备。保留原始运行目录，确认新基线后再显式归档。

PR 中说明基线与候选的差异、精度结果、收益和退化、环境变化及未验证的场景。只做目录迁移时，对比原始文件摘要并运行离线复算。不要将已有结果写成新硬件复测。
