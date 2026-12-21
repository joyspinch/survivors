#!/usr/bin/env python3
"""补齐 lang/zh-Hans.json：① loc.py extract --write-pack（代码里 Tx.T/Loc.FOr 的 键→中文）② 数据表动态键（build/langkeys 输出）
③ 逻辑层 Lx.T/Lx.F 调用（loc.py 不认识 Lx，这里自己扫）。用法：python3 scripts/lang_sync.py"""
import json, os, re, subprocess, sys
here = os.path.dirname(os.path.abspath(__file__)); root = os.path.dirname(here)
os.chdir(root)
zan = os.environ.get("ZAN_HOME", os.path.expanduser("~/Desktop/zan-lang"))
pkgs = os.environ.get("ZAN_PACKAGES_DIR", os.path.join(os.path.dirname(zan), "zan-packages-split"))
subprocess.run([f"{zan}/build/zanc", "tests/langkeys.zan", "src/game", "src/view/Achievements.zan", "src/view/Tx.zan",
                "../common/platform/src", "--auto-stdlib", "--package-project", zan, "--pkg-dir", pkgs, "-o", "build/langkeys"],
               check=True, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
pack_path = "lang/zh-Hans.json"
pack = json.load(open(pack_path, encoding="utf-8")) if os.path.exists(pack_path) else {}
out = subprocess.run(["build/langkeys"], capture_output=True, text=True, check=True).stdout
dyn = {}
for ln in out.splitlines():
    if "\t" in ln:
        k, v = ln.split("\t", 1); dyn[k] = v
lx = {}
call = re.compile(r'Lx\.[TF]\("([^"]+)",\s*"((?:[^"\\]|\\.)*)"')
for dp, _, fs in os.walk("src"):
    for f in fs:
        if f.endswith(".zan"):
            for k, v in call.findall(open(os.path.join(dp, f), encoding="utf-8").read()):
                lx[k] = json.loads('"' + v + '"')
conflicts = 0
for src in (dyn, lx):
    for k, v in src.items():
        if k in pack and pack[k] != v:
            print(f"冲突 {k}: {pack[k]!r} vs {v!r}"); conflicts += 1
        pack[k] = v
json.dump(dict(sorted(pack.items())), open(pack_path, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
print(f"zh-Hans.json: {len(pack)} 条（动态 {len(dyn)}，逻辑层 {len(lx)}）")
sys.exit(1 if conflicts else 0)
