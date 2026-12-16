#!/bin/bash
set -eo pipefail
cd "$(dirname "$0")"
: "${ASCEND_HOME_PATH:?Load the CANN 9.3 toolkit first}"
for prog in peer ping fanout validate ticks unseen; do
  bash build.sh "$prog"
  llvm-objcopy --dump-section ".aicore_binary=$prog.o" "$prog" "$prog.copy.elf"
  llvm-objdump -d "$prog.o" > "$prog.asm"
done
run_checked() {
  python3 guard.py "$1" "$2" > "$2.csv" 2> "$2.log"
  echo DONE >> "$2.log"
}
for mode in vmmcheck latency sweep pong ticks holdout; do
  run_checked 6,7 "$mode"
done
for mode in crosscheck unseen; do
  run_checked 0,1 "$mode"
done
run_checked 0,1,6,7 fanout
python3 -B summarize.py
python3 -B plot.py
