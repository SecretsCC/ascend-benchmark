#!/bin/bash
set -eo pipefail
cd "$(dirname "$0")"
source ./checked_run.sh
timeout 480 python3 -B collect.py
