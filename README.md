# 消消乐（iOS）

> 把混在一起的方块，一列一列整理干净的横屏 iOS 休闲益智小游戏。

- 🌐 **下载页 / 在线试玩**：<https://muxin520i.github.io/ocean-sort/>
- 📦 **最新 IPA（未签名）**：<https://github.com/muxin520i/ocean-sort/releases/latest/download/OceanSort-unsigned.ipa>
- 🎮 **在线试玩**：<https://muxin520i.github.io/ocean-sort/play.html>

> 仓库名 `ocean-sort` 与安装包文件名沿用早期名字，只为保证下载链接与覆盖安装升级不断档；游戏内已完全去掉海洋主题，默认皮肤为「甜品」，应用显示名称为「消消乐」，App 锁定 iPhone 横屏。

## 项目结构

```
web/index.html                 游戏本体（单文件 HTML + CSS + JS，零依赖、可离线）
docs/index.html                GitHub Pages 下载页
docs/icon.svg                  应用图标（SVG 矢量，糖果方块风格），CI 用 rsvg-convert 转 1024×1024 PNG
docs/play.html                 在线试玩页（不入库，部署 Pages 时由 CI 从 web/index.html 同步）
ios/project.yml                XcodeGen 工程描述（SwiftUI + WKWebView 壳，显示名「消消乐」，锁定横屏）
ios/Sources/*.swift            iOS 入口与 WebView 封装
ios/Resources/*                启动背景、AccentColor 等资源（AppIcon 的 PNG 由 CI 生成）
.github/RELEASE_NOTES.md       Release 说明
.github/workflows/ios.yml      macOS Runner 编译未签名 IPA、发布 Release、部署 Pages
```

## 玩法

1. 点击一列最上面的方块把它拿起来，再点另一列的列身放下；
2. 只能放到空列，或顶上图案相同的列（顶上若是 🌈 彩虹方块则任意方块都能放）；
3. 带 `?` 的蓝色格子会在露到最上面时翻开；
4. 每一列都变成同一种方块（或空列）即通关，步数越少星星越多。

## 功能（v3.0.0）

- 📱 **横屏布局**：iPhone 锁定横屏；顶部道具栏与统计，左侧托盘与提示文字，右侧大棋盘；横屏下菜单为左右两栏、关卡 10 列网格；网页端在横屏/宽矮窗口同样切换为横屏布局；
- 🕹️ **无尽模式**：不限步数连续闯关，难度递增、分数累计，每关 +4 贝壳；菜单里可随时结束结算，记录最高关卡与最高得分；
- 🙈 **暗牌模式**：菜单一键开关，开启后只露出每列顶部方块，其余全部为 `?`；提示只给列号；通关计入暗牌通关统计；
- 📊 **我的数据**：菜单「数据」面板汇总 18 项累计统计（通关、连击、步数、得分、各模式最高纪录、图鉴与成就进度等）；
- 🧩 **经典关卡**：30 关，从 6 列 16 个方块到 12 列 60 个方块；随机发牌 + DFS 求解器校验有解；
- 🌈 **彩虹方块**：第 5 关起出现的万能方块（第 14 关起每关 2 个）——能放到任意未满列、任何方块都能叠在它上面、整理时当任意颜色；每日挑战带 1 个，限时/限步后期也会出现；
- 🔨 **小锤子道具**：每关 1 把，激活后点一列敲掉最上方方块（算 1 步、清空连击、可撤销）；补给站可升级到 2 把；
- ✨ **其它道具**：💡 提示（每关 3 次，高亮源列与目标列）、➕ 加空列（每关 1 次）、✨ 魔法一步（每关 1 次，自动走最优解）；
- 🐚 **贝壳与补给站**：通关 / 每日 / 限时 / 无尽 / 任务 / 成就赚贝壳，可永久强化提示、加列、魔法、锤子次数（30/40/50/45 贝壳），或花 100 贝壳解锁「星空」主题；
- 🎨 **三套主题皮肤**：甜品 🍭（默认）/ 水果 🍉 / 星空 🌟，一键切换图标、名字、配色与背景；
- 🔥 **连击与计分**：连续有效移动累计连击（每步 10～80 分），整理满一列 +30 分，通关按步数再奖励；
- 🎯 **三大挑战模式**：每日挑战（每天固定一关，连续打卡）、限时挑战（60 秒起步，每关 +8 秒）、限步挑战（每关限定步数连续闯关）；
- 📋 **每日任务**：每天 0 点刷新 3 个随机任务（含无尽 / 暗牌任务），完成后领贝壳，3 个全完成再 +15；
- 📖 **图标图鉴**：3 套主题共 36 个方块图标，整理满列或通关点亮，集齐一套 +30 贝壳；
- 🏆 **成就系统**：23 个成就与成就墙（`ACHIEVEMENTS`），解锁奖励 10 贝壳；
- 💾 撤销 / 重玩、本地自动存档、音效开关；旧版本存档自动兼容（默认主题迁移为甜品，送 30 启动贝壳）。

## 构建与发布

推送到 `main` 分支会触发 [`.github/workflows/ios.yml`](.github/workflows/ios.yml)：

1. 在 `macos-15` Runner 上安装 XcodeGen 与 librsvg，把 `docs/icon.svg` 转成 1024×1024 应用图标，并用 XcodeGen 生成 Xcode 工程；
2. 用 `xcodebuild` 编译 Release 版 App（`CODE_SIGNING_ALLOWED=NO`，不签名）；
3. 打包成 `Payload/OceanSort.app` 结构的 `OceanSort-unsigned.ipa` 并生成 SHA-256；
4. 创建/更新 `v3.0.0` GitHub Release 并上传 IPA（版本号在 workflow 顶部 `VERSION` 配置）；
5. 把 `docs/` 部署到 GitHub Pages 下载页。

### 本地调试

直接用浏览器打开 `web/index.html` 即可试玩；修改后执行：

```bash
cp web/index.html docs/play.html
```

### 安装未签名 IPA

IPA 未经签名，需要用爱思助手 / AltStore / Sideloadly 等工具用个人 Apple ID 自签后安装（免费账号有效期 7 天）。详细步骤见下载页。

## 版权说明

- 游戏图标与界面全部原创或由本项目代码生成，方块图标使用系统 Emoji，不依赖任何第三方图片素材。
- 解谜玩法为常见「分类整理」类玩法，代码与美术均为独立实现。
