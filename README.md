# 玄墨 · xiaowenyf

中文杂志感 Hugo 主题。冷灰为纸，玄黑为墨，冷漆红点睛。

![色彩](https://img.shields.io/badge/ink-%23141210-141210?style=flat-square)
![色彩](https://img.shields.io/badge/paper-%23F1F1EF-F1F1EF?style=flat-square)
![色彩](https://img.shields.io/badge/red-%23CE1432-CE1432?style=flat-square)
![色彩](https://img.shields.io/badge/cream-%23EDEAE3-EDEAE3?style=flat-square)

## 设计宪章

| 角色 | HEX | 用法 |
| --- | --- | --- |
| 玄黑 ink | `#141210` | 卡身 / 收边 / 主文字。**禁整页铺黑** |
| 冷灰底 paper | `#F1F1EF` | 主底色（冷灰，非暖象牙白） |
| 冷漆红 red | `#CE1432` | 唯一强调，面积 ≤5%，永不铺底 |
| 奶白 cream | `#EDEAE3` | 玄黑底上的文字与金句（不用纯白） |

**辅助灰阶**

- 冷灰底上：次级 `#5A544C` · 三级 `#9A948C` · 发丝线 `#D8D6D1`
- 玄黑底上：亮字 `#DCD7CE` · 注释 `#A39D93` · 暗线 `#3A3530`

## 特性

- 专为 **中文阅读** 优化：思源宋 + 思源黑、舒适行高、首字下沉
- **杂志版式**：封面大卡、强反差字号、刊头、金句板、印章装饰
- **全站点击动效**：涟漪、缩放、下划线扫过、卡片抬起（尊重减少动效）
- 阅读进度条、返回顶部、响应式导航
- 短代码：`quote` / `seal` / `divider` / `info`
- **SEO**：description / canonical / Open Graph / Twitter Card / JSON-LD

## 快速开始

```bash
# 在你的 Hugo 站点中
git submodule add https://github.com/xiaowenz/hugo-theme-xiaowenyf.git themes/xiaowenyf
```

`hugo.toml`：

```toml
theme = "xiaowenyf"
languageCode = "zh-CN"
hasCJKLanguage = true
title = "你的站点"

[params]
  tagline = "副标题"
  description = "站点简介"
  brandMark = "墨"                     # 分享图印章字
  heroTitle = "以留白<br>丈量文字"
  heroLead = "导语写在这里。"
  ogImage = "auto"                     # auto=按站点信息动态渲染；或填固定图路径
  # twitter = "@yourhandle"            # Twitter / X Card

[menu]
  [[menu.main]]
    name = "首页"
    url = "/"
    weight = 1
  [[menu.main]]
    name = "文章"
    url = "/posts/"
    weight = 2
```

## 预览 exampleSite

在主题仓库根目录：

```bash
hugo server -s exampleSite --themesDir .. --theme xiaowenyf
```

若主题文件夹名即为 `hugo-theme-xiaowenyf`，可：

```bash
cd exampleSite
hugo server --themesDir ../.. --theme hugo-theme-xiaowenyf
```

更简单的方式：把本仓库放进某站点的 `themes/xiaowenyf`，再指向 `exampleSite` 的配置预览。

## 文章 Front Matter

```yaml
title: 标题
date: 2026-03-12
description: 摘要
tags: ["设计"]
categories: ["设计手记"]
featured: true   # 首页玄黑封面卡
toc: true
cover: /images/cover.jpg   # 正文封面，同时作 OG / Twitter 图
# image: /images/share.jpg # 或单独指定分享图
# images: ["/images/a.jpg"] # Hugo 惯例：取第一张
# author: 笔名
# robots: "noindex"        # 可选，覆盖页级索引策略
```

## SEO 与社交分享

主题会在 `<head>` 输出：

| 类型 | 内容 |
| --- | --- |
| 基础 | `description`、`author`、`canonical`、可选 `robots` |
| Open Graph | `og:title` / `type` / `url` / `site_name` / `locale` / `description` / `image`；文章另有 `article:*` |
| Twitter Card | `summary` 或 `summary_large_image`（有图时） |
| JSON-LD | 首页 `WebSite`；文章页 `BlogPosting` |

分享图优先级：`images[0]` → `image` → `cover` → 固定 `params.ogImage` → **动态渲染** → 兜底 `/images/og-default.png`。

**动态分享图**（`ogImage = "auto"`，默认）：构建时用 Hugo `images.Text` 把站点信息叠到杂志风底图上。

| 区域 | 来源 |
| --- | --- |
| 主标题 | 首页用 `title`；文章用文章标题 |
| 副行 | 首页用 `params.tagline`；文章用站点名 |
| 说明 | `description` / 摘要 |
| 印章 | `params.brandMark`（缺省取站点名首字） |
| 眉题 | `params.ogEyebrow` 或 `params.heroEyebrow` |

字体优先 `assets/fonts/og-serif.ttf` / `og-sans.ttf`，否则按 `params.ogFontSerif` / `ogFontSans` 或 jsDelivr 上的 Noto SC 子集远程拉取（首次构建需联网，之后有缓存）。有图时 Twitter Card 为 `summary_large_image`。
## 短代码

```markdown
{{</* quote cite="出处" */>}}
金句正文
{{</* /quote */>}}

{{</* seal */>}}墨{{</* /seal */>}}

{{</* divider */>}}

{{</* info */>}}
版本 | 1.0
纸色 | 冷灰
{{</* /info */>}}
```

## 目录结构

```
assets/css/     tokens · typography · layout · components · animations
assets/js/      涟漪 / 导航 / 进度 / 入场
layouts/        首页 · 列表 · 文章 · 分类 · 404
exampleSite/    可运行的示例内容
```

## 浏览器

现代浏览器（支持 `color-mix`、`clamp`、CSS 网格）。自动尊重 `prefers-reduced-motion`。

## License

MIT
