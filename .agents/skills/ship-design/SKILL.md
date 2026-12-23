---
name: ship-design
description: Zero Ship 第 2 关「看得见」：先用 ship-style 问清学员的品味、出 2 到 3 张高完成度风格样张，再写完整 docs/design.md，做高保真、可点击的 HTML 原型，用 ship-polish 美化和 ship-motion 调手感，以 ✋② 设计确认结束。第 1 关确认后说「继续」进入，或学员说「做设计」「出原型」「换个风格」「页面不好看」时使用。
---

# ship-design · 第 2 关 看得见

> 下文的 `$ZS` 是 Zero Ship 仓库的位置，规范、设计资料和学员的经验库都在那里，不在当前项目里。用之前先取：`ZS=$(bash <zero-ship Skill 目录>/scripts/zs-home.sh)`；变量不会带到下一次命令，新开一条命令要重新取。

目标：动工之前先看到**学员真正想要的样子**，把返工留在最便宜的阶段。零基础学员靠界面建立对产品的第一判断，所以这一关的样张和原型必须好看、贴近期望，不能交生硬的默认页面。

细则见 workflow 第三节「第 2 关」。开工先读 `docs/prd.md`（页面清单、P0、用户是谁、期望的感觉）、`.ship/progress.md`、`$ZS/my/style-library/`（学员收藏的风格，结构见 `$ZS/my/README.md`）和 `$ZS/my/rules.md`。

## 第一步：找品味、出风格样张

调用 `ship-style` Skill 完成，不要跳过品味访谈直接拍脑袋：

1. 问学员喜欢的参考、做几组画面感选择题、把「高级、干净、温暖、别太 AI」翻译成具体做法。
2. 定 2 到 3 个真正不同的方向（至少四项明显不同，见 `ship-style/references/style-seeds.md`），每个写清气质、色板、字体、形状、版式和一个记忆点。
3. 每个方向做一张高完成度样张 `prototype/_styles/<方向英文名>.html`：真实内容、真实图片、桌面手机都好看、不是线框图；用 `ship-polish` 自检到 80 分以上再拿给学员。
4. 做 `prototype/_styles/index.html` 对比页，发确认卡让学员挑（可混搭，可要求重改一张）。选中的方向、色板、字体和学员原话写进决策记录。

需要真实配图、图标插画时，按 `ship-media`（先样后批）来；样张阶段可以用注明来源的合规占位图，但最终原型和正式产品不能留着占位色块。

## 第二步：写完整设计规范

学员选定后，按 `design-template.md`（本 Skill 目录下）写 `docs/design.md`。字体音阶和中文配对参考 `$ZS/.agents/design-kit/huashu-design/references/typography.md`，落地页结构和 UX 细则可查 `$ZS/.agents/design-kit/ui-ux-pro-max` 的 `references/pro-rules.md`、`data/ux-guidelines.csv`。它不是只有几张色卡，必须包含：

- 色板与用途、正文/背景对比度（用 `ship-polish/scripts/check-contrast.mjs` 验证）；
- 字体与字号层级（中文标题/正文字体、大小、字重、行高、行长）；
- 间距、圆角、阴影、容器宽度等固定数值（后面写成 CSS 变量，第 4 关直接照着用）；
- 版式与栅格：页面结构、对齐方式、手机断点怎么排；
- 每个组件的默认/悬停/按下/聚焦/禁用/加载/出错状态；
- 图标库、图片风格与比例、插画规则；
- 交互与动效档位（L1/L2/L3 默认 L1 或 L2）和允许的动效清单；
- 文案语气、按钮词、错误/空状态的说法；
- 明确「不做什么」的禁止项；
- 视觉验收目标（第 2、4 关平均 ≥ 80，核心页面 ≥ 90）。

学员选中的风格如果值得以后再用，第 8 关时会再问要不要存进 `$ZS/my/style-library/`，现在不急着问。

## 第三步：做高保真可点击原型

默认做**可点击的 HTML 原型**，它不是线框图，而是删掉后端后的成品长相：

