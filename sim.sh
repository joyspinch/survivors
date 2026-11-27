#!/usr/bin/env bash
# 自动挂机仿真：SIM_RUNS=每角色局数 SIM_META=天赋档(0/1/2) SIM_SKILL=bot技巧
set -euo pipefail
cd "$(dirname "$0")"
ZAN_HOME="${ZAN_HOME:-$HOME/Desktop/zan-lang}"
mkdir -p build
"$ZAN_HOME/build/zanc" tests/sim.zan src/game --auto-stdlib --package-project "$ZAN_HOME" -o build/sim 2>&1 \
  | grep -v -E "debug info with an invalid version|duplicate libraries|nounwind|^Optimization report|^  (Escape|ARC|DCE|Devirt):|ZANPKG_MISSING" || true
./build/sim
