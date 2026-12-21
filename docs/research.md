# 调研依据与取舍（2026-12）

> 记录 Zero Ship 为什么这样设计：参考了哪些做法、纠正了哪些最初的设想、哪些东西明确不用。

## 一、行业现状：从「随便聊」到「先写规格」

2026 年的主流共识是，随手聊天式的 vibe coding 正在被**规格驱动开发**（Spec-Driven Development，SDD）取代。先把要做什么写成文件、确认之后再生成代码；决策落在文件里，不留在聊天记录里。Thoughtworks 技术雷达在 2025 年 11 月把它列为新兴最佳实践。几种做法的共同点如下：

| 做法 | 来源 | Zero Ship 里怎么落地 |
|---|---|---|
| 让 AI 采访你，再写规格 | Anthropic Claude Code 最佳实践 | 第 1 关一问一答写 PRD |
| 规格写完后开新会话执行 | Anthropic 最佳实践 | 一关一窗 |
| 给 AI 一个能自己判断对错的检查手段（测试） | Anthropic 最佳实践 | 第 4 关先写验收测试 |
| 用干净的上下文做审查 | 社区 SDD 实践 | 交给 Codex 或子 agent 审查 |
| 规则文件短而精（200 行以内，删掉不影响结果的就删） | Anthropic 最佳实践 | AGENTS.md 保持精简，细节放进 Skill |
| 把经验写进 `docs/solutions/`，下次规划时读取 | Compound Engineering | 第 8 关飞轮、`my/` |
| 上下文用到一半左右就主动交接，不等自动压缩 | 社区上下文管理实践 | `.ship/progress.md` 交接 |

也有人提醒不要过度：改一个按钮颜色不需要写 200 行规格。Zero Ship 的规格粒度按模块定，小改动直接做。

## 二、对最初设想的纠正

| 最初的说法 | 调研结论 | 调整 |
|---|---|---|
| 用 Open Interpreter 操作页面和 App | 2026 年 7 月它用 Rust 彻底重写，变成了基于 Codex 的编码 agent，主打驱动开源模型。原来那种「让模型在本机执行代码、操作电脑」的 Python 版已经转给社区维护 | **不用**。操作网页用 agent-browser，操作桌面 App 用 Claude Computer Use |
| 把 gstack、Superpowers 等全家桶都装上 | 三大技能包的定位不同：gstack 管决策和 QA，Superpowers 管开发纪律，Compound Engineering 管经验沉淀，三者有 6 项功能重叠。Superpowers 把 `using-git-worktrees` 列为必经步骤 | **只装 gstack 官方核心包**（通过 `--pack` 选择性安装，方便以后升级）；不装 Superpowers；借鉴 Compound 的沉淀思路，由 Zero Ship 自己实现 |
| 用 Claude Code 的命令行 | 学员习惯用 App。Claude 桌面 App 的 Code 页就是 Claude Code，支持 Skill、插件、终端、差异查看；Codex 已经并入 ChatGPT 桌面 App | **全程用 App**，命令由 AI 在后台执行 |
| Skill 分别给每个 AI 写一份 | Agent Skills（SKILL.md）在 2025 年 12 月成为开放标准，2026 年 10 月捐给 Linux 基金会。Codex、Gemini CLI、Cursor 都读 `.agents/skills/` | **只写一份**，放在 `.agents/skills/`，Claude 通过链接读取 |
| 避开 worktree | 正确。Claude 桌面 App 的 Worktree 开关默认关闭，但 Codex、Superpowers 默认会用 | 在 workflow 2.3 写明关掉的方法 |
| Figma 只能读设计稿 | 2026 年起，Figma 官方 MCP 可以直接写入画布（`use_figma`），还能把运行中的网页转成 Figma 图层。写入画布功能在测试期免费 | 第 2 关默认出 HTML 原型，需要精细设计稿时写入 Figma |
| 技术栈让 AI 自由发挥 | 零基础用户最常见的事故是密钥泄露和数据库没开权限（例如 CVE-2025-48757：170 个应用通过 Supabase 公开密钥泄露数据；2026 年 Moltbook 泄露 150 万个令牌） | 固定默认技术栈，加上六条安全底线（workflow 2.4） |

## 三、技能包取舍

