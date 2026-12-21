# 更新记录

每次发版在这里写清「学员能感受到的变化」，对 AI 说「更新 Zero Ship」时，AI 会照着这份文件告诉你这次更新了什么。版本号规则和发版步骤见 [docs/maintaining.md](docs/maintaining.md)。

格式：每个版本下按「新增 / 改进 / 修复 / 需要你做」分组，没有的分组不写。「需要你做」只在更新后学员要手动处理时出现。

## 未发布

### 新增

- **贴个网址就能定风格**：喜欢哪个网站，把网址发给 AI，它用 dembrandt 量出那个网站的配色、字体、间距和动效，当参照做样张；颜色圆角想自己调，打开 tweakcn 拖滑块，调好导出给 AI。
- **中文字体指南**（`ship-design/references/cn-fonts.md`）：按感觉选字（思源黑体 / 思源宋体 / 霞鹜文楷），用 `next/font` 构建时下载、按需加载，国内也不会卡在 Google 上。
- **DESIGN.md 自动校验和导出**：`design-check.sh` 多了第三个检查（Google 的 design.md lint，查格式和对比度）；第 4 关用 `design.md export` 把规范直接转成 Tailwind 主题。
- 建项目时多装两个前端工程 Skill（addyosmani 的 frontend-ui-engineering、accessibility-engineering，126k 星）；想要滚动叙事这类沉浸效果时，`design-tools.sh --wow` 装 GSAP 官方 Skill。`ship-ui` 新增 21st.dev 组件市场，以及需要付费、要先确认的 scroll-world「哇」首屏。
- 第 2 关可选：用 Claude Design（Claude Pro 及以上）或 Google Stitch（免费）一次多出几版草稿，挑中再做正式样张。
- **设计七步**：说感觉 → 找参照 → 看样张 → 定规范 → 用好零件 → 调手感 → 挑毛病，再加「记口味」。每一步都有专门的 Skill 和上游开源工具，写进 workflow 1.8。
- **134 个真实品牌的设计规范**（awesome-design-md，143k 星）：说不清想要什么感觉时，AI 截几个品牌官网给你挑，选中的直接当参照。
- **建项目时自动装设计工具**（`design-tools.sh`，用上游官方安装器）：impeccable（129k 星，24 个设计指令 + AI 味检测器 + 改完界面自动检查）、Emil Kowalski 的 6 个设计工程 Skill（67k 星）、make-interfaces-feel-better。网页项目再加 shadcn、Magic UI 的官方 Skill。老项目对 AI 说「装设计工具」即可补装。
- 新 Skill `ship-ui`：控件一律用 shadcn/ui，亮点效果从 Magic UI / React Bits 里挑 0–2 个；每个页面的空、加载、出错、成功、极端数据五种状态都要设计；「体验剧本」把第一眼、主任务、成功的那一刻做到位。
- `design-check.sh`：一条命令跑两个检测器（impeccable + hallmark），报告写进 `.ship/design-check/`，清零才进入打分。
- 第 2 关视觉升级：先聊清你的喜好，出 2–3 张接近成品的风格样张让你挑，再写设计规范和可点击原型；`ship-style`（找风格）、`ship-polish`（检测、打分与打磨，80 分及格、核心页面冲 90）、`ship-motion`（交互手感与动效）。
- 内置高星开源设计资料库：ui-ux-pro-max（166k 星）、taste-skill（132k）、hallmark（72k）、Vercel web-design-guidelines（36k）、花叔Design（33k）、unslop（32k），总索引 `.agents/design-kit/README.md`。

### 改进

- 设计规范改用业界通用格式：项目根目录 `DESIGN.md`（开头是颜色、字体、圆角、间距、动效的数值），第 1 关另写一份 `PRODUCT.md` 给设计工具读。impeccable、Google Stitch、品牌规范库都认这个格式。
- 每个模块和上线前的视觉验收改为「检测器清零 → impeccable critique / audit → 100 分制打分 → 前后对比截图」，记录在 `docs/design-review.md`。
- 第 1 关会问清你希望访客第一眼的感觉和喜欢的参考；第 8 关用 learn-taste 把「不好看 / 太 AI」的纠正整理成规则，能机器检查的登记进检测器，下个项目自动避开。
- 设计体检清零后多一句提醒：检测器看不出布局问题（大图撑满首屏盖住下面内容、元素重叠），必须看桌面和手机截图；`ship-polish` 的「先看真实页面」加了这一条。
- DESIGN.md 校验改用本机缓存的 design.md 工具，不再每次联网查最新版，网络慢时不会卡住；下载失败会在报告里写明「没查成」。

### 需要你做

- 已有项目想用新的设计工具：在项目里对 AI 说「装设计工具」。原来的 `docs/design.md` 可以让 AI 按新模板迁移到根目录 `DESIGN.md`。
- 用 Codex 的话，装完设计工具后打开 `/hooks` 批准一次项目钩子。

## v0.10.0 · 2026-12-21

加入版本管理：之后每次更新都有版本号和更新说明。

### 改进

- README 的「确认卡」和「经验循环」两张插画换成信息图，直接写出确认卡长什么样、经验怎么回到下一个项目。
- 全文统一说「开新会话」，不再混用「新窗口」。
- 新增版本管理：更新记录（[CHANGELOG.md](CHANGELOG.md)）、版本号规则、发版流程（[docs/maintaining.md](docs/maintaining.md)）；推送版本标签后自动生成 GitHub Release。
- 「更新 Zero Ship」时先告诉你从哪个版本升到哪个版本、这次变了什么，再动手更新。
- 反馈页的「卡住求助」「改进建议」会自动打上标签，方便维护者分类跟进。

## v0.9.0 · 2026-12-21

首次公开。

### 新增

- 第 0–8 关完整流程（`docs/workflow.md`）和 11 个 Skill：总入口 `zero-ship`、9 个关卡 Skill、素材生成 `ship-media`。
- 新项目骨架（`templates/project/`）、技术规范（`docs/standards/`）、个人经验库 `my/`。
- 首个实战案例：用第一章练手项目把 0–8 关跑完并上线。
- README 面向普通用户：快速开始、常见问题、名词小抄、原理图。
