#!/bin/bash
set -eo pipefail
cd "$(dirname "$0")"
bash build.sh peer
llvm-objcopy --dump-section .aicore_binary=peer.o peer peer.copy.elf
llvm-objdump -d peer.o >peer.asm
python3 guard.py "$1" "$2" > "$2.csv"
