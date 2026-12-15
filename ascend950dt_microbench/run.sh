#!/bin/bash
# Fresh output tree on each run. Do not overwrite the recorded measurements.
set -eo pipefail
cd "$(dirname "$0")"
export CARD="${CARD:-6}"
[[ "$CARD" =~ ^[0-7]$ ]] || { echo "CARD must identify one physical 950DT"; exit 2; }
exec 9>".card-$CARD.lock"
flock -n 9 || { echo "Card $CARD already in use by this benchmark"; exit 2; }
mkdir -p runs
run=$(mktemp -d "runs/$(date +%Y%m%d_%H%M%S)_XXXXXX")
cp *.asc *.cpp *.py *.sh "$run/"
cd "$run"
echo "Run directory: $PWD"
if [[ "${1:-}" == "--check-only" ]]; then
    source ./env.sh
    check_card preflight
    exit
fi
bash probe.sh
source ./env.sh
for name in cube rect holdout low simd simd_mix mte; do
    bash build.sh "$name" > "$name.build.log" 2>&1
    llvm-objcopy --dump-section ".aicore_binary=$name.o" "$name" "$name.copy.elf"
    llvm-objdump -d "$name.o" > "$name.asm"
    check_card "$name"
    "./$name" > "$name.csv"
done
for name in sweep quant cache; do
    check_card "$name"
    python3 "$name.py" | tee "$name.log"
done
python3 analyze.py | tee analysis.log
"${PLOT_PYTHON:-python3}" plot.py
echo "Completed in $PWD"