- 放在 `prototype/`，每个页面一个 HTML 文件，共用一个 `style.css`（按 `docs/design.md` 写成 CSS 变量和组件类）。不用框架和构建工具，双击就能打开。
- PRD 页面清单里的 **P0 页面全部要有**，页面之间能互相点过去；所有按钮和表单都要能操作：给出示例数据，做出按下/聚焦/提交中/成功/空列表/出错等状态，不要有「点了没反应」的按钮。
- 文案全部用 PRD 的真实内容；图片用真实、合适且压缩过的图片，图标统一用 SVG 图标库，不用 emoji 当图标。
- 手机和电脑都要好看：先按 390px 排，再适配 1440px；可点击区域 ≥ 44px；下拉框自绘箭头并留约 28px 右边距（不贴边）。
- 动效和手感按 `ship-motion` 来做：先定档位，只做确认操作、说明变化所需的反馈，一处记忆点即可，必须支持 `prefers-reduced-motion`。
- 需要精细设计稿、或者学员本来就用 Figma 时：按 Figma 官方文档给当前用的 AI 接上 Figma 远程 MCP（Claude 有现成插件，Codex、Gemini CLI 按文档手动添加），把原型生成到学员的 Figma 文件里；装插件前先说明要授权什么。

## 第四步：视觉打磨（交给学员前必做）

调用 `ship-polish` Skill：

1. 用 agent-browser 按桌面 1440×900、手机 390×844 截每个 P0 页面和关键状态，**自己看图**。
2. 按 100 分制打分，写进 `docs/design-review.md`；总分 ≥ 80 且没有单项 ≤ 6 才能给学员看，核心页面冲到 ≥ 90。
3. 对照 `ship-polish/references/anti-ai-slop.md` 和 `$ZS/.agents/design-kit/unslop/references/signs.md` 排雷，用 `$ZS/.agents/design-kit/hallmark/scripts/sloplint.mjs` 扫一遍 HTML 原型，修完重新截图复核。
4. 截图存到 `prototype/_shots/`；控制台有报错、文字溢出、按钮点不到的，修完再给学员看。

## 第五步：给学员看

- 在电脑上：`open prototype/index.html`。
- 在手机上（PRD 通关标准要求看一遍）：发确认卡让学员选——
  A. 生成一个临时网址，手机登录 Vercel 后打开（推荐）。Vercel 新项目的第一次部署一定是「正式部署」，谁拿到网址都能看，加 `--target=preview` 也没用；所以**先建项目、开保护，再部署**，顺序不能反：
     ```bash
     D=$(mktemp -d)/<项目名>-prototype && cp -R prototype "$D" && cd "$D"
     npx vercel@latest link --yes --project <项目名>-prototype
     echo '{"ssoProtection":{"deploymentType":"all"}}' | npx vercel@latest api /v9/projects/<项目名>-prototype -X PATCH --input - | grep -A2 ssoProtection   # 要看到 "deploymentType": "all"；没看到就停，不要部署
     npx vercel@latest deploy --yes
     curl -s -o /dev/null -w '%{http_code}\n' https://<项目名>-prototype.vercel.app   # 要看到 302 或 401；是 200 说明谁都能看，先别把网址发出去
     ```
     要发给没有 Vercel 账号的朋友看，得关掉保护，这属于「对外」，先确认。
  B. 不发到网上：我用手机尺寸截图给你看。

## 第六步：✋② 设计确认

发 `$ZS/docs/standards/confirm-card.md` 里的 ✋② 卡片，附上原型链接/文件、每个页面的截图和一句「我们觉得最亮眼的地方」。邀请学员直接说感觉：「哪里好看、哪里别扭、哪里不像你想要的」，不用懂术语。

- **要改**：先问清是「整体感觉不对」还是「某个地方不顺眼」。整体不对回到第一步调方向（只重做受影响的部分）；局部不对改原型和 `design.md`，重跑 `ship-polish`、重新截图，再发卡。改动写进决策记录。
- **通过**：
  1. `.ship/progress.md`：「已完成」加 `第 2 关 ✋② <日期> 确认（docs/design.md、docs/design-review.md、prototype/）`，「当前：」改为 `第 3 关 · 拆得开`，风格选择和学员原话写进决策记录。
  2. 提交并推送：`设计规范与原型确认`。
  3. 对学员说：「第 2 关完成，样子定下来了。请开一个新窗口，说『继续』，我们来排开发计划。」

## 学员说「不好看 / 太 AI」时

不发怵、不辩解，也不要只换来换去改颜色：

1. 先看截图，对照 `ship-polish/references/anti-ai-slop.md` 和评分表找最像的 1–2 条原因；
2. 问学员一句具体的问题：「是太花、太素、字不好看，还是不像你的店？」；
3. 局部修 → 重新截图 → 再给看；如果确实是方向错了，回到第一步用 `ship-style` 换一个方向；
4. 把学员的原话记进 `docs/design.md` 的禁止项和决策记录，第 8 关沉淀成个人规则。
