# 中文字体：页面「质感」最大的一块

中文网页看着廉价，最常见的原因不是配色，而是字：全站系统默认字体一种粗细、标题和正文差不多大、行距太挤。英文字体一个文件几十 KB，中文字体一套动辄几 MB，所以 AI 默认不碰它。这份清单让第 2 关样张和第 4 关正式页面都能用上好字体，又不拖慢打开速度。

## 一、先选「几种字」

一个产品最多两种中文字体：**一种标题字 + 一种正文字**，或者全站一种字靠字重和字号拉开层次。

| 想要的感觉 | 标题 | 正文 | 许可 |
|---|---|---|---|
| 干净、专业、科技（默认） | 思源黑体 / Noto Sans SC，600–700 | 同一套，400 | OFL-1.1，可商用、可嵌入网页 |
| 文艺、杂志、高级感 | 思源宋体 / Noto Serif SC，600–900 | Noto Sans SC 400（宋体做正文在手机上偏细） | OFL-1.1 |
| 温暖、手写、亲切 | [霞鹜文楷](https://github.com/lxgw/LxgwWenKai)（27k 星） | Noto Sans SC 400，或屏幕阅读版 [霞鹜文楷 Screen](https://github.com/lxgw/LxgwWenKai-Screen) | OFL-1.1 |
| 只要稳、不想加载字体 | 系统字体栈（见第三节），靠字重和字号做层次 | 同左 | 系统自带 |

**不要用**：方正、汉仪、造字工房等商用字体（没买授权就放到网上是侵权）；从别的网站扒下来的字体文件；把 Windows / macOS 自带字体的文件拷进项目（系统字体只能在 `font-family` 里「点名」，不能拿文件去分发）。

## 二、怎么加载才不慢

### Next.js 项目（第 4 关默认）

用 `next/font/google`：构建时就把字体下载下来、跟网站放在一起，访客的浏览器**不会去连 Google**（国内也能正常显示），Google 已经把中文字体切成按字符范围的小块，页面用到哪些字才下哪些块。

```tsx
// app/layout.tsx
import { Noto_Sans_SC, Noto_Serif_SC } from "next/font/google";
const sans = Noto_Sans_SC({ weight: ["400", "700"], subsets: ["latin"], preload: false, display: "swap", variable: "--font-sans" });
const serif = Noto_Serif_SC({ weight: ["700"], subsets: ["latin"], preload: false, display: "swap", variable: "--font-serif" });
// <html lang="zh-CN" className={`${sans.variable} ${serif.variable}`}>
```

- 只要真正用到的字重（一般 2 个），每多一个字重就多一整套文件。
- 中文字体 `preload: false`，不然首屏会预下载一堆用不到的块。
- 霞鹜文楷不在 Google Fonts：用 npm 包 `lxgw-wenkai-webfont`（已切好块的网页字体），或者按下一节自己切。

### 单文件 HTML 原型（第 2 关）

原型双击就要能看，直接写系统字体栈（第三节）；样张要展示某种字体时，可以临时引用 Google Fonts 的样式表看效果，并在页脚注明「正式版改为自托管」。

### 自己的字体文件（品牌字、霞鹜文楷完整版）

用 [cn-font-split](https://github.com/KonghaYao/cn-font-split)（Apache-2.0）把 `.ttf` 切成几百个小 woff2 和一份 CSS，放进 `public/fonts/`，浏览器按页面上实际出现的字下载。切之前确认字体许可允许网页嵌入。

## 三、系统字体栈（不加载任何字体时）

```css
font-family: -apple-system, BlinkMacSystemFont, "PingFang SC", "Hiragino Sans GB",
  "Microsoft YaHei", "Noto Sans CJK SC", "Source Han Sans SC", sans-serif;
```

苹果设备用苹方、Windows 用微软雅黑、安卓多为思源黑体同款。系统字体粗细档位少，标题至少用 600，和正文拉开字号（正文 16–17px，标题 ≥ 28px）。

## 四、排版数值（和 `design-kit/unslop/references/cjk.md` 一致）

- `<html lang="zh-CN">`：不写的话浏览器可能用日文字形显示部分汉字。
- 正文 16–18px，行高 1.6–1.8；标题行高 1.2–1.35。中文不要用负字距（英文标题常用的 `letter-spacing: -0.02em` 会让汉字挤在一起）。
- 每行 20–40 个汉字最好读；桌面正文区域不要铺满整屏。
- 标题 `text-wrap: balance`，正文 `text-wrap: pretty`，避免最后一行只剩一个字。
- 中英文混排：数字、英文和汉字之间要不要空格全站统一；标点全用全角。
- 粗体只用真实存在的字重（加载了 700 才写 700），否则浏览器会「假加粗」，看着发虚。

## 五、写进 DESIGN.md

在 `typography` 令牌里写清中文字体名、字重和回退栈，例如 `fontFamily: "Noto Sans SC, PingFang SC, Microsoft YaHei, sans-serif"`；在「字体与排版」一节写一句为什么选它（「温暖手作感，用霞鹜文楷做标题」）。`design-check.sh` 会查规范格式，impeccable 会提示「字体用烂了」，确有理由保留的按 `ship-polish` 的方式登记。
