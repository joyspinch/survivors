# 妖潮·问道

原创国风"弹幕幸存者"：修士独身渡妖潮——自动攻击、升级三选一、法器进化、符咒合成（两件合一腾出法器格），局外以灵石修天赋与五行灵根。15 分钟一局，终局首领「赤面山魈」。

全部美术（几何 + 粒子 + 水墨）与音效（合成器 + 古筝拨弦）均为程序化生成，零外部素材。用 Zan 编写。

- 设计、数值、**引擎性能上限实测**、仿真结果、引擎需求：见 [DESIGN.md](DESIGN.md)
- 截图：`shots/`

```bash
./build.sh            # 编译 → build/survivors
./build/survivors     # 游玩（WASD 移动，1/2/3 选升级，Esc 暂停，F3 性能面板）
./smoke.sh            # 无头冒烟（逻辑 + CPU/GL 双后端离屏渲染）
./sim.sh              # 自动挂机仿真（SIM_RUNS / SIM_META / SIM_SKILL）
./bench.sh            # 同屏实体上限基准
./tour.sh             # 巡演截图 → build/shots/
```

结构：`src/game/` 纯逻辑（无界面依赖，仿真与窗口版共用）；`src/view/` 程序化图集、位图字库、渲染、界面、音效；`tests/` 冒烟与仿真；`bench/` 基准与仿真原始输出。
