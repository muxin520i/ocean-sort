# 海洋消消乐（OceanSort）

> 把混在一起的小海洋生物，一列一列整理干净的 iOS 休闲小游戏。

- 🌐 **下载页 / 在线试玩**：<https://muxin520i.github.io/ocean-sort/>
- 📦 **最新 IPA（未签名）**：<https://github.com/muxin520i/ocean-sort/releases/latest/download/OceanSort-unsigned.ipa>
- 🎮 **在线试玩**：<https://muxin520i.github.io/ocean-sort/play.html>

## 项目结构

```
web/index.html                 游戏本体（单文件 HTML + CSS + JS，零依赖、可离线）
docs/index.html                GitHub Pages 下载页（含安装教程与玩法说明）
docs/icon.svg                  应用图标（SVG 矢量），下载页直接引用，CI 用 rsvg-convert 转 1024×1024 PNG 作 AppIcon
docs/play.html                 在线试玩页（不入库，部署 Pages 时由 CI 从 web/index.html 同步）
ios/project.yml                XcodeGen 工程描述（SwiftUI + WKWebView 壳）
ios/Sources/*.swift            iOS 入口与 WebView 封装
ios/Resources/*                启动背景、AccentColor 等资源（AppIcon 的 PNG 由 CI 生成）
.github/RELEASE_NOTES.md       Release 说明
.github/workflows/ios.yml      macOS Runner 编译未签名 IPA、发布 Release、部署 Pages
```

## 玩法

1. 点击一列最上面的图标把它拿起来，再点另一列的列身放下；
2. 只能放到空列，或顶上图案相同的列；
3. 带 `?` 的蓝色格子会在露到最上面时翻开；
4. 每一列都变成同一种图案（或空列）即通关，步数越少星星越多。

关卡由随机发牌 + DFS 求解器校验有解后生成，保证每一关都能过；经典模式共 30 关，从 6 列 16 个图标逐步增加到 12 列 60 个图标，最多 10 种海洋生物。

## 功能（v1.4.0）

- 📋 **每日任务**：按日期刷新 3 个随机任务（通关、连击、限时得分、不撤销、提示/魔法、整理满列等），在菜单里领 🐚 贝壳，全部完成再 +15；
- 📖 **图标图鉴**：4 套主题共 48 个图标，整理满列或通关点亮，集齐一套 +30 贝壳；
- 🏆 **成就系统**：18 个成就与成就墙（`ACHIEVEMENTS`），解锁弹提示并奖励 10 贝壳；
- 🎨 **主题皮肤**：海洋 / 甜品 / 水果 / 星空（补给站解锁）四套皮肤，一键切换并记忆；
- 🐚 **贝壳与补给站**：通关 / 每日 / 限时 / 任务 / 成就赚贝壳，补给站永久升级提示（3→5）、加空列（1→2）、魔法一步（1→2）次数，或花 100 贝壳解锁星空主题；
- 🎯 **三大挑战模式**：每日挑战（固定日期关卡，连续打卡）、限时挑战（60 秒起步，每关 +8 秒）、限步挑战（每关限定步数连续闯关）；
- ✨ **魔法一步**（自动走最优解）、💡 **提示**（高亮源列与目标列）、➕ **加空列**（最多 13 列）；
- 🔥 **连击与计分**：连续有效移动累计连击（每步 10～80 分），整理满一列 +30 分，通关按步数再奖励；
- 经典 30 关、问号翻牌、撤销 / 重玩、本地自动存档、音效开关，旧存档自动兼容（送 30 启动贝壳）。

## 构建与发布

推送到 `main` 分支会触发 [`.github/workflows/ios.yml`](.github/workflows/ios.yml)：

1. 在 `macos-15` Runner 上安装 XcodeGen 与 librsvg，把 `docs/icon.svg` 转成 1024×1024 应用图标，并用 XcodeGen 生成 Xcode 工程；
2. 用 `xcodebuild` 编译 Release 版 App（`CODE_SIGNING_ALLOWED=NO`，不签名）；
3. 打包成 `Payload/OceanSort.app` 结构的 `OceanSort-unsigned.ipa` 并生成 SHA-256；
4. 创建/更新 `v1.4.0` GitHub Release 并上传 IPA（版本号在 workflow 顶部 `VERSION` 配置）；
5. 把 `docs/` 部署到 GitHub Pages 下载页。

### 本地调试

直接用浏览器打开 `web/index.html` 即可试玩；修改后执行：

```bash
cp web/index.html docs/play.html
```

### 安装未签名 IPA

IPA 未经签名，需要用爱思助手 / AltStore / Sideloadly 等工具用个人 Apple ID 自签后安装（免费账号有效期 7 天）。详细步骤见下载页。

## 版权说明

- 游戏图标与界面全部原创或由本项目代码生成，海洋生物图标使用系统 Emoji，不依赖任何第三方图片素材。
- 解谜玩法为常见「分类整理」类玩法，代码与美术均为独立实现。
