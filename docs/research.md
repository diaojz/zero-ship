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

零基础学员不懂代码和后端，靠界面判断产品靠不靠谱；生硬的默认表单和「AI 模板脸」会让他们直接觉得不专业。2026-12-21 按 GitHub 星标从宽搜了一批设计类 Skill 仓库（关键词覆盖 claude/ui-ux/frontend design/taste/anti-slop 等），候选与取舍如下（星标为查询当日数据）：

| 项目 | 星标 | 许可 | 强在哪 | 结论 |
|---|---:|---|---|---|
| [anthropics/skills](https://github.com/anthropics/skills)（frontend-design） | 210k | Apache-2.0 | 官方出品，反模板化视觉方法、字体、文案、截图自评 | 保留：原则改写进 `ship-polish` 与 `ship-style` |
| [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | 166k | MIT | 50+ 风格、194 套配色、74 组字体、141 条 UX 规则，可搜索、可生成整套 design system，含 Python 脚本 | **完整内置** `design-kit/ui-ux-pro-max` |
| [Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill) | 132k | MIT | 艺术指导 + 参考图 + 浏览器检查；43 份写作/版式/动效/反套路参考资料 | **内置参考资料** `design-kit/taste-skill`（去掉 111MB 示例图和本地脚本） |
| [Nutlope/hallmark](https://github.com/Nutlope/hallmark) | 72k | MIT | 硬底线 Floor、50 套主题、真实浏览器 `sloplint` 自动挑 AI 味 | **内置** `design-kit/hallmark`（去掉主题 jpg） |
| [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills)（web-design-guidelines） | 36k | 规则上游 MIT | Vercel 官方 191 条无障碍/表单/焦点/性能检查 | **内置** `design-kit/web-design-guidelines` |
| [alchaincyf/huashu-design](https://github.com/alchaincyf/huashu-design) | 33k | MIT | 中文，92 种带还原度的风格库、排印推理、三方向初稿、评审与打磨循环 | **内置 references** `design-kit/huashu-design` |
| [heydamir/unslop](https://github.com/heydamir/unslop) | 32k | CC-BY-4.0 | 逐层红笔批改式去 AI 味，间距/颜色/字体/图标/动效/文案九轮，含中日韩排版规则 | **完整内置** `design-kit/unslop` |
| [google-labs-code/stitch-skills](https://github.com/google-labs-code/stitch-skills) | 19k | Apache-2.0 | Google Stitch 的设计 Skill 库 | 未内置：依赖 Stitch MCP 服务 |
| [ConardLi/garden-skills](https://github.com/ConardLi/garden-skills) | 17k | MIT | web-design-engineer、信息图、演示视频等综合 Skill | 评估后不内置：覆盖面偏多，核心设计部分已被上面几项覆盖 |
| [dickwu/apple-design-skill](https://github.com/dickwu/apple-design-skill) | 9k | MIT | 基于 Apple HIG 的跨平台 UI 审查 | 评估后不内置：偏原生/跨端审查，Web 排版与反 AI 味有更合适选择 |
| [oil-oil/oil-ui](https://github.com/oil-oil/oil-ui) | 4.8k | MIT | 探索不同方向并排比较 | 思路与 `ship-style` 重合，未内置 |
| [superdesigndev/superdesign-skill](https://github.com/superdesigndev/superdesign-skill) | 1.2k | MIT | 把 AI 味 UI 改成可交付界面 | 星标和覆盖面弱于 unslop / hallmark，未内置 |

结论：把最高星、许可清晰、且能被零基础流程直接调用的六个项目放进 `.agents/design-kit/`（每个目录带 `SOURCE.md`：仓库、星标、许可、收录/删减说明、用法），再写三个 Zero Ship 原生 Skill 把它们串进关卡：

1. `ship-style`：解决「学员说不清想要什么」——品味访谈 + 10 个种子 + ui-ux-pro-max 风格系统 + 花叔 92 风格库 + taste-skill 写作文案 + 三张高完成度样张对比。
2. `ship-polish`：解决「AI 只交 60 分及格品」——100 分制评分，80 分才允许给学员看、核心页面冲 90；反 AI 味清单 + unslop 九轮数值 + hallmark `sloplint` 自动检查 + Vercel 191 条规则 + 对比度脚本 + 重新截图复核。
3. `ship-motion`：解决「界面生硬没反应」——按压即时反馈、克制动效、默认 L1/L2、少依赖、尊重减少动态；细节取自 taste-skill / hallmark / unslop 的动效参考。

三个 Skill 嵌入而不是游离于流程：第 1 关补「视觉与感受」，第 2 关完整走一遍并留 `docs/design-review.md`，第 4 关每个模块发预览前必须 ≥ 80，第 5 关上线前全量验收，第 8 关把「不好看 / 太 AI」的纠正沉淀进 `my/rules.md` 和 `my/style-library/`，下个项目开工先读。

## 五、多模态工具与费用（2026-12 价格，以官网为准）

- **Grok Imagine Video 1.5**：按秒计费，720p 每秒 0.14 美元，15 秒约 2.1 美元；生成视频时自带声音；单条 1 到 15 秒。批量生成很费钱，所以必须先样后批。
- **生图**：Codex 自带的生图功能在订阅额度内；需要排版文字的图要逐张检查（AI 写的字常有错字）。
- **TTS / ASR**：如果是产品功能，在第 3 关按语种、价格、延迟选型；如果只是做素材，用订阅自带的能力。

## 六、面向零基础的同类项目（2026-12-28 查看）

只读了各项目的 README，没有逐个实际使用；星标为当日数据。

| 项目 | 星标 | 许可 | 值得学的 | Zero Ship 怎么做 |
|---|---:|---|---|---|
| [datawhalechina/easy-vibe](https://github.com/datawhalechina/easy-vibe) | 20.7k | CC BY-NC-SA 4.0 | 先让新手很快成功一次；讲用户调研和需求验证 | 新增「先试一下」和「上线之后」。许可限制商用，只借鉴思路，不复制内容 |
| [liyupi/ai-guide](https://github.com/liyupi/ai-guide) | 23.3k | GitHub 未识别出标准许可 | 按人群给学习路径，资源集中 | 新增 `docs/resources.md`，按情况指路，不搬运内容 |
| [phuryn/product-engineering](https://github.com/phuryn/product-engineering) | 1.3k | MIT | 带示例的全程演示；小改动走轻流程；新人盲读检查；上线后看真实行为 | 新增 `playbook/walkthrough.md`、`ship-build`「小改动走简化流程」 |
| [lightarktech/founder-coding-skills](https://github.com/lightarktech/founder-coding-skills) | 2 | MIT | 先报坏消息并附证据；用机制代替口头规则 | 「继续」时的汇报把问题和风险放在最前面 |
| [hjsh200219/novice](https://github.com/hjsh200219/novice) | 1 | MIT | 术语解释随熟悉程度减少 | 暂不做：先保证每个词都讲清楚 |

**差别在哪**：教程类项目教人，学员自己跟着练；Zero Ship 给 AI 立规矩，由 AI 带着学员做自己的项目。所以不去重复写教程，概念和工具大全交给上面这些项目，Zero Ship 只把「带着做完」这件事做扎实。

**还欠的**：没有零基础学员完整走通的记录，这比再加功能更重要，见[建设路线](roadmap.md)待办。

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
