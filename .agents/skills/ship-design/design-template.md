---
version: alpha
name: <产品名>
description: "<一句话描述整体气质，像对设计师介绍：底色、主色、字体性格、版式密度、第一眼记住什么。>"

colors:
  primary: "#…"          # 主按钮、链接、选中态
  primary-hover: "#…"
  on-primary: "#…"       # 主色上的文字，对比度 ≥ 4.5:1
  primary-soft: "#…"     # 标签、提示底色
  canvas: "#…"           # 页面背景
  surface: "#…"          # 卡片、面板
  ink: "#…"              # 正文，对 canvas ≥ 4.5:1
  ink-muted: "#…"        # 次要文字，同样 ≥ 4.5:1
  hairline: "#…"         # 边框、分隔线
  ring: "#…"             # 聚焦圈
  success: "#…"
  warning: "#…"
  danger: "#…"

typography:
  display:  { fontFamily: "<…>", fontSize: 56px, fontWeight: 700, lineHeight: 1.15, letterSpacing: -0.5px }
  headline: { fontFamily: "<…>", fontSize: 32px, fontWeight: 700, lineHeight: 1.3 }
  title:    { fontFamily: "<…>", fontSize: 20px, fontWeight: 600, lineHeight: 1.4 }
  body:     { fontFamily: "<…>", fontSize: 17px, fontWeight: 400, lineHeight: 1.7 }
  caption:  { fontFamily: "<…>", fontSize: 14px, fontWeight: 500, lineHeight: 1.5 }
  button:   { fontFamily: "<…>", fontSize: 16px, fontWeight: 600, lineHeight: 1 }

rounded: { sm: 8px, md: 12px, lg: 20px, full: 9999px }   # 全站不超过 3 种（full 只给标签/头像）
spacing: { unit: 4px, scale: [8, 12, 16, 24, 32, 48, 64, 96], section-desktop: 96px, section-mobile: 56px, container: 1120px }
motion:  { tier: L2, press: "120ms ease-out", overlay: "220ms cubic-bezier(.16,1,.3,1)", enter: "420ms cubic-bezier(.16,1,.3,1)" }
---

<!-- Zero Ship：这是项目的设计规范正本，放在项目根目录，格式与 Google Stitch / impeccable / awesome-design-md 通用。
     开头的数值是「设计令牌」：第 4 关原样写成 CSS 变量 / Tailwind 主题，组件里不写死色值。
     下面各节标题保留英文（工具按标题识别），内容用中文。 -->

# <产品名> · 设计规范

> 风格方向：<方向名>　·　✋② 确认日期 <…>　·　参照：`assets/_refs/`、`prototype/_styles/<方向>.html`、品牌参照 <例：airbnb、notion（只借气质）>

## Overview

- **气质**：<例：像一家安静的手作小店，温暖、干净、不催促。>
- **访客第一眼记住**：<一个记忆点，例：首屏那张老师上课的实拍大图，配手写风小标签。>
- **页面类型**：<说服型（落地页、活动页）/ 操作型（工具、后台）/ 阅读型（文档、文章）/ 展示型（作品集）>，决定大胆还是克制。
- **学员原话**：<「想要高级一点但别冷冰冰」「不要紫色」……原样记下>

## Experience Script · 体验剧本

只写三个时刻，其余地方保持安静（做法见 `ship-ui` 第四节）。

| 时刻 | 访客看到 / 做了什么 | 我们怎么做 |
|---|---|---|
| 第一眼（5 秒内） | <…> | <首屏标题排版 / 主图 / 一个亮点零件> |
| 主任务 | <访客来这里要完成的那件事，按步骤写> | <每一步的反馈、出错怎么救回来> |
| 成功的那一刻 | <报名成功 / 发布成功 / …> | <确认动效、一句有人情味的话、下一步> |

## Colors

色值见开头 `colors`，这里写用途和关系。

- 主色只用在：<主按钮、链接、选中态、聚焦圈>；全站主色面积 ≤ <10%>。
- 对比度实测（`node <ZS>/.agents/skills/ship-polish/scripts/check-contrast.mjs`）：正文 <x.x:1>、次要文字 <x.x:1>、主按钮文字 <x.x:1>。
- 语义色同时配文字说明，不只靠颜色区分。

## Typography

- 中文字体：<正文：苹方 / 思源黑体；标题：同正文或思源宋体>；英文和数字：<…>；回退顺序：<…>
- 字体加载：<系统字体 / Google Fonts / 本地字体>
- 正文行长约 <25–45> 个汉字；中文正文行高 ≥ 1.6；标题 `text-wrap: balance`，避免一两个字掉行。
- 不用纯大写英文装饰小标签；不随意给标题里某个词换色或斜体。

