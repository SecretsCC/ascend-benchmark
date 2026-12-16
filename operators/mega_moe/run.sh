#!/usr/bin/env bash
set -eo pipefail
cd "$(dirname "$0")"
if [[ -n "${CANN_ROOT:-}" ]]; then
    source "$CANN_ROOT/set_env.sh"
elif [[ -z "${ASCEND_HOME_PATH:-}" ]]; then
    source /usr/local/Ascend/cann/set_env.sh
fi
if [[ -n "${PY_ENV:-}" ]]; then
    export PATH="$PY_ENV/bin:$PATH"
fi
set -u
export PYTHONNOUSERSITE=1 OMP_NUM_THREADS=2 MAX_JOBS=4
export HCCL_CONNECT_TIMEOUT=180 HCCL_EXEC_TIMEOUT=180
grep -Fx 'version=9.3.0-beta.1' "$ASCEND_HOME_PATH/aarch64-linux/ascend_toolkit_install.info"
echo "CANN=$ASCEND_HOME_PATH Python=$(command -v python3)"
mkdir -p results
run_dir=$(mktemp -d "results/$(date +%Y%m%d_%H%M%S)_XXXXXX")
export BENCH_DIR="$PWD/$run_dir"
echo "Logs: $BENCH_DIR"
exec 9>.bench.lock
flock -n 9 || { echo "This benchmark is already running"; exit 2; }
python3 -u launch.py "$@" 2>&1 | tee "$run_dir/run.log"
