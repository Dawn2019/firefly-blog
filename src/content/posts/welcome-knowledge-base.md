---
title: 欢迎来到 AI 研习知识库
published: 2026-05-16
description: 说明本站定位，以及如何开始写第一篇笔记。
tags: [站点, 入门, Astro]
category: 入门
draft: false
pinned: true
image: api
---

这是一篇示例置顶文章，用来验证首页列表、分类与标签是否正常显示。

## 你可以从这里开始

1. 修改 [`src/config/siteConfig.ts`](https://github.com/CuteLeaf/Firefly/blob/master/src/config/siteConfig.ts) 中的站点标题、副标题与 `site_url`（部署到公网时务必改成你的域名）。
2. 在 `src/content/posts/` 下新增 `.md` 或 `.mdx` 文件，按 frontmatter 填写 `title`、`published`、`description`、`tags`、`category` 等字段。
3. 本地运行 `pnpm dev`，在浏览器中预览；确认无误后使用 `pnpm build` 生成静态文件。

## 延伸阅读

主题自带的 Markdown 与布局示例文章仍保留在站点中，需要时可对照 `markdown-extended.md` 等文件学习扩展语法。
