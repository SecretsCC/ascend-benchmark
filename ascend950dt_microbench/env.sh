#!/bin/bash
set -eo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
if [[ -n "${CANN_ROOT:-}" ]]; then
    source "$CANN_ROOT/set_env.sh"
elif [[ -z "${ASCEND_HOME_PATH:-}" ]]; then
    source /usr/local/Ascend/cann/set_env.sh
fi
if [[ -n "${PY_ENV:-}" ]]; then
    export PATH="$PY_ENV/bin:$PATH"
fi
for visible in "${ASCEND_RT_VISIBLE_DEVICES-all}" "${ASCEND_VISIBLE_DEVICES-all}"; do
    if [[ "$visible" != all && ",$visible," != *",${CARD:-6},"* ]]; then
        echo "Requested CARD is outside the visible device list" >&2
        exit 2
    fi
done
export OMP_NUM_THREADS=2 PYTHONNOUSERSITE=1 ASCEND_RT_VISIBLE_DEVICES=${CARD:-6}
export PYTHONUNBUFFERED=1
check_card() {
    python3 idle.py "$ASCEND_RT_VISIBLE_DEVICES" "$1" | tee -a checks.log
}
