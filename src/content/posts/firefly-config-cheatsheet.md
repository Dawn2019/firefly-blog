---
title: Firefly 常用配置速查（侧栏与页面开关）
published: 2026-05-01
description: 快速定位侧栏组件、导航与页面开关对应的配置文件。
tags: [Firefly, 教程, 主题]
category: 主题教程
draft: false
pinned: false
image: api
---

本站基于 [Firefly](https://github.com/CuteLeaf/Firefly) 主题，大部分外观与模块都可以在 `src/config` 中完成配置，无需改核心组件代码。

## 常用文件

| 需求 | 配置文件 |
|------|-----------|
| 站点标题、URL、主题色、页面总开关 | `siteConfig.ts` |
| 头像、昵称、侧栏社交图标 | `profileConfig.ts` |
| 顶栏菜单与「链接」子菜单 | `navBarConfig.ts` |
| 横幅文案、壁纸模式 | `backgroundWallpaper.ts` |
| 左右侧栏组件顺序与开关 | `sidebarConfig.ts` |
| 首页公告 | `announcementConfig.ts` |
| 友链列表 | `friendsConfig.ts` |
| 评论系统 | `commentConfig.ts`（`type: none` 即关闭） |

## 提示

关闭 `siteConfig.pages` 中的某项后，记得同步查看 `navBarConfig.ts`：例如关闭留言板后，顶栏将不再出现留言入口（具体行为以主题版本为准）。
