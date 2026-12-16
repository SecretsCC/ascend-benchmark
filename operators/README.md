# 算子覆盖计划

当前基线只有[单卡 MoE 组件](moe_components/README.md)和[四卡 MegaMoE Prefill](mega_moe/README.md)两组算子实验。GEMM、内存复制和向量微基准另见 [core](../microbench/core/README.md)。

[coverage.csv](coverage.csv) 来自 [ops-transformer 的 Ascend 950 清单](https://gitcode.com/cann/ops-transformer/blob/4b7e4d81881a29bb66e3c76e541a5175c236b89e/docs/zh/ascend950_op_list.md)，快照 `4b7e4d818`。169 个目录含版本、反向和示例。这个索引描述可研究的对象，不保证每个入口在当前 950DT 机器、软件包或输入规格上可用。

- `priority` 是面向 MoE 推理与长上下文的建议排期。P0 有 12 个切入点，P1 有 27 个后续候选。其余按目标模型热点选择。
- `related_suite` 表示仓库里有可参考的实验，空白表示尚未建立映射。有关联也不能推定所有形状均通过验证。
- `first_experiment` 记录首个有区分度的对照。可按 `upstream_path` 在同版本 ops-transformer 中定位接口说明。

## 首批对照

| 方向 | 入口 | 重点 |
|---|---|---|
| 专家计算 | grouped_matmul、grouped_matmul_swiglu_quant_v2 | 固定总行数，扫描空组、尾块、热点，评估融合带来的写回节省 |
| 路由与归约 | moe_fused_topk、moe_init_routing_v4、moe_finalize_routing_v2 | 固定 logits、专家映射和路由权重，分别核对命中集合、排列和加权输出 |
| 专家通信 | moe_distribute_dispatch_v3、moe_distribute_combine_v3、mega_moe | 复用同一份路由，控制拓扑、去重粒度和分块 |
| 注意力 | flash_attention_score、fused_infer_attention_score | 分开测 Prefill 与 Decode，保留变长和长 KV 负载 |
| KV 缓存 | gather_pa_kv_cache、kv_rms_norm_rope_cache | 比较连续页和随机页，验证尾页有效区间与位置编码 |

每个家族优先保留独立金标、未见形状和同版库对照。新增基准请按[开发指南](../CONTRIBUTING.md)登记。
