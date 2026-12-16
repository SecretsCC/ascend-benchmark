#!/bin/bash
source "$(dirname "$0")/env.sh"
g++ device.cpp -I"$ASCEND_HOME_PATH/include" -L"$ASCEND_HOME_PATH/lib64" -lascendcl -lacl_rt -o device
check_card device
./device | tee device.txt
grep -qx "physical_id=$ASCEND_RT_VISIBLE_DEVICES" device.txt
grep -qx 'model=Ascend950DT_9582' device.txt
npu-smi info -t common -i "$ASCEND_RT_VISIBLE_DEVICES" | grep -Ei 'Aicore Count|Aicore Freq' >> device.txt
grep -E '^(version|innerversion)=' "$ASCEND_HOME_PATH/aarch64-linux/ascend_toolkit_install.info" >> device.txt
grep -E '^(SoC_version|NpuArch|cube_core_cnt|vector_core_cnt|memory_size|memory_bandwidth|l2_size|cube_freq|vec_freq|cube_m_size|cube_k_size|cube_n_size|l0_a_size|l0_b_size|l0_c_size|l1_size|ub_size|vector_reg_width|ubbank_num|ubbank_group_num|DT_FLOAT8_E4M3FN|DT_FLOAT4_E2M1)=' "$ASCEND_HOME_PATH/aarch64-linux/data/platform_config/Ascend950DT_9582.ini" > platform.txt
