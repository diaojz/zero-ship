---
name: ship-polish
description: Zero Ship 设计辅助 Skill：把「能用」的界面打磨到「好看、像认真做的产品」。先用 design-check.sh 跑 impeccable + hallmark 两个检测器清零，再用 impeccable critique/audit 当设计总监，按 100 分制给页面打分（80 分是交给学员看的及格线，核心页面冲 90 分），对照反 AI 味清单、组件状态和交互细节逐项修，改完重新截图复核。ship-design 出原型后、ship-build 每个模块发预览前、ship-test 上线前都要调用；学员说「不好看」「太 AI」「差点意思」「打磨一下」「优化 UI」时也用。
---

# ship-polish · 从 80 分到 90 分的视觉打磨

零基础学员判断一个产品靠不靠谱，很大程度看**界面顺不顺眼**。生硬的默认表单、灰扑扑的页面、像模板拼出来的布局，会让他们直接觉得「不专业」。这个 Skill 负责在把页面拿给学员看之前，先自己挑毛病、修到位。

**硬门槛**：

- 100 分制平均分 **≥ 80** 才可以拿给学员看；核心页面（首页、主流程页面）目标 **≥ 90**。
- 任何单项 **≤ 6 分** 必须先修，不管平均分多少。
- 每轮修改后必须重新截图对比，不能凭脑子说「应该好了」。

开工先读：`DESIGN.md`（样式、组件、状态、体验剧本、禁止项）、`PRODUCT.md` 和 `docs/prd.md`（真实文案和用户是谁）、`prototype/` 或正在运行的项目地址。评审记录追加到 `docs/design-review.md`（每轮一张表，写清分数、问题和修复）。

## 第一步：先看真实页面

用 agent-browser 截图，**自己看图片**，不要只看代码猜效果：

- 每个 P0 页面 / 当前模块：桌面 `1440×900`、手机 `390×844` 各一张，存到 `.ship/shots/polish/<阶段>/`；
- 关键状态：默认、空数据、加载中、出错、提交成功；
- 打开控制台：不能有报错；检查没有横向滚动、文字溢出、图片变形。
- **首屏布局只能靠人看**：大图不能撑满首屏把下面的内容盖住或挤走（首屏要露出下一块的开头），元素之间不能叠在一起。两个检测器都查不出这类问题——真实案例：行程页首图溢出、盖住了行程，检测器报 0。修法写进 `DESIGN.md` 的 Layout（如「首图最高 60% 屏高」）。
- 先花 3 秒只看首屏，问自己：**「像不像一个认真做过的产品？第一眼记住什么？」** 不像就先查 `references/anti-ai-slop.md`。

## 开工前：两类工具，先机器查、再人眼看

**① 机器查（不靠 AI 判断，结果稳定）**——一条命令跑完：

```bash
bash $ZS/.agents/skills/ship-polish/scripts/design-check.sh prototype/              # 第 2 关：HTML 原型
bash $ZS/.agents/skills/ship-polish/scripts/design-check.sh http://localhost:3000   # 第 4、5 关：运行中的网页
```

它会调用 impeccable 的检测器（63 条规则：紫色渐变、卡片套卡片、灰字压彩色底、字体用烂了、对比度不足、字太小……）和内置的 hallmark `sloplint`，报告写到 `.ship/design-check/`。**两边都清零才进入打分**；确实有理由保留的（例如学员的品牌字体被判成「用烂了」），用 `npx impeccable ignores add-value overused-font <字体名> --reason "<理由>"` 登记，并在 `docs/design-review.md` 写明。项目装了 impeccable 钩子时，AI 每次改完界面文件也会自动查一遍，提示要当场修掉。

**② 人眼看（AI 当设计总监）**——用项目里装好的 Skill（`design-tools.sh` 装的）：

| 想做什么 | 用哪个 | 说明 |
|---|---|---|
| 整页打分、排出先修什么 | `impeccable critique <页面或区块>` | 按可用性原则打分并排序；范围越小越准，一个区块比整页细 |
| 技术体检 | `impeccable audit <页面>` | 无障碍、性能、主题、响应式，按 P0–P3 分级 |
| 方向性调整 | `impeccable bolder / quieter / distill / colorize / typeset / layout` | 太平淡就 bolder，太吵就 quieter，太满就 distill；一次只用一个，改完重截图 |
| 最后一遍 | `impeccable polish <页面>`、`impeccable harden <页面>` | polish 抠细节；harden 补出错、溢出、极端情况 |
| 极端数据压测 | `break-ui` | 超长名字、0 条、999+、缺图，修掉所有溢出和变形 |
| 交互手感 | `make-interfaces-feel-better`、`emil-design-eng` | 按压、悬停、弹层出处、焦点、对齐（动效细节交给 `ship-motion`） |
| 可选：设计师视角 QA | gstack `design-review`（要装 gstack 设计包：`~/.claude/skills/gstack/setup --pack design`） | 学员装了 gstack 时可以多一个视角，不装也不影响流程 |

Zero Ship 内置的资料（`.agents/design-kit/`，总索引见它的 `README.md`）用来补具体数值和清单：`unslop/references/signs.md`（AI 味症状）、`unslop/references/tokens.md`（间距/颜色/字体/动效的精确数值）、`unslop/references/cjk.md`（中文排版）、`web-design-guidelines/references/command.md`（Vercel 191 条规则）、`ui-ux-pro-max` 的 `--domain ux` 搜索、`huashu-design/references/critique-guide.md`。

