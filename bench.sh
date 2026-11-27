#!/usr/bin/env bash
# 同屏实体上限基准。窗口模式需要窗口在前台可见（被遮挡时 GuiHost 不调用 Render，基准不会推进）。
# 结果：build/bench-<标签>.txt，并复制到 bench/
set -uo pipefail
cd "$(dirname "$0")"
./build.sh >/dev/null || exit 1
mkdir -p bench
TMP=$(mktemp -d)
run() { # 标签 环境...
  local label=$1; shift
  env "$@" SVV_BENCH="$label" SVV_SAVE_DIR="$TMP" SVV_MUTE=1 timeout 400 ./build/survivors >/dev/null 2>&1
  if [ -f "build/bench-$label.txt" ]; then cp "build/bench-$label.txt" bench/; cat "build/bench-$label.txt"; else echo "$label: 未完成（窗口不可见？）"; fi
}
run gl-window SVV_GL=1
run cpu-window SVV_GL=0
run gl-offscreen-1280x720 SVV_GL=1 SVV_OFFSCREEN=1280x720
run cpu-offscreen-1280x720 SVV_GL=0 SVV_OFFSCREEN=1280x720
run cpu-offscreen-2560x1440 SVV_GL=0 SVV_OFFSCREEN=2560x1440@2
rm -rf "$TMP"
