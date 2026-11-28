#!/usr/bin/env bash
# 打 macOS .app / zip / dmg（调用共享 tools/release/package-mac.sh）。
# 默认 --native-link：2026-11-27 实测，zanc 交叉目标（package-mac.sh 默认路径，arm64 与 x64 都一样）打出的 .app
# 能启动、能过 --smoke，但窗口始终被 GuiHost 判为不可见、Render 从不调用（画面空白）；本机链接的 .app 正常渲染（GL）。
# 代价：只出本机架构（arm64）。PACKAGE_CROSS=1 恢复交叉目标/universal。
set -euo pipefail
cd "$(dirname "$0")/.."
VER="${VERSION:-0.1.0}"
EXTRA=(--native-link)
[ "${PACKAGE_CROSS:-0}" = "1" ] && EXTRA=()
tools/release/package-mac.sh survivors --name 妖潮问道 --name-en Yaochao --bundle-id com.zangames.yaochao \
  --version "$VER" --exe survivors --category public.app-category.action-games --dmg --smoke 8 "${EXTRA[@]}" "$@"
