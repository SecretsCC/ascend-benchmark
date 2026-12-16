#!/bin/bash
set -eo pipefail
cd "$(dirname "$0")"
source ./setup.sh
grep -E '^(version|innerversion)=' "$ASCEND_HOME_PATH/aarch64-linux/ascend_toolkit_install.info" > build.txt
bisheng --version | head -n 1 >> build.txt
g++ device.cpp -I"$ASCEND_HOME_PATH/include" -L"$ASCEND_HOME_PATH/lib64" -lascendcl -lacl_rt -o probe
for t in bridge mxpipe rotate; do
    echo "Compiling $t"
    bash build.sh "$t" > "$t.build.log" 2>&1 || { tail -30 "$t.build.log"; exit 1; }
done
