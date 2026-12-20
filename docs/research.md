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
| Anthropic 官方 Skill | 按需安装 | `frontend-design`、`webapp-testing`、`skill-creator` |
| Figma 官方插件 | 安装 | `figma-use` 等 |
| [GitHub Spec Kit](https://github.com/github/spec-kit) | 不装 | 思路和第 1、3 关一致，但对新手来说太重 |

Zero Ship 的关卡 Skill 只负责**串流程、定卡点、管进度**，具体的专业动作调用上面这些现成 Skill。上游一更新，Zero Ship 直接受益。

## 四、多模态工具与费用（2026-12 价格，以官网为准）

- **Grok Imagine Video 1.5**：按秒计费，720p 每秒 0.14 美元，15 秒约 2.1 美元；生成视频时自带声音；单条 1 到 15 秒。批量生成很费钱，所以必须先样后批。
- **生图**：Codex 自带的生图功能在订阅额度内；需要排版文字的图要逐张检查（AI 写的字常有错字）。
- **TTS / ASR**：如果是产品功能，在第 3 关按语种、价格、延迟选型；如果只是做素材，用订阅自带的能力。

## 五、待补充

- **非程序员作者的工作流分享**：等维护者提供原始材料后整理进 `playbook/`。
- **维护者本人的程序员视角工作流**：从历史会话中提炼，计划见 roadmap。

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
