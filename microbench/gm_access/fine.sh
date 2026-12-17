#!/bin/bash
# Run the local pitch sweep in a second, clean prepared directory.
set -eo pipefail
cd "$(dirname "$0")"
source ./checked_run.sh
bash build.sh access > compiler.txt 2>&1 || { tail -n 30 compiler.txt; exit 1; }
for mode in read copy; do
    key=fine_$mode
    python3 -B fine.py --grid "$mode" > "$key.inputs"
    check_idle "$key"
    timeout 180 ./access "$mode" repeat < "$key.inputs" > "$key.csv"
    check_idle "${key}_done"
    test "$(wc -l < "$key.inputs")" -eq "$(($(wc -l < "$key.csv") - 1))"
    echo "$key validated $(wc -l < "$key.inputs") points"
done
