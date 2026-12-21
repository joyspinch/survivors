#!/usr/bin/env python3
"""扫描 src/ 里所有字符串字面量中的非 ASCII 字符，生成 src/view/Charset.zan（位图字库的字表）。
GL 后端在 macOS 上文字管线失效（见 DESIGN.md 引擎需求），游戏改用启动时烘焙的位图字库，
所以新增界面文案后需重新运行本脚本：python3 scripts/gen_charset.py"""
import os, re
root = os.path.join(os.path.dirname(__file__), '..', 'src')
chars = set()
for dp, _, fs in os.walk(root):
    for f in fs:
        if not f.endswith('.zan') or f == 'Charset.zan':
            continue
        src = open(os.path.join(dp, f), encoding='utf-8').read()
        for lit in re.findall(r'"((?:[^"\\\n]|\\.)*)"', src):
            for ch in lit:
                if ord(ch) > 127:
                    chars.add(ch)
# 手柄按钮提示（Zan.Gamepad 的 GamepadGlyph 标签，如 × ○ □ △ ↑ ↓ − ）
for glyph in [os.path.join(root, '..', '..', '..', 'zan-packages-split', 'zan-gamepad', 'src', 'Zan', 'Gamepad', 'GamepadGlyph.zan'),
              os.path.join(root, '..', '..', 'common', 'platform', 'src', 'Loc.zan')]:   # Loc.NativeName：设置里的语言名
  if os.path.exists(glyph):
    for lit in re.findall(r'"((?:[^"\\\n]|\\.)*)"', open(glyph, encoding='utf-8').read()):
        chars.update(ch for ch in lit if ord(ch) > 127)
# 全部语言包（10 种语言：假名、谚文、西里尔、拉丁重音…）
langdir = os.path.join(root, '..', 'lang')
for f in sorted(os.listdir(langdir)) if os.path.isdir(langdir) else []:
    if f.endswith('.json'):
        for v in __import__('json').load(open(os.path.join(langdir, f), encoding='utf-8')).values():
            chars.update(ch for ch in v if ord(ch) > 127)
# 伪本地化（loc.py pseudo）用到的重音字母，便于 qps 巡演时也能看清字
chars.update("ƤàƀçðéƒĝĥîĵķļɱñöþǫŕšţûṽŵẋýžÀƁÇÐÉƑĜĤÎĴĶĻṀÑÖÞǪŔŠŢÛṼŴẊÝŽ")
extra = "，。：；！？、（）「」《》·—…％＋－×÷①②③④⑤零一二三四五六七八九十百千万亿"
chars.update(extra)
s = ''.join(sorted(chars))
out = os.path.join(root, 'view', 'Charset.zan')
with open(out, 'w', encoding='utf-8') as fh:
    fh.write('namespace Svv;\n\n// 由 scripts/gen_charset.py 生成，勿手改。位图字库字表（ASCII 另行全量烘焙）。\n')
    fh.write('public class Charset {\n    public static string All = "' + s + '";\n}\n')
# loc-fonts --atlas 用的码点清单（第 2 行空格分隔；ASCII 由运行期另行烘焙）
atlas = os.path.join(root, '..', 'fonts', 'atlas-charset.txt')
os.makedirs(os.path.dirname(atlas), exist_ok=True)
with open(atlas, 'w', encoding='utf-8') as fh:
    fh.write('survivors bitmap font atlas (src/view/Font.zan bakes ASCII 32-126 + these code points)\n')
    fh.write(' '.join(str(ord(c)) for c in s) + '\n')
print(len(s), 'chars ->', out)
