#!/bin/bash
set -eo pipefail
cd "$(dirname "$0")"
source ./setup.sh
exec 9>>"$HOME/.950dt-pilot-${CARD}.lock"
flock -n 9 || exit 3
check_idle() {
    echo "$(date '+%F %T') checking $1"
    python3 guard.py "$1" "$CARD" >/dev/null
}
trap 'python3 guard.py after "$CARD" >/dev/null || echo "CHECK FINAL OCCUPANCY"' EXIT
for phase in "${@:-all}"; do
    if [[ "$phase" == anchor || "$phase" == all ]]; then
        check_idle preflight
        timeout 45 ./probe > device.txt
        cat device.txt
        grep -Fxq "physical_id=$CARD" device.txt
        grep -Fxq 'model=Ascend950DT_9582' device.txt
        grep -Fxq 'CUBE_CORE_NUM=32' device.txt
        grep -Fxq 'VECTOR_CORE_NUM=64' device.txt
        npu-smi info -t common -i "$CARD" | grep -Ei 'Aicore Count|Aicore Freq' >>device.txt
        check_idle R0
        timeout 100 python3 compute.py R0
        for t in bridge mxpipe; do
            check_idle "$t"
            timeout 60 "./$t" > "$t.csv"
        done
        python3 anchor.py
    fi
    if [[ "$phase" == F1 || "$phase" == all ]]; then
        check_idle F1
        timeout 150 python3 compute.py F1
    fi
    if [[ "$phase" == F2 || "$phase" == all ]]; then
        check_idle F2
        timeout 240 python3 compute.py F2
    fi
    if [[ "$phase" == B2 || "$phase" == all ]]; then
        check_idle B2
        timeout 120 ./rotate > rotate.csv
        cat rotate.csv
    fi
done