## Layout

- 页面结构：
  - 首页：<首屏（标题 + 说明 + 主行动 + 主图）→ … → 页脚>
  - <其他 P0 页面>：<…>
- 对齐：<左对齐为主 / 首屏居中>，同一区块不混用。
- 栅格：桌面 <12 列 / 卡片 3 列>；平板 <2 列>；手机（≤ 640px）<单列>。

## Elevation & Depth

- <只用边框 / 只用一层柔和阴影：`0 1px 2px rgba(…), 0 8px 24px rgba(…)`>；不叠多层发光、不用玻璃拟态掩盖层级问题。

## Shapes

- 圆角：按钮 <md>、输入框 <md>、卡片 <lg>、标签 <full>。
- 边框：<1px hairline；聚焦 2px ring>。

## Components

基础控件用 shadcn/ui 并按本规范改主题（见 `ship-ui`），HTML 原型里按同名结构手写。

| 组件 | 默认 | 悬停 / 按下 / 聚焦 | 禁用 / 加载 | 出错 / 其他 |
|---|---|---|---|---|
| 主按钮 | 主色底、高 48px | 悬停加深；按下 scale .97；聚焦 2px ring | 降透明；加载换文案「提交中…」 | — |
| 次按钮 | <…> | 同主按钮 | 同上 | — |
| 输入框 | 标签常驻上方、高 48px | 聚焦 ring 描边 | 灰底 | 红框 + 字段下方说明 |
| 下拉框 | 自绘箭头，离右边框约 28px | 同输入框，不用系统蓝 | | |
| 卡片 | <…> | 可点击：轻浮起或边框加深 | | |
| 弹窗 / 抽屉 | <宽度、圆角、遮罩；手机用底部抽屉> | 从触发处展开；Esc / 点遮罩可关 | | |
| 提示 / Toast | <位置、停留 3–5 秒、可撤销> | | | |
| 空 / 加载 / 出错 | <插图或图标、文案、下一步按钮；骨架屏尺寸接近真实内容> | | | |
| 亮点零件 | <来自 Magic UI / React Bits 的 0–2 个，写组件名和放在哪> | | | |

## Motion

- 档位：**<L1 精致静态 / L2 流畅交互 / L3 沉浸体验>**（默认 L1 或 L2，细则见 `ship-motion`）。
- 本项目的动效清单（只列真的会做的）：<首屏两段入场（一次）>、<按钮按压>、<成功提示从下方滑入>
- 明确不做：<每个卡片都入场 / 滚动视差 / 自动轮播 / 音效>
- 必须支持 `prefers-reduced-motion`。

## Imagery & Icons

- 图标：Lucide，线宽 <1.5 / 2>，尺寸 <16 / 20 / 24>px；不用 emoji 当功能图标。
- 照片 / 插画风格：<真实自然光照片 / 手绘插画>（提示词与样张见 `assets/_prompts/`）；比例 <首屏 16:10，卡片 3:2>，`object-fit: cover`，有 `alt`。
- 单张一般 ≤ 300KB（WebP / AVIF 优先），加载时保留占位尺寸。

## Voice & Copy

- 称呼：<你 / 您>，全站统一。
- 按钮动词开头、说清结果（「提交报名」）；不用「点击这里」「确定」。
- 标题说人话，不喊口号；出错说清哪里错、怎么改；空状态给下一步；成功提示沿用按钮的词。

## Responsive Behavior

- 断点：≤ 640px 手机，641–1024 平板，> 1024 桌面。
- 手机首屏：主标题 <32>px、主按钮 <占满宽>；长页面底部固定主行动；可点区域 ≥ 44px。
- 表格在手机上改成卡片列表；不依赖悬停才能看到的功能。

## Do's and Don'ts

- ✅ <要坚持的 3–5 条>
- ❌ <学员明确说不要的颜色、字体、元素>
- ❌ 不用 Lorem ipsum、占位色块、灰框图片；不在组件里写死色值；不原样交付 shadcn 默认皮肤。

## Acceptance · 视觉验收

- 第 2 关原型、第 4 关每个模块、第 5 关上线前：impeccable 检测 0 条严重问题，按 `ship-polish/references/visual-rubric.md` 打分，记录在 `docs/design-review.md`。
- 及格线：平均 ≥ 80 且没有单项 ≤ 6；核心页面（<首页、报名页…>）≥ 90。
- 3 秒自检：像不像一个认真做过的产品？第一眼落在哪里？陌生人能不能马上知道下一步干什么？
