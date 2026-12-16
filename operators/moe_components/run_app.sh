#!/bin/bash
set -eo pipefail
cd "$(dirname "$0")"
source ./env.sh
exec 9>".device-$ASCEND_RT_VISIBLE_DEVICES.lock"
flock -n 9 || exit 2
check_card "$1"
python3 app.py "$1"
