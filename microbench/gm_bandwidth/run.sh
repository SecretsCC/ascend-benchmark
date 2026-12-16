#!/bin/bash
set -eo pipefail
cd "$(dirname "$0")"
source ./checked_run.sh
bash build.sh stream > compiler.txt 2>&1 || { tail -n 35 compiler.txt; exit 1; }
for mode in copy read write; do
    check_idle "$mode"
    timeout 180 ./stream "$mode" > "$mode.csv"
    echo "$mode validated $(($(wc -l < "$mode.csv") - 1)) payloads"
done
