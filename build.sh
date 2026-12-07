#!/usr/bin/env bash
# 编译《妖潮·问道》。用法：./build.sh [额外 zanc 参数...]   输出：build/survivors（可用 OUT= 覆盖）
set -euo pipefail
cd "$(dirname "$0")"
ZAN_HOME="${ZAN_HOME:-$HOME/Desktop/zan-lang}"
OUT="${OUT:-build/survivors}"
mkdir -p "$(dirname "$OUT")"
# 共享层（只读引用）：common/platform/src（存档/设置/显示/本地化）、common/steam/src、common/input/src（手柄）
COMMON="${COMMON:-../common}"
# common/input、common/platform 在 macOS 上 [DllImport("objc")]；交叉目标（tools/release 的 --target macos-*）工具链不带 libobjc，用 SDK 里的
if [ "$(uname)" = Darwin ] && [ -z "${ZAN_LIB_PATH:-}" ] && command -v xcrun >/dev/null; then
  # 新版 zanc 里 ZAN_LIB_PATH 会替换默认库目录，所以把 $ZAN_HOME/build（libzan_gui 等）也带上
  export ZAN_LIB_PATH="$ZAN_HOME/build:$(xcrun --show-sdk-path)/usr/lib"
fi
"$ZAN_HOME/build/zanc" src "$COMMON/platform/src" "$COMMON/steam/src" "$COMMON/input/src" --auto-stdlib --package-project "$ZAN_HOME" --embed lang=lang "$@" -o "$OUT" 2>&1 \
  | grep -v -E "debug info with an invalid version|duplicate libraries|nounwind|^Optimization report|^  (Escape|ARC|DCE|Devirt):|ZANPKG_MISSING" || true
test -x "$OUT"
echo "built $OUT"
