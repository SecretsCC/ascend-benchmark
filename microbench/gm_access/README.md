# 950DT 单卡 GM 访问模式与带宽回落

[实验结论](REPORT.md) · [实测点](../../datasets/950dt-9582/gm_access/derived/summary.csv) · [原始计时](../../datasets/950dt-9582/gm_access/raw/) · [采集记录](../../datasets/950dt-9582/gm_access/evidence/)

前一组[单卡搬运爬坡](../gm_bandwidth/REPORT.md)在 112、144、224、448 MiB 观察到回落。本组用三种实验区分总载荷、并行度、块长、整体地址平移和核间起始地址间距的影响。所有点都在一张卡的 GM 和 UB 之间搬运。

| 组 | 固定条件与变量 | 离线结果 |
|---|---|---|
| scale 核数 | 每块 32 KiB，22 档总载荷，每档测试 1、2、4、8、16、32、64 AIV | [各核数带宽](../../datasets/950dt-9582/gm_access/derived/cores.csv) · [相邻载荷对比](../../datasets/950dt-9582/gm_access/derived/dips.csv) |
| scale 分块 | 64 AIV，11 档总载荷，块长 4、8、10、16、32、64 KiB，与核数扫描的交集只跑一次 | [各分块带宽](../../datasets/950dt-9582/gm_access/derived/tiles.csv) |
| layout 与 repeat | 64 AIV、32 KiB 分块，连续分片、起始偏移、核间间距、交错访问。第二批另启进程并改变打乱顺序的种子，Copy 交换输入输出缓冲分配次序 | [逐项对照](../../datasets/950dt-9582/gm_access/derived/contrasts.csv) · [两批结果](../../datasets/950dt-9582/gm_access/derived/replication.csv) |

## 如何隔离核间距的影响

连续分片时，以字节为单位，核 i 第 j 个分块的起点为 `base + offset + i × (D/C + pad) + j × tile`。D 为一次调用的单张量有效载荷，C 为核数。输入和输出的 offset 和 pad 分开记录。pad 是核间未使用的间隙，不计入带宽分子，不增加任何核的有效搬运量或指令块数。各对照组的地址轮换间距、轮换组数与轮内次数固定。核间间距变化会改变实际访问的地址集合。

| 标签 | 操作 | 对比基准 |
|---|---|---|
| base | C 核连续等分 D | 同一载荷的标准布局 |
| shift32、shift4k、shift32k、shift1m | 所有核一同移动 32 B、4 KiB、32 KiB 或 1 MiB，保持间距 | base |
| pad32、pad256、pad4k、pad32k、pad64k | 相邻核的分片间增加 32 B 至 64 KiB 间隙 | base |
| src32k、dst32k | Copy 只改输入或只改输出间距 | base |
| stripe2 至 stripe64 | 每 G 个核交错领取相邻块，每核步长 G × tile，覆盖同一稠密张量 | base |
| minus、plus | 以 D−2 MiB 和 D+2 MiB 连续等分作邻点 | 中心点两侧 |
| force | 载荷固定在 D−2 MiB，每核间增加 32 KiB，恢复 D 的原始间距 | minus |
| escape | 载荷仍为 D−2 MiB，间隙改为 64 KiB，间距与 D+2 MiB 相同 | force |

例如 144 MiB 均分给 64 核时，相邻核起点相隔 2304 KiB。142 MiB 的自然间距是 2272 KiB。保持 142 MiB 的指令数和数据量，依次使用 0、32、64 KiB 的间隙，就能分别测试 2272、2304、2336 KiB 三种间距。128、256、512 MiB 用作没有明显回落的对照。交错访问改变访问顺序，单纯 padding 需要可容纳空隙的数据布局，两者的代价不能等同。

## 计时和校验

- `read` 使用 MTE2，计时分支不写回。每不超过四块做一次复用屏障，64 KiB 分块仅有两个槽。`write` 使用 MTE3，含一次向量填充和同步。`copy` 使用双缓冲 MTE2 与 MTE3。每核最后一块按剩余字节发出，10 KiB 不能整除的配置记录真实尾块。64 KiB 单读同时改变了块长和槽数。
- 各模式、各阶段独立进程。每个活跃流轮换至少 512 MiB，至少两组地址。每轮以打乱的顺序测试，先预热一整圈，ACL Event 计时覆盖整数圈且至少 8 次调用。七个单次均时取中位数。读、写的有效 GB/s 为 `D / (时间 µs × 1000)`，Copy 分子为 2D。该口径不代表已测到物理 HBM 事务数。
- 计时外清零最后一个轮换槽，重跑该槽的一次完整调用。逐字核验有效数据及输出核间隙，单读只在校验时启用 UB 回写。验证覆盖一个完整槽，没有逐槽检查整圈。单写使用核号生成期望结果。原始 CSV 保留核数、分块、偏移、间隙、轮内次数、校验字节数和轮次顺序。
- 差异按同一阶段中两个带宽中位数之比减 1 计算。两批方向相同只代表变化可重复。表中 wins 为同一轮序号中候选点更快的次数，同轮内部按打乱的顺序串行执行，不能据此推导独立样本显著性。

## 复算和复测

在仓库根目录运行 `python3 bench.py reproduce gm_access`，只需 Python 标准库。上机使用 Linux、Ascend950DT_9582、CANN 9.3.0 B066。导出已获准的空闲物理卡号 `CARD`、工具链目录 `CANN_ROOT` 与 `PY_ENV`，再从根目录执行以下命令。

```bash
set -e
work=$(python3 bench.py prepare gm_access)
cd "$work"
bash run.sh
python3 -B analyze.py
```

设备探针核对逻辑 0 到物理卡的映射。每个方向开始和结束都连续采样两次。只有两端检查均为空闲时，采集器才将该批 CSV 写入正式目录。默认遇到占用立即停止。可通过 `ACCESS_WAIT_S` 指定遇到占用后的累计等待秒数，被拒绝的记录保存在单独的检查目录，不参与复算。

## 附加实验 · 448 MiB 附近的核间距

**仅提供复测入口。** 主扫描完成后，指定设备在附加实验的空闲检查中持续被占用，本轮没有这组加密数据。该脚本独立于主扫描，不计入 1097 条测量记录。

在另一个新副本中保持 64 AIV、32 KiB 分块、每方向两个地址组、464 MiB 轮换间距。分别固定搬运 432 MiB 和 440 MiB，以 8 KiB 为步长改变相邻 AIV 的起点间距。7040 到 7296 KiB 共 33 个点，覆盖 446 MiB 与 448 MiB 连续分片的自然间距 7136、7168 KiB。单读改变输入，Copy 同时改变输入和输出。各点的有效搬运量不会因间隙增加而增大。

从仓库根目录执行。该脚本有单独的前后占用检查，遇到占用即终止。

```bash
set -e
work=$(python3 bench.py prepare gm_access)
cd "$work"
bash fine.sh
python3 -B fine.py
```
