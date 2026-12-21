---
name: ship-style
description: Zero Ship 设计辅助 Skill：把学员说不清的「想要的感觉」问明白（说不出来就给他看 134 个真实品牌网站里挑出的几个），定 2 到 3 个真正不同的视觉方向，做出可以一眼比较的高完成度风格样张（桌面和手机都能看），用确认卡让学员挑。由 ship-design 第 2 关第一步调用；学员说「挑个风格」「找参考」「出几张样张」「换风格」「我想要高级一点/温暖一点」时也用。
---

# ship-style · 找到学员真正想要的样子

目标：零基础学员说不出「hex 色值」「无衬线体」，但一眼就知道喜不喜欢。这个 Skill 负责把模糊的感觉翻译成具体的视觉方向，并让样张本身足够好看，学员看到的不是草图，而是接近成品的页面。

开工先读 `PRODUCT.md` 和 `docs/prd.md`（用户是谁、页面放什么、「视觉与感受」）、`my/style-library/` 和 `my/rules.md`（学员收藏过的风格、说过不要什么）、`assets/_refs/`（学员给的参考）。

Zero Ship 自带一套高星开源设计资料在 `.agents/design-kit/`（不自动注册成全局 Skill，由这个 Skill 按需读取，总索引见 `design-kit/README.md`）：

- `design-kit/brands`（143k 星，MIT）：**134 个真实品牌网站的设计规范**（Apple、Airbnb、Notion、Linear、Stripe……），格式就是 `DESIGN.md`。`brands/INDEX.md` 里有「按感觉找」对照表：学员说「高级」「温暖」「科技感」时，先从这里找参照。

- `design-kit/ui-ux-pro-max`（166k 星，MIT）：`python3 <路径>/scripts/search.py "<产品类型 行业 关键词>" --design-system -p "<产品名>"` 生成风格/配色/字体/落地页建议；也能 `--domain style|color|typography|landing|ux` 单项查。
- `design-kit/huashu-design/references`（32k 星，MIT）：`design-styles.md`（92 种风格与还原度）、`directions.md`（三方向怎么拉开）、`typography.md`（字号音阶与中西文配对）、`content-guidelines.md`（中文文案）。
- `design-kit/taste-skill/references`（131k 星，MIT）：`writing.md`、`copy-tells.md`、`layouts.md`、`photos.md`、`type-elements.md`、`grounds.md`。
- `design-kit/hallmark/references`（71k 星，MIT）：`gates.md` 的 Floor 硬底线、`craft.md`、`imagery.md`。

先把 `<路径>` 换成 Zero Ship 仓库里 `.agents/design-kit/...` 的真实路径（在学员项目里可以用 `$ZS` 定位）。这些资料是弹药和下限，**不是照抄的配方**：色值要按业务重新推导，命中「已被用烂」的套路就换掉。

## 第一步：看懂学员的品味

不要一上来问「你喜欢什么颜色」。按 `references/taste-interview.md` 做三件事：

