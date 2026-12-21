# 第三方内容与许可

Zero Ship 的流程、Skill 正文和模板以 MIT 许可发布（见 [LICENSE](LICENSE)）。下面列出设计部分参考、改编或内置的开源项目；每个设计库的许可原文与 `SOURCE.md` 都放在它在 `.agents/design-kit/` 或 `.agents/skills/` 里的目录中。星标数为 2026-12-21 查询时的数据。

| 项目 | 星标 | 许可 | 用在哪 | 收录方式 |
|---|---|---|---|---|
| [Anthropic Skills · frontend-design](https://github.com/anthropics/skills/tree/main/skills/frontend-design) | 210,393（仓库） | Apache-2.0（[全文](.agents/skills/_licenses/anthropic-frontend-design-Apache-2.0.txt)） | `ship-polish/references/anti-ai-slop.md`、`ship-style` | 吸收「从主题和真实内容出发、避开模板化视觉套路、注意字体与界面文案、截图自评」等原则，按中文零基础场景重写 |
| [ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | 166,261 | MIT | `design-kit/ui-ux-pro-max/`，被 `ship-style`、`ship-design`、`ship-polish` 调用 | 完整收录 skill（含 data、references、Python 搜索脚本） |
| [taste-skill](https://github.com/Leonxlnx/taste-skill) | 131,871 | MIT | `design-kit/taste-skill/`，写作、版式、图片、动效与反套路清单 | 收录 SKILL、references、subskills、copywriting；去掉 111MB 示例图与需本地 Node 工具运行的脚本 |
| [Hallmark](https://github.com/Nutlope/hallmark) | 71,775 | MIT | `design-kit/hallmark/`，Floor 硬底线与 `sloplint.mjs` 自动检查 | 收录 SKILL、references、scripts；去掉 5.1MB 主题示例图 |
| [Vercel Agent Skills · web-design-guidelines](https://github.com/vercel-labs/agent-skills) | 36,184（规则上游 [web-interface-guidelines](https://github.com/vercel-labs/web-interface-guidelines) MIT） | MIT | `design-kit/web-design-guidelines/`，UI/UX/无障碍/性能验收 | 完整收录该 skill 与规则快照 |
| [huashu-design（花叔Design）](https://github.com/alchaincyf/huashu-design) | 32,632 | MIT | `design-kit/huashu-design/`，92 种风格库、排印推理、方向探索、评审与打磨 | 收录 references 与上游 SKILL 文档；去掉示例素材与需本地 API 的导出工具 |
| [unslop](https://github.com/heydamir/unslop) | 32,426 | CC-BY-4.0（保留作者 Damir Sokolovsky / @heydamir 署名） | `design-kit/unslop/`，反 AI 味症状、精确数值与中文排版规则 | 完整收录 skill |

此外，`ship-motion` 与 `ship-polish` 中的交互与动效原则参考了社区公开的设计工程讨论（按压即时反馈、动效时长与缓动、只动画 `transform`/`opacity`、可中断、尊重减少动态等），以原创文字组织成零基础可执行的清单。

另评估但未内置的高星项目：[google-labs-code/stitch-skills](https://github.com/google-labs-code/stitch-skills)（18,609 星，Apache-2.0，依赖 Stitch MCP）、[ConardLi/garden-skills](https://github.com/ConardLi/garden-skills)（17,011 星，MIT）、[dickwu/apple-design-skill](https://github.com/dickwu/apple-design-skill)（9,137 星，MIT，偏 Apple HIG 审查）、[oil-oil/oil-ui](https://github.com/oil-oil/oil-ui)（4,769 星，MIT）。它们不阻断主流程，需要时可按 `docs/research.md` 的说明单独安装。

如果发现署名或许可标注有遗漏，欢迎提 Issue 指出。
