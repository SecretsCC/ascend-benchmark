#!/bin/bash
set -eo pipefail
: "${CARD:?Choose an idle physical card before starting}"
: "${CANN_ROOT:?Set CANN_ROOT to CANN 9.3.0 B066}"
: "${PY_ENV:?Set PY_ENV to a torch 2.12.0+cpu and torch_npu 2.12.0.post2 environment}"
[[ "$CARD" =~ ^[0-7]$ ]]
source ./env.sh
grep -Fxq 'innerversion=V100R001C13B066' "$ASCEND_HOME_PATH/aarch64-linux/ascend_toolkit_install.info"
export OMP_NUM_THREADS=2 OPENBLAS_NUM_THREADS=2 MKL_NUM_THREADS=2 PYTHONNOUSERSITE=1
export PYTHONUNBUFFERED=1 PYTHONDONTWRITEBYTECODE=1
test "$ASCEND_RT_VISIBLE_DEVICES" = "$CARD"
test -x "$PY_ENV/bin/python3"
test "$(command -v python3)" = "$PY_ENV/bin/python3"