1. **要参考**：问有没有喜欢的网站、App、海报或截图，发过来放进 `assets/_refs/`，每张写一行「喜欢它哪里」进 `assets/_refs/README.md`。
   **学员给的是网址**（最省事的一种）：用 [dembrandt](https://github.com/dembrandt/dembrandt)（MIT）把它的颜色、字体、间距、圆角、动效直接量出来：
   `npx -y dembrandt@latest <网址> --design-md --screenshot assets/_refs/<站名>.png --no-headed-fallback`，结果在 `output/<域名>/DESIGN.md`，挪到 `assets/_refs/<站名>/DESIGN.md`（`output/` 不入库）。
   它量的是原始数值，命名可能错位（如把 44px 的标题算成正文），**只当参照素材**：挑出主色关系、字号对比、圆角和留白节奏，不照搬品牌色和专有字体。学员给了 2 个以上网址时，把量出来的数值并排列一张小表，问「你喜欢的是它们的哪一点」。
   学员说不出来时，**给他看图，不让他想词**：按他说的感觉从 `brands/INDEX.md` 挑 4 到 6 个品牌，用 agent-browser 打开官网截首屏（桌面 1440×900），拼成一页 `assets/_refs/brands.html` 给他看，问「哪一两个最接近你想要的？哪个最不想要？」。选中的品牌名记进 `assets/_refs/README.md`。
2. **做选择题**：给 2 到 4 组二选一的画面感描述（不要配色卡），例如「安静的留白」对「热闹有层次」、「暖一点像手工店」对「冷一点像科技产品」。一次只问一组，让学员指一个，或者选「都一般」。
3. **翻译口味**：把「高级、干净、温暖、大气、有质感、别太 AI」这类词翻成具体做法（对照表在 `references/taste-interview.md`）。记下「绝对不想要什么」，它和喜欢什么一样重要。

问完用三四句话说清你理解的品味，请学员点头或纠正，再进第二步。

## 第二步：定 2 到 3 个真正不同的方向

从学员选中的品牌参照（读 `brands/<品牌>.md` 的开头数值和 `Do's and Don'ts`）和 `references/style-seeds.md` 的 10 个风格种子出发，再用上面 `ui-ux-pro-max` 的 `--design-system` 搜索、`huashu-design/references/design-styles.md` 和 `directions.md` 扩展候选池，结合 PRD 的用户、场景、行业和学员的参考，定 **2 到 3 个**（不超过 3 个）方向。方向之间要在气质上有意拉开（大胆 / 中性 / 安静至少占两档），每个方向写清：

- 方向名（好记的中文，如「晨雾留白」「暖纸手作」）和一句话气质；借了哪个品牌的气质（只借配色关系、字号对比、留白节奏，不用它的名字、Logo、专有字体和文案）；
- 适合谁、什么情况下推荐它；
- 色板（4 到 6 个具体色值）、字体与字号、圆角与阴影、版式特征；
- 一个**记忆点**：学员的访客第一眼会记住什么（一张大图、一个醒目的标题排版、一种特别的卡片、一段克制的动效）；
- 动效档位（L1 精致静态 / L2 流畅交互 / L3 沉浸体验，默认 L1 或 L2）。

硬规则：

- 三个方向必须在 **色温、字体气质、版式密度、形状（圆角/直边）、图片风格、动效档位** 这六项里至少四项明显不同。只换主色不算不同方向。
- 先读 `../ship-polish/references/anti-ai-slop.md`，避开里面列的默认套路：奶油底配砖红衬线、黑底配荧光绿、千篇一律的圆角卡片、模板化的渐变。
- 风格要服务于业务：瑜伽工作室、律师咨询、儿童课程、极客工具的气质完全不同，不要给所有项目套同一个「高级感」。
- 不凭手头只有文字就拍板，先查 1 个真正做得好的同类网站作参照（能联网就查，把链接写进方向说明）。

## 第三步：做高完成度样张

每个方向做一个单文件 HTML 样张，放在 `prototype/_styles/<方向英文名>.html`，不依赖构建工具，双击能打开。

- **同一个页面**：通常取首页第一屏，再加一个这个产品最关键的界面（如报名表单卡片、留言列表），方便横向比较。内容用 PRD 里的**真实文字和真实业务信息**，不用 Lorem ipsum 或「这里是标题」。
- **做到接近成品**，不是线框图：真实的色彩层次、字体大小对比、留白、图片、图标、按钮和输入框的样子，至少把核心按钮和表单的悬停、聚焦、出错状态做出来。
- **图片**：用真实、契合气质的照片或插画。需要生成按 `ship-media` 先样后批；暂时没有就用有明确来源、大小合适的真实占位图，并在样张页脚注明「样张占位图」。**不允许**用纯色块、渐变块或灰色方框冒充图片。
- **图标**：统一用线性或面性 SVG 图标（如 Lucide，可内联或走 CDN），**不用 emoji 当功能图标**。
- **手机和电脑都要好看**：按手机 390px 宽先排，再看桌面 1440px；不要出现横向滚动、文字溢出、按钮被遮挡。
- **克制**：一个页面只放一个记忆点；动效只做一处到位的入场或按压反馈，不要每个卡片都 fade-up（细则见 `../ship-motion/SKILL.md`）。
- 写完先跑 `bash $ZS/.agents/skills/ship-polish/scripts/design-check.sh prototype/_styles/`，检测器报的问题修完；再用 agent-browser 按桌面 1440×900 和手机 390×844 各截图，存到 `prototype/_shots/styles/`，控制台无报错。至少过一遍 `../ship-polish/SKILL.md` 的快速自检：平均分低于 80 分先修，再拿给学员看。
- 想让某张样张更有冲击力，可以对它用一次 `impeccable bolder`；太吵就 `impeccable quieter`。
- **方向还定不下来、想一次多看几版**：可以借生成式设计工具快速出 5–10 版草稿，学员挑中一两版后再由你按上面的要求做成正式样张（草稿只当参照，不直接交付）：
  - 学员有 Claude Pro 及以上订阅：[Claude Design](https://claude.ai/design)（Anthropic，2026-04 推出）。用学员的 `PRODUCT.md` 和参照截图出稿，满意的那版导出「交接包」给 Claude Code 继续做。
  - 用 Codex / Gemini 或没有 Claude 订阅：[Google Stitch](https://stitch.withgoogle.com)（Google Labs，免费，按月限量；需要 Google 账号，在国内要能访问 Google）。有官方 MCP 和 Skill（[stitch-skills](https://github.com/google-labs-code/stitch-skills)，Apache-2.0）。
  - 这两个都要学员自己登录账号，先说明会把 `PRODUCT.md` 的内容发给对方服务；里面有手机号、真实姓名等隐私的先删掉。学员装了 gstack 设计包（`design-shotgun` 会调用付费的出图接口）时，可以多出几版设计图让学员挑，**花钱前先发确认卡**。

## 第四步：做一张对比页（推荐）

在 `prototype/_styles/index.html` 做一个本地对比页：三张样张的桌面和手机缩略图、方向名、一句话气质、推荐场景并排显示。学员打开一个文件就能翻着看，不用来回切文件夹。

## 第五步：发确认卡，让学员挑

按 `docs/standards/confirm-card.md` 的格式发卡：

```
✋ 确认卡 · 第 2 关 · 选风格
做了什么：按你的喜好做了 3 个方向的样张，每个都有电脑和手机预览
请你看：prototype/_styles/index.html（单张：<文件名>）
  A. <方向名>：<一句话气质>（推荐，理由：<和业务/用户的匹配点>）
  B. <方向名>：<一句话气质>
  C. <方向名>：<一句话气质>
也可以说「A 的颜色配 B 的排版」「都不对，我想要……」，我会改完重出
不决定的后果：没有定下方向，第 2 关没法写设计规范
```

- 学员说「都不对 / 还是太丑 / 说不清」，不要争辩：请他标出最顺眼的一张，再问「是哪里别扭——颜色、字体、太挤/太空、图片，还是感觉不像我的店？」然后只改最关键的 2 到 3 处，重出该方向样张（不必三张都重做）。
- **学员想自己动手调**（「颜色再暖一点」「圆角再大点」说了三轮还不对）：打开 [tweakcn](https://tweakcn.com)（10k 星，Apache-2.0，网页工具，不用装），让学员拖滑块调颜色、圆角、阴影、字体，实时看按钮、表单、卡片的效果，调好点「导出」把那段 CSS 发给你，你据此更新色板并重截样张。这一步把审美的方向盘交给学员，常常比来回描述快得多。
- 学员选好后，把方向名、色板、字体、记忆点和学员原话（如「不要紫色」「字再大点」）记进 `DESIGN.md` 尾部或交给 `ship-design`；选择写进 `.ship/progress.md` 的决策记录。

## 交接

方向定下来后，由 `ship-design` 继续写完整 `DESIGN.md` 并做可点击原型。这个 Skill 不负责把样张变成整套页面，也不写第 4 关的正式代码。

参考文档：
- `references/taste-interview.md`：品味访谈问题、模糊词翻译表、参考图拆解方法
- `references/style-seeds.md`：10 个可直接改用的视觉方向种子
- `../ship-design/references/cn-fonts.md`：中文字体怎么选、怎么加载不拖慢页面（样张的字体也按它来）
- `.agents/design-kit/`：七个高星开源设计资料库（总索引 `README.md`，各目录 `SOURCE.md` 写明来源、星标、许可与用法）
