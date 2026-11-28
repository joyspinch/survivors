# 妖潮·问道 术语表（GLOSSARY）

> ⚠ **全部外语为 AI 翻译，发行前必须由各语言母语者审校。**（zh-Hant 由 `scripts/to_hant.py` 逐字转换后人工抽查，同样需要审校。）

源语言：简体中文（`lang/zh-Hans.json`）。修改术语时先改本表，再全局替换各语言包。

## 核心术语

| 中文 | en | ja | ko | ru | de | fr | es | pt-BR |
|---|---|---|---|---|---|---|---|---|
| 法器 | Artifact | 法器 | 법기 | Артефакт | Artefakt | Artefact | Artefacto | Artefato |
| 进化 | Evolution / Evolve | 進化 | 진화 | Эволюция | Evolution | Évolution | Evolución | Evolução |
| 符咒合成 / 合成 | Talisman Fusion / Fuse | 符呪合成 / 合成 | 부적 융합 / 융합 | Слияние талисманов | Talisman-Fusion | Fusion de talismans | Fusión de talismanes | Fusão de talismãs |
| 心法（被动） | Technique | 心法 | 심법 | Техника | Technik | Technique | Técnica | Técnica |
| 灵根 / 五行灵根 | Spirit Root / Five-Element Roots | 霊根 / 五行霊根 | 영근 / 오행 영근 | Духовный корень | Geistwurzel | Racine spirituelle | Raíz espiritual | Raiz espiritual |
| 天赋 | Talent | 天賦 | 천부 | Талант | Talent | Talent | Talento | Talento |
| 灵石 | Spirit Stones | 霊石 | 영석 | камни духа | Geiststeine | pierres spirituelles | piedras espirituales | pedras espirituais |
| 洞府 | Cave Abode | 洞府 | 동부 | Обитель | Höhlenrefugium | Grotte-refuge | Morada | Morada |
| 修士 / 修行 | Cultivator / Cultivation (a run) | 修士 / 修行 | 수사 / 수행 | Культиватор / Путь | Kultivierender / Pfad | Cultivateur / Voie | Cultivador / Senda | Cultivador / Senda |
| 问道（通关） | Seek the Dao / Dao Attained | 問道 | 문도 | Постижение Дао | Den Dao suchen | Quête du Dao | Buscar el Dao | Buscar o Dao |
| 境界突破（升级） | Breakthrough | 境界突破 | 경지 돌파 | Прорыв | Durchbruch | Percée | Avance | Avanço |
| 妖 / 妖物 / 妖潮 | demon / demons / Demon Tide | 妖 / 妖怪 / 妖潮 | 요괴 / 요괴의 물결 | демоны / Демонический прилив | Dämonen / Dämonenflut | démons / Marée démoniaque | demonios / Marea demoníaca | demônios / Maré demoníaca |
| 妖王 / 首领 | Demon King / boss | 妖王 | 요왕 | Король демонов | Dämonenkönig | Roi démon | Rey demonio | Rei demônio |
| 斩妖（击杀数） | Slain | 討伐 | 처치 | Убито | Erschlagen | Abattus | Abatidos | Abatidos |
| 宝箱 | Chest | 宝箱 | 보물상자 | Сундук | Truhe | Coffre | Cofre | Baú |
| 仙桃 | Immortal Peach | 仙桃 | 선도 복숭아 | Персик бессмертия | Unsterblichkeitspfirsich | Pêche d'immortalité | Melocotón inmortal | Pêssego imortal |

## 五行

| 中文 | en | ja | ko | ru | de | fr | es | pt-BR |
|---|---|---|---|---|---|---|---|---|
| 金 | Metal | 金 | 금 | Металл | Metall | Métal | Metal | Metal |
| 木 | Wood | 木 | 목 | Дерево | Holz | Bois | Madera | Madeira |
| 水 | Water | 水 | 수 | Вода | Wasser | Eau | Agua | Água |
| 火 | Fire | 火 | 화 | Огонь | Feuer | Feu | Fuego | Fogo |
| 土 | Earth | 土 | 토 | Земля | Erde | Terre | Tierra | Terra |

## 专名（不意译，音译）

| 中文 | en/de/fr/es/pt/ru 用拉丁/西里尔音译 | ja | ko |
|---|---|---|---|
| 云澈 | Yun Che / Юнь Чэ | 雲澈 | 운철 |
| 青棠 | Qing Tang / Цин Тан | 青棠 | 청당 |
| 石敢 | Shi Gan / Ши Гань | 石敢 | 석감 |
| 赤霄 | Chi Xiao / Чи Сяо | 赤霄 | 적소 |
| 赤面山魈（首领） | Crimson-Faced Mandrill（意译，ru Красноликий мандрил 等） | 赤面山魈 | 적면 산소 |

## 约定

- 法器/心法图标里的单个汉字（剑、雷、罡…）、天罡印上的"敕/镇"、标题旁的"问"字朱印是**美术元素**，所有语言都保留汉字，不进语言包。
- 中文标题与按钮里字间的空格（"开 始 修 行"）是排版手法，外语不加。
- 占位符 `{0}{1}…` 一律保留；`Lv` 在所有语言保持 `Lv`。
- 数值写法：百分号紧跟数字（`+10%`）；法语在 `%`、`:` 前**不**加不换行空格（位图字库不含 U+202F）。
- 清单分隔符 `list.sep`：中日为"，/、"，其余为 ", "。
