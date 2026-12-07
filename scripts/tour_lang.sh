#!/usr/bin/env bash
# 多语言短巡演：每种语言（含 qps 伪本地化）跑一遍，截图到 build/shots-<lang>/，并检查运行期缺键报告为空。
# 用法：scripts/tour_lang.sh [lang ...]   （默认 qps + 10 种语言）
set -uo pipefail
cd "$(dirname "$0")/.."
mkdir -p /tmp/svv-qps; python3 -I ../common/platform/tools/loc.py pseudo lang --out /tmp/svv-qps/qps.json >/dev/null
LANGS=("$@"); [ ${#LANGS[@]} -eq 0 ] && LANGS=(qps zh-Hans zh-Hant en ja ko ru de fr es pt-BR)
rc=0
for L in "${LANGS[@]}"; do
  D="build/shots-$L"; rm -rf "$D"; mkdir -p "$D"
  EXTRA=(SVV_TOUR_SHORT=1); [ "$L" = qps ] && EXTRA=(SVV_TOUR_SHORT=1 ZAN_LANG_DIR=/tmp/svv-qps)
  out=$(env "${EXTRA[@]}" ZAN_LANG="$L" SVV_GL=0 SVV_OFFSCREEN=1280x720 SVV_SAVE_DIR="$D" SVV_MUTE=1 SVV_TOUR="$PWD/$D" SVV_TOUR_SHORT=1 timeout 300 ./build/survivors 2>&1 | grep -E "^loc-missing")
  n=$(ls "$D"/*.bmp 2>/dev/null | wc -l | tr -d ' ')
  for f in "$D"/*.bmp; do sips -s format png "$f" --out "${f%.bmp}.png" >/dev/null 2>&1 && rm "$f"; done
  echo "$L: shots=$n  $out"
  echo "$out" | grep -q "loc-missing 0 " || rc=1
  echo "$out" | grep -q "glyphMissing=0 " || rc=1
done
exit $rc
