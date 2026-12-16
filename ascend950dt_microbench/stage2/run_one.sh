#!/usr/bin/env bash
set -eo pipefail
cd "$(dirname "$0")"
source ./env.sh
exec 9>".device-$ASCEND_RT_VISIBLE_DEVICES.lock"
flock -n 9 || exit 2
bash build.sh "$1"
llvm-objcopy --dump-section ".aicore_binary=$1.o" "$1" "$1.copy.elf"
llvm-objdump -d "$1.o" > "$1.asm"
check_card "$1"
"./$1" > "$1.csv"
