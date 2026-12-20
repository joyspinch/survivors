#!/usr/bin/env bash
# 无头冒烟测试：① 纯逻辑（tests/smoke.zan）② 离屏渲染 + 挂机跑完整界面流程（CPU 与 GL 两档）
# 用法：./smoke.sh            退出码 0 = 全部通过
set -uo pipefail
cd "$(dirname "$0")"
ZAN_HOME="${ZAN_HOME:-$(cd "$(dirname "$0")" && while [ "$PWD" != "/" ] && [ ! -d "$PWD/zan-lang" ]; do cd ..; done; [ -d "$PWD/zan-lang" ] && echo "$PWD/zan-lang" || echo "$HOME/Desktop/zan-lang")}"
ZAN_PACKAGES_DIR="${ZAN_PACKAGES_DIR:-$(dirname "$ZAN_HOME")/zan-packages-split}"
ZAN_PKG_ARGS=()
[ -d "$ZAN_PACKAGES_DIR" ] && ZAN_PKG_ARGS=(--pkg-dir "$ZAN_PACKAGES_DIR")
COMMON="${COMMON:-../common}"
# 与 build.sh 相同：新 zanc 的 ZAN_LIB_PATH 替换默认库目录，GUI 测试程序要带上 $ZAN_HOME/build
if [ "$(uname)" = Darwin ] && [ -z "${ZAN_LIB_PATH:-}" ] && command -v xcrun >/dev/null; then
  export ZAN_LIB_PATH="$ZAN_HOME/build:$(xcrun --show-sdk-path)/usr/lib"
fi
FILTER='debug info with an invalid version|duplicate libraries|nounwind|^Optimization report|^  (Escape|ARC|DCE|Devirt):|ZANPKG_MISSING'
mkdir -p build
rm -f build/smoke build/savetest build/achtest build/headless
"$ZAN_HOME/build/zanc" tests/smoke.zan src/game --auto-stdlib --package-project "$ZAN_HOME" "${ZAN_PKG_ARGS[@]}" -o build/smoke 2>&1 | grep -v -E "$FILTER" || true
"$ZAN_HOME/build/zanc" tests/save.zan src/game src/view/Profile.zan "$COMMON/platform/src" --auto-stdlib --package-project "$ZAN_HOME" "${ZAN_PKG_ARGS[@]}" -o build/savetest 2>&1 | grep -v -E "$FILTER" || true
"$ZAN_HOME/build/zanc" tests/ach.zan src/game src/view/Achievements.zan src/view/Tx.zan "$COMMON/platform/src" "$COMMON/steam/src" --auto-stdlib --package-project "$ZAN_HOME" "${ZAN_PKG_ARGS[@]}" -o build/achtest 2>&1 | grep -v -E "$FILTER" || true
"$ZAN_HOME/build/zanc" tests/headless.zan src/game src/view "$COMMON/platform/src" "$COMMON/steam/src" "$COMMON/input/src" --auto-stdlib --package-project "$ZAN_HOME" "${ZAN_PKG_ARGS[@]}" -o build/headless 2>&1 | grep -v -E "$FILTER" || true
./build.sh >/dev/null || { echo "build failed"; exit 1; }
rc=0
# 本地化：语言包一致性（缺键/多余键/占位符/空译文/残留汉字）+ 位图字库覆盖全部语言
python3 -I "$COMMON/platform/tools/loc.py" check lang --langs all --quiet | tail -1 || true
python3 -I "$COMMON/platform/tools/loc.py" check lang --langs all --quiet >/dev/null || { echo "loc check FAIL"; rc=1; }
python3 -I "$COMMON/platform/tools/loc.py" fonts --atlas fonts/atlas-charset.txt lang/*.json >/dev/null || { echo "loc fonts FAIL（先跑 python3 scripts/gen_charset.py）"; rc=1; }
./build/smoke | tee build/smoke-logic.log | tail -8
grep -q "SMOKE LOGIC PASS" build/smoke-logic.log || rc=1
./build/savetest | tail -1 | tee build/savetest.log
grep -q "SAVE TEST PASS" build/savetest.log || rc=1
./build/achtest | tail -1 | tee build/achtest.log
grep -q "ACH TEST PASS" build/achtest.log || rc=1
# 无窗口界面测试（不经 GuiHost，锁屏也能跑）：虚拟手柄走菜单/选角/摇杆/升级/暂停/设置
timeout 180 ./build/headless 2>/dev/null | tail -1 | tee build/headless.log
grep -q "HEADLESS PASS" build/headless.log || rc=1
TMP=$(mktemp -d)
for be in 0 1; do
  out=$(SVV_GL=$be SVV_OFFSCREEN=1280x720 SVV_SMOKE=${SMOKE_SEC:-90} SVV_MUTE=1 SVV_SAVE_DIR="$TMP" ./build/survivors 2>&1 | grep -E "SMOKE (PASS|FAIL)")
  echo "render(gl=$be): $out"
  echo "$out" | grep -q "SMOKE PASS" || rc=1
done
# Steam：假 steam_api 库（common/steam/tests/build，先跑过 common/steam/tests/run.sh）→ Overlay 暂停 + 成就 API 名下发
FAKE="$(cd "$COMMON/steam/tests/build" 2>/dev/null && pwd)/libfake_steam.dylib"
if [ -f "$FAKE" ]; then
  out=$(ZAN_STEAM_LIB="$FAKE" SVV_STEAMTEST=1 SVV_AUTO=2 SVV_OFFSCREEN=1280x720 SVV_MUTE=1 SVV_SAVE_DIR="$TMP/st" timeout 90 ./build/survivors 2>&1 | grep -E "STEAMTEST")
  echo "steam(fake): $out"; echo "$out" | grep -q "STEAMTEST PASS" || rc=1
else echo "steam(fake): 跳过（无假库）"; fi
# 逐语言短巡演（缺键报告必须为空、无缺字形）：较慢，SMOKE_LANGS=1 时才跑
if [ "${SMOKE_LANGS:-0}" = "1" ]; then scripts/tour_lang.sh || rc=1; fi
rm -rf "$TMP"
[ $rc -eq 0 ] && echo "ALL SMOKE PASS" || echo "SMOKE FAILED"
exit $rc
