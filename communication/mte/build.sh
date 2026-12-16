#!/bin/bash
set -eo pipefail
: "${ASCEND_HOME_PATH:?Load CANN first}"
a="$ASCEND_HOME_PATH/aarch64-linux/asc/include"
bisheng -xasc --npu-arch=dav-3510 -DASC_DEVKIT_MAJOR=9 -std=c++17 -O3 -w \
  -I"$a" -I"$a/basic_api" -I"$a/interface" -I"$ASCEND_HOME_PATH/include" \
  -L"$ASCEND_HOME_PATH/lib64" "$1.asc" -o "$1" \
  -lascendc_runtime -lascendcl -lacl_rt -lruntime -lplatform -ltiling_api -ldl -lstdc++ -lpthread -lm
