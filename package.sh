#!/usr/bin/env bash
# 打 macOS .app / zip / dmg（调用共享 tools/release/package-mac.sh）。
# 2026-12 新引擎：交叉目标（默认 arm64）画面正常，不再需要 --native-link；
# --smoke-strict 要求窗口截图验证通过（需要屏幕解锁 + 屏幕录制权限）。
set -euo pipefail
cd "$(dirname "$0")/.."
VER="${VERSION:-0.1.0}"
tools/release/package-mac.sh survivors --name 妖潮问道 --name-en Yaochao --bundle-id com.zangames.yaochao \
  --version "$VER" --exe survivors --category public.app-category.action-games --dmg --smoke 8 --smoke-strict "$@"
