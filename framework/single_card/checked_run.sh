#!/bin/bash
# Source from a fresh staged suite. Use the same lock as the reference run.
set -eo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
source ./setup.sh
exec 9>>"$HOME/.950dt-pilot-${CARD}.lock"
flock -n 9 || { echo "Device lock is busy" >&2; exit 3; }
test ! -e occupancy.jsonl || { echo "Use a fresh directory" >&2; exit 2; }
export PYTHONOPTIMIZE=0
check_idle() {
    # EXIT invokes this function in an OR list, which suppresses Bash errexit.
    python3 -B guard.py "$1" "$CARD" >/dev/null || return "$?"
    echo "$(date '+%F %T') $1 idle"
}
check_idle initial
trap 'rc=$?; check_idle after || rc=4; exit "$rc"' EXIT
grep -E '^(version|innerversion)=' "$ASCEND_HOME_PATH/aarch64-linux/ascend_toolkit_install.info" > build.txt
bisheng --version | head -n 1 >> build.txt
shopt -s nullglob
sha256sum *.asc *.cpp *.py *.sh > sources.sha256
g++ device.cpp -I"$ASCEND_HOME_PATH/include" -L"$ASCEND_HOME_PATH/lib64" -lascendcl -lacl_rt -o probe
check_idle probe
timeout 45 ./probe > device.txt
grep -Fxq "physical_id=$CARD" device.txt
grep -Fxq 'model=Ascend950DT_9582' device.txt
grep -Fxq 'CUBE_CORE_NUM=32' device.txt
grep -Fxq 'VECTOR_CORE_NUM=64' device.txt
npu-smi info -t common -i "$CARD" | grep -Ei 'Aicore Count|Aicore Freq' >>device.txt
grep -Eq 'Aicore Freq.*: *1650 *$' device.txt
cat device.txt
