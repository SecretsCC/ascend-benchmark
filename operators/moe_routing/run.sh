#!/bin/bash
set -eo pipefail
cd "$(dirname "$0")"
source ./checked_run.sh
for op in gate_up down; do
    check_idle "$op"
    timeout 220 python3 -B measure.py "$op"
done