| 技能包 | 结论 | 用哪些 |
|---|---|---|
| [gstack](https://github.com/garrytan/gstack)（MIT） | **官方安装，只装核心包** | `/office-hours`、`/autoplan`、`/plan-eng-review`、`/review`、`/qa`、`/careful`；设计包可选：`/plan-design-review`、`/design-review` |
| [Compound Engineering](https://github.com/EveryInc/compound-engineering-plugin)（MIT） | 只借鉴思路，不安装 | 「做完就沉淀、下次先读经验」的飞轮 |
| [Superpowers](https://github.com/obra/superpowers)（MIT） | 不装 | 强制使用 worktree，而且和 gstack 重叠 |
| Anthropic 官方 Skill | 按需安装；设计要点已吸收进 Zero Ship | `frontend-design`（Apache-2.0，吸收进 `ship-style` / `ship-polish`）、`webapp-testing`、`skill-creator` |
| 设计类工具 Skill | 建项目时用官方安装器装进项目 | impeccable、emilkowalski/skills（6 个）、make-interfaces-feel-better；网页项目加 shadcn、magic-ui（见第四节） |
| [ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill)（MIT，166k 星） | 内置到 `.agents/design-kit/` | 完整 skill：50+ 风格、配色、字体、UX 规则与搜索脚本 |
| [taste-skill](https://github.com/Leonxlnx/taste-skill)（MIT，132k 星） | 内置 references/subskills | 写作、排版、版式、图片、动效、反套路清单 |
| [Hallmark](https://github.com/Nutlope/hallmark)（MIT，72k 星） | 内置到 `.agents/design-kit/` | Floor 硬底线、排版/交互细节、`sloplint.mjs` 自动检查 |
| [Vercel web-design-guidelines](https://github.com/vercel-labs/agent-skills)（36k 星仓库，规则 MIT） | 内置规则快照 | 191 条 UI/UX/无障碍/性能检查 |
| [花叔Design](https://github.com/alchaincyf/huashu-design)（MIT，33k 星） | 内置 references | 92 种中文友好风格库、排印推理、评审与打磨循环 |
| [unslop](https://github.com/heydamir/unslop)（CC-BY-4.0，32k 星） | 完整内置 | 反 AI 味症状、间距/颜色/字体/动效数值、中日韩排版规则 |
| 社区设计工程类 Skill（emil-design-eng、apple-design、prototype 等） | 只借鉴原则 | 按压即时反馈、动效时长与缓动、可中断、审美纠正沉淀，写成 `ship-motion` / `ship-polish` |
| Figma 官方插件 | 安装 | `figma-use` 等 |
| [GitHub Spec Kit](https://github.com/github/spec-kit) | 不装 | 思路和第 1、3 关一致，但对新手来说太重 |

Zero Ship 的关卡 Skill 只负责**串流程、定卡点、管进度**，具体的专业动作调用上面这些现成 Skill。上游一更新，Zero Ship 直接受益。

## 四、视觉设计能力调研（2026-12）

零基础学员不懂代码和后端，靠界面判断产品靠不靠谱；生硬的默认表单和「AI 模板脸」会让他们直接觉得不专业。所以设计不是加分项，而是让学员「越用越爽」的关键。

### 4.1 两轮调研

- **第一轮（2026-12-21 下午）**：按关键词搜 Skill 仓库，内置了 6 个资料库，写了 `ship-style`、`ship-polish`、`ship-motion`。维护者复核时认为范围太窄。
- **第二轮（2026-12-21 晚）**：改成逐个用 GitHub API 查候选仓库的实际星标、许可和最近更新，并按 topic（`agent-skills`、`claude-skills`、`design-md`）扫榜。补上了第一轮漏掉的四个大项目：impeccable（129k）、awesome-design-md（144k）、emilkowalski/skills（67k）、gstack 设计包（145k 仓库），以及完全空着的「组件层」（shadcn/ui 131k、React Bits 55k、Magic UI 24k）。

### 4.2 候选与取舍（星标为 2026-12-21 GitHub API 实测）

| 项目 | 星标 | 许可 | 强在哪 | 结论 |
|---|---:|---|---|---|
| [anthropics/skills](https://github.com/anthropics/skills)（frontend-design） | 210,472 | Apache-2.0 | 官方，反模板化视觉方法 | 原则改写进 `ship-polish`、`ship-style` |
| [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | 166,363 | MIT | 风格、配色、字体、UX 规则可搜索，生成设计系统 | 内置 `design-kit/ui-ux-pro-max` |
| [garrytan/gstack](https://github.com/garrytan/gstack)（设计包） | 145,235 | MIT | design-consultation、design-shotgun（多版设计图）、design-html、design-review | 可选：`setup --pack design`；design-shotgun 走 OpenAI 付费出图，用前确认 |
| [VoltAgent/awesome-design-md](https://github.com/VoltAgent/awesome-design-md) | 143,640 | MIT | 134 个真实品牌网站的 DESIGN.md | **新增内置** `design-kit/brands`：学员说不清感觉时，直接挑品牌参照 |
| [Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill) | 131,962 | MIT | 艺术指导、写作、版式、动效参考 | 内置参考资料 |
| [shadcn-ui/ui](https://github.com/shadcn-ui/ui) | 131,195 | MIT | 无障碍做好的基础控件 + 官方 Skill + 统一的组件安装命令 | **新增**：`ship-ui` 的基础零件，`design-tools.sh --react` 装官方 Skill |
| [pbakaus/impeccable](https://github.com/pbakaus/impeccable) | 129,148 | Apache-2.0 | 24 个设计指令、63 条规则的确定性检测器、改完界面自动检测的钩子，支持 Claude / Codex / Gemini | **新增，官方安装器装进每个项目**；检测器进 `design-check.sh` |
| [Nutlope/hallmark](https://github.com/Nutlope/hallmark) | 71,833 | MIT | Floor 硬底线、`sloplint` | 内置；`design-check.sh` 的第二个检测器 |
| [emilkowalski/skills](https://github.com/emilkowalski/skills) | 67,125 | MIT | Vercel / Linear 设计工程师的动效与交互判断：animate、review-animations、break-ui、learn-taste 等 | **新增，官方安装器装 6 个** |
| [ChromeDevTools/chrome-devtools-mcp](https://github.com/ChromeDevTools/chrome-devtools-mcp) | 64,032 | BSD-3-Clause | 让 AI 看真实页面、性能和报错 | 已在工具地图（第 4 关调试） |
| [DavidHDev/react-bits](https://github.com/DavidHDev/react-bits) | 54,722 | MIT + Commons Clause | 动效组件，shadcn 命令可装 | **新增**：`ship-ui` 的亮点零件（可用在自己的网站，不能转卖组件） |
| [motiondivision/motion](https://github.com/motiondivision/motion) | 37,087 | MIT | React 动画库 | 已在 tech-stack：需要布局动画、手势时才引入 |
| [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills) | 36,186 | 规则 MIT | 191 条 UI / 无障碍 / 性能规则 | 内置 |
| [alchaincyf/huashu-design](https://github.com/alchaincyf/huashu-design) | 32,649 | MIT | 中文风格库、排印、评审与打磨 | 内置 references |
| [heydamir/unslop](https://github.com/heydamir/unslop) | 32,498 | CC-BY-4.0 | 去 AI 味数值、中日韩排版 | 内置 |
| [magicuidesign/magicui](https://github.com/magicuidesign/magicui) | 24,396 | MIT | 动效组件 + 官方 Skill | **新增**：`ship-ui` 亮点零件，`--react` 装官方 Skill |
| [greensock/gsap-skills](https://github.com/greensock/gsap-skills) | 20,252 | MIT | GSAP 官方 Skill | 不默认装：只有 L3 沉浸体验才用 GSAP |
| [google-labs-code/stitch-skills](https://github.com/google-labs-code/stitch-skills) | 18,628 | Apache-2.0 | Stitch 设计 Skill；DESIGN.md 格式来源之一 | 不内置：依赖 Stitch 服务；**格式采用** |
| [ibelick/ui-skills](https://github.com/ibelick/ui-skills) | 12,494 | MIT | 设计工程 Skill 合集 | 不装：与 Emil、impeccable 重合 |
| [LottieFiles/motion-design-skill](https://github.com/LottieFiles/motion-design-skill) | 4,859 | MIT | 动效原理（时长、缓动、编排） | `ship-motion` 延伸阅读 |
| [jakubkrehel/make-interfaces-feel-better](https://github.com/jakubkrehel/make-interfaces-feel-better) | 4,687 | MIT | 界面手感细节 | **新增，官方安装器装** |
| [dembrandt/dembrandt](https://github.com/dembrandt/dembrandt) | 4,344 | MIT | 从任意网址提取 DESIGN.md | 不默认装：品牌库已覆盖常见参照，需要时单独用 |

被替换掉的：第一轮引用的 `KAOPU-XiaoPu/web-design`（星标不足，维护者要求移除）。

### 4.3 接入原则

1. **工具类走官方安装器，资料类内置**。impeccable 有引擎二进制和钩子、Emil 的 Skill 更新频繁，拷进仓库会过时也拿不到钩子，所以由 `design-tools.sh` 在建项目时装进项目（版本锁在 `skills-lock.json`）；品牌规范、规则清单这类纯文字放进 `.agents/design-kit/`，不联网也能读。
2. **规范文件用通用格式**。`docs/design.md` 改为项目根目录 `DESIGN.md`（开头 YAML 设计令牌 + 固定标题），新增 `PRODUCT.md`。impeccable、Google Stitch、awesome-design-md 都认这个格式，上游工具不用额外引导就能读到。
3. **先机器查，再人眼看**。两个确定性检测器（impeccable、hallmark）的结果稳定可复现，先清零；再用 impeccable critique 和 10 维度评分做判断。
4. **Zero Ship 只管串流程和定门槛**，具体动作交给上游 Skill，上游更新时学员直接受益。

### 4.4 落地：设计七步

| 步 | 负责 | 工具 |
|---|---|---|
| ① 说感觉 | `ship-prd`、`ship-style` | 品味访谈、`PRODUCT.md` |
| ② 找参照 | `ship-style` | `design-kit/brands`（134 个品牌） |
| ③ 看样张 | `ship-style` | ui-ux-pro-max、花叔、impeccable bolder / quieter |
| ④ 定规范 | `ship-design` | `DESIGN.md` 通用格式 + 体验剧本 |
| ⑤ 用好零件 | `ship-ui`（新增） | shadcn/ui、Magic UI、React Bits |
| ⑥ 调手感 | `ship-motion` | Emil 的 animate / review-animations |
| ⑦ 挑毛病 | `ship-polish` | `design-check.sh`、impeccable critique / audit、break-ui |
| + 记口味 | `ship-learn` | learn-taste、`my/` |

### 4.5 第三轮：补流程上的缺口（2026-12-22）

前两轮把「资料」和「审查」配齐了，第三轮按设计七步逐步找**还没有工具的环节**，每个候选都实际跑过命令再决定（星标为 2026-12-21 GitHub API 实测）：

| 缺口 | 项目 | 星标 | 许可 | 实测 | 结论 |
|---|---|---:|---|---|---|
| 学员只会说「我喜欢这个网站」 | [dembrandt](https://github.com/dembrandt/dembrandt) | 4,344 | MIT | `npx dembrandt linear.app --design-md` 生成 416 行 DESIGN.md；`--screenshot` 同时截首屏 | **接入 `ship-style` 第一步**。量出的命名会错位，只当参照 |
| DESIGN.md 写得对不对没人查 | [google-labs-code/design.md](https://github.com/google-labs-code/design.md) | 30,151 | Apache-2.0 | `lint` 查出 linear 规范里一处 1.06:1 的对比度；`export --format css-tailwind / css-vars` 可直接生成样式 | **lint 进 `design-check.sh`，export 进 `ship-build`** |
| 学员想自己动手调 | [tweakcn](https://github.com/jnsahaj/tweakcn) | 10,665 | Apache-2.0 | 网页工具，打开即用 | **接入 `ship-style` 第五步**：拖滑块调主题，导出 CSS 给 AI |
| 想一次多看几版 | Claude Design（Anthropic，2026-04-17 推出，Pro 及以上订阅）、[Google Stitch](https://stitch.withgoogle.com)（免费、按月限量，需能访问 Google） | — | 商业服务 | 账号在学员手里 | **可选**：出草稿当参照，发需求前去掉隐私 |
| 工程级前端与无障碍 | [addyosmani/agent-skills](https://github.com/addyosmani/agent-skills)（frontend-ui-engineering、accessibility-engineering） | 126,046 | MIT | `npx skills add … -s` 装进项目成功 | **进 `design-tools.sh` 默认安装** |
| 现成组件不够 | [21st.dev](https://21st.dev)（[magic-mcp](https://github.com/21st-dev/magic-mcp) 7,163 星） | — | 各组件作者自定 | 用 shadcn 命令按地址安装 | **进 `ship-ui`**，逐个看许可 |
| L3 沉浸体验 | [greensock/gsap-skills](https://github.com/greensock/gsap-skills) | 20,255 | MIT | `npx skills add` 装上 9 个 GSAP Skill | **`design-tools.sh --wow`**；GSAP 本体 2025-04-30 起全部免费、可商用 |
| 首屏「哇」 | [oso95/scroll-world](https://github.com/oso95/scroll-world) | 约 12k | MIT | 需付费出图出视频账号 | **写进 `ship-ui` 的可选项**，先发花钱确认卡、先样后批 |
| 中文字体（此前完全空白） | [霞鹜文楷](https://github.com/lxgw/LxgwWenKai)（27,616，OFL）、思源黑体 / 宋体（OFL）、[cn-font-split](https://github.com/KonghaYao/cn-font-split)（1,273，Apache-2.0） | — | 见左 | Google Fonts 把思源黑体切成 101 个字符范围小块；`next/font` 构建时下载、浏览器不连 Google | **新增 `ship-design/references/cn-fonts.md`** |

评估后不接入：[Dammyjay93/interface-design](https://github.com/Dammyjay93/interface-design)（6,171 星，和 DESIGN.md + learn-taste 重复）；另外十几个「网址转 DESIGN.md」的小仓库（Paidax01/web-to-design-md 452 星，其余几十星）不如 dembrandt 成熟。

## 五、多模态工具与费用（2026-12 价格，以官网为准）

- **Grok Imagine Video 1.5**：按秒计费，720p 每秒 0.14 美元，15 秒约 2.1 美元；生成视频时自带声音；单条 1 到 15 秒。批量生成很费钱，所以必须先样后批。
- **生图**：Codex 自带的生图功能在订阅额度内；需要排版文字的图要逐张检查（AI 写的字常有错字）。
- **TTS / ASR**：如果是产品功能，在第 3 关按语种、价格、延迟选型；如果只是做素材，用订阅自带的能力。

## 参考来源

- [Claude Code 最佳实践社区汇总 shanraisshan/claude-code-best-practice](https://github.com/shanraisshan/claude-code-best-practice)
- [Spec-Driven Development with Claude Code](https://www.claudedevelopers.net/spec-driven-development-claude-code/)
- [Stop vibe coding your apps（SDD 分步指南）](https://genaiunplugged.substack.com/p/stop-vibe-coding-your-apps-spec-driven)
- [gstack vs Superpowers vs Compound Engineering 对比](https://dbggr.dev/articles/agent-skill-libraries-compared/)
- [Agent Skills 开放标准说明](https://agentscamp.com/guides/skills/agent-skills-open-standard)
- [Claude Code 上下文管理：compact / handoff / 新会话](https://thejuliekaiser.com/claude-code-compact-handoff/)
- [Claude Code 桌面版并行会话与 worktree 设置](https://zenolab.app/blog/claude-code-desktop-parallel-sessions/)
- [Codex App 发布（Simon Willison）](https://simonwillison.net/2026/Feb/2/introducing-the-codex-app/)
- [Figma：画布向 agent 开放](https://www.figma.com/blog/the-figma-canvas-is-now-open-to-agents/)
- [Open Interpreter Rust 重写](https://www.promptquorum.com/power-local-llm/open-interpreter-review)
- [Supabase 安全清单（vibe coding 应用）](https://www.scanmysaas.com/guides/supabase-security-for-vibe-coded-apps)
- [2026 vibe coding 技术栈](https://thevibelog.dev/blog/vibe-coding-tech-stack-2026/)
- [xAI 视频生成 API 价格](https://www.developersdigest.tech/models/video-generation/xai)
- [anthropics/skills（frontend-design 等官方 Skill）](https://github.com/anthropics/skills)
- [gstack 的 design-review](https://github.com/garrytan/gstack)
- [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill)
- [Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill)
- [Nutlope/hallmark](https://github.com/Nutlope/hallmark)
- [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills)
- [alchaincyf/huashu-design](https://github.com/alchaincyf/huashu-design)
- [heydamir/unslop](https://github.com/heydamir/unslop)
- [pbakaus/impeccable](https://github.com/pbakaus/impeccable)
- [VoltAgent/awesome-design-md](https://github.com/VoltAgent/awesome-design-md)
- [emilkowalski/skills](https://github.com/emilkowalski/skills)
- [shadcn-ui/ui](https://github.com/shadcn-ui/ui)
- [magicuidesign/magicui](https://github.com/magicuidesign/magicui)
- [DavidHDev/react-bits](https://github.com/DavidHDev/react-bits)
