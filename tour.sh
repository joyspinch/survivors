#!/usr/bin/env bash
# 巡演截图：标题/选角/洞府 → 挂机对局各阶段（升级、宝箱、事件、首领）→ 结算，输出 build/shots/*.png
# 默认离屏渲染（不依赖窗口是否可见）；TOUR_WINDOW=1 改为真实窗口。
set -uo pipefail
cd "$(dirname "$0")"
./build.sh >/dev/null || exit 1
rm -rf build/shots && mkdir -p build/shots
TMP=$(mktemp -d)
if [ "${TOUR_WINDOW:-0}" = "1" ]; then OFF=""; else OFF="1280x720"; fi
SVV_OFFSCREEN="$OFF" SVV_SAVE_DIR="$TMP" SVV_MUTE=1 SVV_TOUR="$PWD/build/shots" timeout 600 ./build/survivors 2>&1 | grep "^shot"
for f in build/shots/*.bmp; do sips -s format png "$f" --out "${f%.bmp}.png" >/dev/null && rm "$f"; done
rm -rf "$TMP"
ls build/shots
