# 第三方内容与许可

Zero Ship 的流程、Skill 正文和模板以 MIT 许可发布（见 [LICENSE](LICENSE)）。下面列出在设计部分参考或改编过的开源项目；相应许可全文保存在 [`.agents/skills/_licenses/`](.agents/skills/_licenses/)。

| 项目 | 作者 | 许可 | 用在哪 | 说明 |
|---|---|---|---|---|
| [Anthropic Skills · frontend-design](https://github.com/anthropics/skills/tree/main/skills/frontend-design) | Anthropic | Apache-2.0（[全文](.agents/skills/_licenses/anthropic-frontend-design-Apache-2.0.txt)） | `ship-polish/references/anti-ai-slop.md`、`ship-style` | 吸收了「从主题和真实内容出发、避开模板化视觉套路、注意字体与界面文案、截图自评」等原则，按中文零基础场景重写，未原样复制长段落 |
| [web-design](https://github.com/KAOPU-XiaoPu/web-design) | KAOPU-XiaoPu | MIT（[全文](.agents/skills/_licenses/web-design-MIT.txt)） | `ship-style/references/style-seeds.md`、`ship-design/design-template.md`、`ship-polish` | 参考了风格种子、DESIGN.md 结构与质量检查项的分类方式，内容针对 Zero Ship 重写与合并 |

此外，`ship-motion` 与 `ship-polish` 中的交互与动效原则参考了社区公开的设计工程讨论（按压即时反馈、动效时长与缓动、只动画 `transform`/`opacity`、可中断、尊重减少动态等），以原创文字组织成零基础可执行的清单，不包含第三方代码或大段原文。

如果发现署名或许可标注有遗漏，欢迎提 Issue 指出。
