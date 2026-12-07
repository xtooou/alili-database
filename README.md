# alili-database

阿里里（Concat）编辑器的素材仓库：一套中文分类、一套文件，不叠加旧素材。

## 目录

```
index.json                      顶层索引：有哪些类型、各多少条、索引在哪
00_分类标准/
    分类标准.toml               唯一分类标准（effect/lut/transition/sticker/sound/font/preset）
    工作说明.md
catalog/
    effect/index.json           画面特效  82   一包一个目录：effect.toml + effect.wgsl
    lut/index.json              调色     781   一包一个目录：effect.toml + effect.wgsl + look.cube
    transition/index.json       转场      58   一包一个目录：effect.toml + effect.wgsl
    sticker/index.json          贴纸    2927   一个文件一条
    sound/index.json            音效     744   一个文件一条
    font/index.json             字体    3136   一个文件一条（体积大，走 Release 分卷）
    preset/index.json           文字预设  49   一包一个目录：preset.toml（可能带字体文件）
```

## 索引字段

每条统一带：`name`（中文名）、`category`（中文分类）、`asset`（仓库内路径）、
`bytes`（字节数）、`sha256`（内容校验）。单个文件的条目另有 `id`
（sha256 前 12 位，纯 `[a-z0-9-]`，贴纸货架就认它）。

字体条目另有 `release`，写明它落在哪个 Release 分卷里，软件按需下载。

## 新增素材的规矩（拖进素材库就按这个同步）

1. 文件名 = 中文名，扩展名不改；目录 = 中文分类，分类必须是 `分类标准.toml` 里有的。
2. 不许出现英文分类、不许出现第二套分类。
3. 一个效果/预设包 = 一个目录，包里除 `effect.toml`/`effect.wgsl`/`look.cube`/`preset.toml` 外不放别的。
4. 同步时按 `sha256` 判重：同内容不同名只留一条，同名不同内容以新文件为准。
