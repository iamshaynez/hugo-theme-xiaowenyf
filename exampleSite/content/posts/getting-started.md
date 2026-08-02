---
title: 开始使用玄墨主题
date: 2026-01-20
description: 安装、配置菜单与参数，五分钟跑起一个中文杂志站。
tags: ["指南"]
categories: ["文档"]
toc: true
---

## 安装

将主题克隆到站点的 `themes/xiaowenyf`：

```bash
git submodule add https://github.com/xiaowenz/hugo-theme-xiaowenyf.git themes/xiaowenyf
```

在 `hugo.toml` 中声明：

```toml
theme = "xiaowenyf"
hasCJKLanguage = true
languageCode = "zh-CN"
```

## 必要配置

```toml
[params]
  tagline = "你的副标题"
  description = "站点简介"
  brandMark = "墨"
  heroTitle = "你的<br>主标题"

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

## 文章 Front Matter

```yaml
title: 标题
date: 2026-01-20
description: 摘要，显示在卡片与导语
tags: ["标签"]
categories: ["分类"]
featured: true   # 首页封面卡
toc: true        # 显示目录
cover: /images/x.jpg
```

## 短代码

- `{{</* quote cite="出处" */>}}…{{</* /quote */>}}` — 金句板
- `{{</* seal */>}}墨{{</* /seal */>}}` — 印章
- `{{</* divider */>}}` — 菱形分割
- `{{</* info */>}}标签 | 值{{</* /info */>}}` — 信息条

## 本地预览

```bash
hugo server -D
```

打开终端提示的本地地址，即可翻阅你的第一本「玄墨」。
