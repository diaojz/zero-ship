# 第三方内容与许可

Zero Ship 的流程、Skill 正文和模板以 MIT 许可发布（见 [LICENSE](LICENSE)）。下面列出设计部分参考、改编或内置的开源项目；每个设计库的许可原文与 `SOURCE.md` 都放在它在 `.agents/design-kit/` 或 `.agents/skills/` 里的目录中。星标数为 2026-12-21 查询时的数据。

| 项目 | 星标 | 许可 | 用在哪 | 收录方式 |
|---|---|---|---|---|
| [Anthropic Skills · frontend-design](https://github.com/anthropics/skills/tree/main/skills/frontend-design) | 210,393（仓库） | Apache-2.0（[全文](.agents/skills/_licenses/anthropic-frontend-design-Apache-2.0.txt)） | `ship-polish/references/anti-ai-slop.md`、`ship-style` | 吸收「从主题和真实内容出发、避开模板化视觉套路、注意字体与界面文案、截图自评」等原则，按中文零基础场景重写 |
| [awesome-design-md](https://github.com/VoltAgent/awesome-design-md) | 143,640 | MIT | `design-kit/brands/`，被 `ship-style` 用来给学员找品牌参照 | 收录 134 个品牌的 `DESIGN.md`（提交 `990a5dc`），去掉各目录 README 与预览图；只借气质，不使用品牌名、Logo、专有字体与原文案 |
| [ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | 166,261 | MIT | `design-kit/ui-ux-pro-max/`，被 `ship-style`、`ship-design`、`ship-polish` 调用 | 完整收录 skill（含 data、references、Python 搜索脚本） |
| [taste-skill](https://github.com/Leonxlnx/taste-skill) | 131,871 | MIT | `design-kit/taste-skill/`，写作、版式、图片、动效与反套路清单 | 收录 SKILL、references、subskills、copywriting；去掉 111MB 示例图与需本地 Node 工具运行的脚本 |
| [Hallmark](https://github.com/Nutlope/hallmark) | 71,775 | MIT | `design-kit/hallmark/`，Floor 硬底线与 `sloplint.mjs` 自动检查 | 收录 SKILL、references、scripts；去掉 5.1MB 主题示例图 |
| [Vercel Agent Skills · web-design-guidelines](https://github.com/vercel-labs/agent-skills) | 36,184（规则上游 [web-interface-guidelines](https://github.com/vercel-labs/web-interface-guidelines) MIT） | MIT | `design-kit/web-design-guidelines/`，UI/UX/无障碍/性能验收 | 完整收录该 skill 与规则快照 |
| [huashu-design（花叔Design）](https://github.com/alchaincyf/huashu-design) | 32,632 | MIT | `design-kit/huashu-design/`，92 种风格库、排印推理、方向探索、评审与打磨 | 收录 references 与上游 SKILL 文档；去掉示例素材与需本地 API 的导出工具 |
| [unslop](https://github.com/heydamir/unslop) | 32,426 | CC-BY-4.0（保留作者 Damir Sokolovsky / @heydamir 署名） | `design-kit/unslop/`，反 AI 味症状、精确数值与中文排版规则 | 完整收录 skill |

## 不内置、由官方安装器装进学员项目的

`ship-setup/scripts/design-tools.sh` 在学员建项目时调用上游官方安装器，代码不进入本仓库，许可随上游：

| 项目 | 星标 | 许可 | 用在哪 |
|---|---|---|---|
| [impeccable](https://github.com/pbakaus/impeccable) | 129,148 | Apache-2.0 | 24 个设计指令（critique、audit、polish、bolder……）、63 条规则的 AI 味检测器、改完界面自动检查的钩子；`ship-polish`、`ship-design` 调用。安装后关闭匿名使用统计 |
| [emilkowalski/skills](https://github.com/emilkowalski/skills) | 67,125 | MIT | 装其中 6 个：emil-design-eng、animate、review-animations、find-animation-opportunities、break-ui、learn-taste；`ship-motion`、`ship-polish`、`ship-learn` 调用 |
| [make-interfaces-feel-better](https://github.com/jakubkrehel/make-interfaces-feel-better) | 4,687 | MIT | 界面手感细节清单；`ship-polish`、`ship-motion` 调用 |
| [shadcn/ui](https://github.com/shadcn-ui/ui) 官方 Skill | 131,195 | MIT | 网页项目（`--react`）；`ship-ui` 调用 |
| [Magic UI](https://github.com/magicuidesign/magicui) 官方 Skill | 24,396 | MIT | 网页项目（`--react`）；`ship-ui` 挑亮点零件 |

第三轮（2026-12-22）新增，同样由官方安装器或命令行临时调用，代码不进本仓库：

| 项目 | 星标 | 许可 | 用在哪 |
|---|---|---|---|
| [addyosmani/agent-skills](https://github.com/addyosmani/agent-skills) | 126,046 | MIT | 装其中 2 个：frontend-ui-engineering、accessibility-engineering；`design-tools.sh` 默认安装 |
| [google-labs-code/design.md](https://github.com/google-labs-code/design.md) | 30,151 | Apache-2.0 | `design-check.sh` 用 `lint` 校验 DESIGN.md；`ship-build` 用 `export` 生成样式 |
| [greensock/gsap-skills](https://github.com/greensock/gsap-skills) | 20,255 | MIT | `design-tools.sh --wow`，只在 L3 沉浸体验时安装 |
| [dembrandt](https://github.com/dembrandt/dembrandt) | 4,344 | MIT | `ship-style`：从学员给的网址量出设计数值 |
| [tweakcn](https://github.com/jnsahaj/tweakcn) | 10,665 | Apache-2.0 | `ship-style`：学员在网页上自己调主题（不安装） |
| [scroll-world](https://github.com/oso95/scroll-world) | 约 12k | MIT | `ship-ui` 的可选「哇」首屏，需学员自己的付费出图出视频账号 |
| [cn-font-split](https://github.com/KonghaYao/cn-font-split) | 1,273 | Apache-2.0 | `cn-fonts.md`：自己的中文字体切片 |

`ship-ui` 还会按需从 [React Bits](https://github.com/DavidHDev/react-bits)（54,722 星，MIT + Commons Clause：可以用在自己的网站和产品里，不能把组件本身拿去转卖）安装单个组件到学员项目。可选的 [gstack](https://github.com/garrytan/gstack) 设计包（MIT）由学员自己决定是否安装。

此外，`ship-motion` 与 `ship-polish` 中的交互与动效原则参考了社区公开的设计工程讨论（按压即时反馈、动效时长与缓动、只动画 `transform`/`opacity`、可中断、尊重减少动态等），以原创文字组织成零基础可执行的清单。

另评估但未内置的高星项目：[ibelick/ui-skills](https://github.com/ibelick/ui-skills)（12,494 星，MIT，和 Emil、impeccable 的覆盖面重合）、[LottieFiles/motion-design-skill](https://github.com/LottieFiles/motion-design-skill)（4,859 星，MIT，`ship-motion` 里作为延伸阅读）、[google-labs-code/stitch-skills](https://github.com/google-labs-code/stitch-skills)（18,609 星，Apache-2.0，依赖 Stitch MCP）、[ConardLi/garden-skills](https://github.com/ConardLi/garden-skills)（17,011 星，MIT）、[dickwu/apple-design-skill](https://github.com/dickwu/apple-design-skill)（9,137 星，MIT，偏 Apple HIG 审查）、[oil-oil/oil-ui](https://github.com/oil-oil/oil-ui)（4,769 星，MIT）。它们不阻断主流程，需要时可按 `docs/research.md` 的说明单独安装。

如果发现署名或许可标注有遗漏，欢迎提 Issue 指出。
