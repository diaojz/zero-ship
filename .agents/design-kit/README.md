# design-kit · Zero Ship 内置的设计资料

这里放的是**纯资料**（文字规范、数据表、检查脚本），不联网也能读，由 `ship-style`、`ship-design`、`ship-ui`、`ship-motion`、`ship-polish` 按需调用，不会自动注册成全局 Skill。每个目录的 `SOURCE.md` 写明来源仓库、星标、许可和删减了什么。

**工具类 Skill 不放这里**：impeccable、Emil Kowalski 的动效 Skill、make-interfaces-feel-better、shadcn、Magic UI 由 `ship-setup/scripts/design-tools.sh` 用上游官方安装器装进每个学员项目（版本锁在项目的 `skills-lock.json`），能跟着上游更新，impeccable 还会挂上「改完界面自动查 AI 味」的钩子。

## 遇到什么情况，翻哪一份

| 情况 | 先看 | 再看 |
|---|---|---|
| 学员说不清想要什么感觉 | `brands/INDEX.md`「按感觉找」，截几个官网给他挑 | `../skills/ship-style/references/taste-interview.md` |
| 要定 2–3 个风格方向 | `brands/<品牌>.md`、`../skills/ship-style/references/style-seeds.md` | `ui-ux-pro-max`（`--design-system`）、`huashu-design/references/design-styles.md`、`directions.md` |
| 学员只给了一个喜欢的网址 | `npx -y dembrandt@latest <网址> --design-md`（见 `../skills/ship-style/SKILL.md` 第一步） | `brands/INDEX.md` 里有没有同一家 |
| 选字体、定字号层级、中文排版 | `../skills/ship-design/references/cn-fonts.md`、`huashu-design/references/typography.md`、`unslop/references/cjk.md` | `ui-ux-pro-max --domain typography` |
| 配色 | `ui-ux-pro-max --domain color` | `unslop/references/tokens.md`、对比度脚本 `../skills/ship-polish/scripts/check-contrast.mjs` |
| 写界面文案、去掉「AI 腔」 | `taste-skill/references/writing.md`、`copy-tells.md` | `huashu-design/references/content-guidelines.md` |
| 页面看着「很 AI」 | 跑 `../skills/ship-polish/scripts/design-check.sh` | `unslop/references/signs.md`、`../skills/ship-polish/references/anti-ai-slop.md` |
| 控件状态、交互细节 | `hallmark/references/interaction-and-states.md` | `taste-skill/references/interactions.md`、`web-design-guidelines/references/command.md` |
| 动效 | 项目里的 `animate`、`review-animations` Skill | `taste-skill/references/motion.md`、`hallmark/references/microinteractions.md`、`huashu-design/references/animation-pitfalls.md` |
| 交付前全面检查 | `web-design-guidelines/references/command.md`（191 条） | `ui-ux-pro-max/references/pro-rules.md`、`hallmark/references/gates.md` |

## 收录清单

| 目录 | 上游（星标，2026-12-21） | 许可 |
|---|---|---|
| `brands/` | [VoltAgent/awesome-design-md](https://github.com/VoltAgent/awesome-design-md)（143,640） | MIT |
| `ui-ux-pro-max/` | [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill)（166,363） | MIT |
| `taste-skill/` | [Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill)（131,962） | MIT |
| `hallmark/` | [Nutlope/hallmark](https://github.com/Nutlope/hallmark)（71,833） | MIT |
| `web-design-guidelines/` | [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills)（36,186） | 规则 MIT |
| `huashu-design/` | [alchaincyf/huashu-design](https://github.com/alchaincyf/huashu-design)（32,649） | MIT |
| `unslop/` | [heydamir/unslop](https://github.com/heydamir/unslop)（32,498） | CC-BY-4.0（保留署名） |

更新上游：维护者按各 `SOURCE.md` 的收录说明重新拷贝，改星标和提交号，写进 `CHANGELOG.md`。