这些工具的结论和本 Skill 的 80/90 门槛、学员确认过的 `DESIGN.md` 冲突时，以门槛和 `DESIGN.md` 为准（impeccable 的原则也是「学员的明确要求优先」）。

## 第二步：按 10 个维度打分

按 `references/visual-rubric.md` 给每项 0–10 分（10 分制，平均分 ×10 就是百分制），写进 `docs/design-review.md`：

| # | 维度 | 一句话看什么 |
|---|---|---|
| 1 | 第一眼与气质 | 有没有明确风格和记忆点，不撞「AI 模板脸」 |
| 2 | 视觉层级 | 3 秒内知道先看哪、重点在哪，标题/正文/按钮分得清 |
| 3 | 版式与留白 | 对齐、栅格、间距节奏、内容宽度、不挤不散 |
| 4 | 字体与排版 | 字号层级、中文字体、行高、行长、不出现孤字/挤在一起 |
| 5 | 配色与对比 | 色板统一、正文对比度 ≥ 4.5:1、语义色 |
| 6 | 组件与细节 | 按钮、输入框、下拉框、卡片、圆角、边框、阴影一致且精致 |
| 7 | 状态与反馈 | 悬停/聚焦/按下/禁用/加载/空/出错/成功齐全且好看 |
| 8 | 真实内容与图片 | 真实文案、图片清晰匹配、图标统一、无占位色块 |
| 9 | 响应式与可触达 | 手机 390px 好看、按钮够大好点、导航可用 |
| 10 | 动效与手感 | 反馈及时、过渡自然、不喧宾夺主、尊重减少动态 |

评分标准要和 `references/visual-rubric.md` 里的 60/80/90 分描述对照，不能只凭印象打高分。

## 第三步：按优先级修

1. 先修**拖平均分最多、最显眼**的问题（通常是层级、配色、留白、默认表单、缺状态），不要先抠 1px。
2. 对照 `references/anti-ai-slop.md` 逐条排雷：这 15 个「AI 味」特征中一条都不能留；`design-check.sh` 报的问题全部修完（或按上面的办法登记理由）。
3. 对照 `references/interaction-states.md` 补齐控件状态和文案，页面五种状态（空、加载、出错、成功、极端数据）见 `../ship-ui/SKILL.md`；动效细则见 `../ship-motion/SKILL.md`。
4. 配色对比度用脚本验证（不要目测）：

   ```bash
   node <本 Skill 目录>/scripts/check-contrast.mjs "#1D2430" "#F6F7F9" "#F6F7F9" "#0F766E"
   ```

   脚本按 WCAG 2.1 计算颜色对比度：正文/次要文字 ≥ 4.5:1，大号粗体文字和界面图形 ≥ 3:1；不达标就换色值，改回 `DESIGN.md` 与样式变量。
5. 一次只改一类问题，改完立刻重新截图看效果；最多做 2–3 轮，避免无限打磨拖住流程。

## 第四步：复核与记录

- 重新截图桌面 + 手机，重跑 `design-check.sh`，核对分数真的上来了、旧问题没回归。
- 在 `docs/design-review.md` 追加本轮记录：日期、阶段（第 2 关原型 / 第 4 关模块名 / 第 5 关）、检测器条数（改前 → 改后）、各维度分数、总分、做过的修改、还没解决且判断为 P2 的点。前后两张截图并排放，学员一眼看得出变化。
- 给学员看时用一句话说清改了什么（「按钮和输入框改得更清楚，手机上更好点」），不贴术语。
- 如果学员此前明确选过某个方向或说过「不要紫色」之类的话，打磨不能违背它；方向性的改变必须先发确认卡。

## 什么时候停

- 检测器清零、总分 ≥ 80 且没有单项 ≤ 6：可以交给学员看（第 2 关原型、第 4 关预览）。
- 核心页面继续冲到 ≥ 90；非核心页面达到 80 即可，把精力留给主流程。
- 第 5 关上线前：全部 P0 页面 ≥ 80，核心页面 ≥ 90；否则按 P1 问题处理。

## 不要做的事

- 不要用「多加阴影、多加渐变、加玻璃拟态」来掩盖层级问题。
- 不要把真实文案和内容留成 Lorem ipsum /「示例文本」。
- 不要用 emoji 代替图标，不要用纯色块冒充图片。
- 不要为了好看牺牲可读性（浅灰小字、白字压在浅色图上）或可点性（按钮太小、对比太弱）。
- 中文页面特别检查：`lang="zh-CN"`、中文字体有真实字重、正文行高 1.5–1.7、标题 `text-wrap: balance`、中文标点和全角空格不混用（见 `unslop/references/cjk.md`）。
- 不要在没重新截图的情况下宣称「已修复」。

参考文档：
- `references/visual-rubric.md`：10 个维度的 60 / 80 / 90 分标准
- `references/anti-ai-slop.md`：15 个常见「AI 味」与替代做法
- `references/interaction-states.md`：组件状态矩阵与文案规范
- `scripts/check-contrast.mjs`：WCAG 对比度检查脚本
- `scripts/design-check.sh`：一条命令跑 impeccable + hallmark 两个检测器，出报告
