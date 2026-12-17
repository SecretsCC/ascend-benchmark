#!/bin/bash
set -eo pipefail
cd "$(dirname "$0")"
source ./checked_run.sh
bash build.sh access > compiler.txt 2>&1 || { tail -n 30 compiler.txt; exit 1; }
python3 -B collect.py
