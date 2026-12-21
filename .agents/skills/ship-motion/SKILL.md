---
name: ship-motion
description: Zero Ship 设计辅助 Skill：定动效档位和规矩，调用 Emil Kowalski 的 animate / review-animations / find-animation-opportunities 落地，给按钮、菜单、弹窗、表单反馈、列表、页面入场和成功时刻设计恰当的动效与交互手感——按下即反馈、过渡利落、只动该动的地方、尊重减少动态。由 ship-design 做原型、ship-build 做模块时调用；学员说「太生硬」「点了没反应」「动画太乱/太慢」「想加点动效」时也用。
---

# ship-motion · 交互手感与动效

目标：让页面**用起来顺手、有反应、不廉价**，同时不喧宾夺主。零基础用户对「靠谱」的第一感受，很大程度来自点下去有没有恰到好处的回应。

动效的职责只有三个：**确认操作**、**说明变化**、**引导注意力**。不服务这三件事的动画，删掉。

开工先读 `DESIGN.md` 的 `Motion` 和 `Experience Script` 两节；原型在 `prototype/`，正式页面在 `app/`。

## 零、先用装好的专业 Skill

项目建好时 `design-tools.sh` 已经装了 Emil Kowalski（Vercel、Linear 的设计工程师）的动效 Skill（emilkowalski/skills，67k 星，MIT）。本 Skill 定规矩和档位，具体动手交给它们：

| 场景 | 用哪个 |
|---|---|
| 先看哪里值得动、哪里不该动 | `find-animation-opportunities`（只出方案和精确数值，不改代码） |
| 从零做一个动效 | `animate`（按「该不该动 → 为什么动 → 用什么 → 动哪些属性 → 曲线时长 → 能不能打断 → 怎么退出」的顺序做决定） |
| 审查已有动效 | `review-animations`（默认挑毛病，过关要靠证据） |
| 组件手感、细节 | `emil-design-eng`、`make-interfaces-feel-better` |
| 想要更大胆的效果（L3） | `impeccable overdrive`，先在 ✋③ 说明性能和依赖影响 |

它们和本 Skill 的档位冲突时，以 `DESIGN.md` 定的档位为准。

## 一、三条硬原则

1. **按下就有反馈**：按钮、卡片、链接在按下的瞬间（pointer-down）给响应，不等松手。最常见的做法是 `active` 时缩小到 0.97–0.98 或下沉 1px，时长 100–150ms。悬停只是增强，触屏没有悬停。
2. **只动 `transform` 和 `opacity`**（以及颜色类可平滑的属性）：不要动画 `width`、`height`、`top`、`left`，会卡。需要展开高度时用 grid rows 或测量后设置，并给 `transform-origin` 对齐触发元素。
3. **一处记忆点，其余克制**：一个页面只安排一个让人「哇一下」的动效（如首屏标题/主图的一次入场，或提交成功的一个确认动作）。每个卡片都 fade-up、每个按钮都弹跳，是典型的 AI 味。

## 二、时长与缓动（默认值，直接引用）

| 场景 | 时长 | 缓动 |
|---|---|---|
| 按压 / 悬停 / 颜色变化 | 100–180ms | `ease-out` |
| 弹窗、抽屉、下拉展开 | 180–260ms | 进入 `cubic-bezier(.16,1,.3,1)`，退出 150–200ms `ease-in` |
| 页面/区块入场 | 300–500ms | `cubic-bezier(.16,1,.3,1)` |
| 列表错落入场 | 每项间隔 40–70ms，总时长 ≤ 600ms | 同上 |
| Toast / 提示出现 | 180–240ms | `ease-out`，停留 3–5 秒 |
| 加载骨架脉冲 | 1.2–1.6s 循环 | `ease-in-out` |

超过 600ms 的界面动画通常太慢；拖拽、滑动、抽屉跟手可以用弹簧或直接 1:1 跟随指针（参考 `references/motion-patterns.md`）。

## 三、每个控件该有的手感

- **按钮**：悬停颜色加深、按下轻缩、加载时禁用并换文案（「提交中…」），成功后明确告知。
- **输入框**：聚焦时主题色描边（不用系统蓝），错误时红框 + 说明；不要抖动整页。
- **下拉 / 菜单 / 弹窗**：从触发它的元素位置展开（`transform-origin` 指向触发元素）；Esc / 点遮罩可关；关闭动画不能阻塞下一次点击。
- **表单提交**：提交中按钮显示进度；成功给清楚的确认（对勾或提示条，可选一个轻微的确认动效）；失败保留已填内容并给重试。
- **列表 / 卡片**：可点击卡片悬停轻浮起或边框加深，不要位移太大；不可点击的不要动。
- **页面入场**：最多让首屏标题 + 主图分 2–3 层错落进入；视口外的区块可以温和出现一次，但不要滚动到哪都放大招。
- **数字**：数据变化时可以数字滚动，但别做太慢；静态展示不闪。
- **加载**：≤ 300ms 的操作不显示加载态（避免闪烁）；超过则显示骨架或进度；骨架尺寸接近真实内容防跳动。

## 四、实现顺序（少依赖）

1. 优先纯 CSS `transition` / `@keyframes`，配合 `:active`、`:hover`、`:focus-visible`、`[data-state]`。
2. Tailwind 项目用 `transition-*`、`active:`、`data-[state=open]:` 等内置类，不额外装库。
3. 需要命令式播放、打断、错落时用 Web Animations API。
4. React 项目需要复杂布局动画、退场、手势时才考虑 `motion`（Framer Motion）：先说明多装一个依赖的必要性（见 `docs/standards/tech-stack.md` 第五节），装前确认维护活跃、许可允许、体积可接受。
5. `gsap`、3D/WebGL 库只在明确选了 L3 沉浸体验、业务特别需要且学员在 ✋③ 确认过费用和性能影响时才用。
6. 不要引入自动播放的音效；产品有需要时再单独立项。

## 五、无障碍与降级

- 必须处理系统「减少动态」：

  ```css
  @media (prefers-reduced-motion: reduce) {
    *, *::before, *::after {
      animation-duration: 0.01ms !important;
      animation-iteration-count: 1 !important;
      transition-duration: 0.01ms !important;
      scroll-behavior: auto !important;
    }
  }
  ```

- 焦点可见（`:focus-visible`），动画不能抢走焦点或阻止键盘操作。
- 动画过程中用户可以继续操作；不要用「等动画结束才可点」。
- 自动播放/循环的装饰动画要非常小心，避免干扰阅读或引起不适。

## 六、动效档位

在 `DESIGN.md` 里定一个档位，全站保持一致：

| 档位 | 适合 | 内容 |
|---|---|---|
| L1 精致静态 | 大多数零基础项目、服务型网站 | 按压/悬停/聚焦反馈，表单状态过渡，最多一处首屏入场 |
| L2 流畅交互 | 活动页、作品集、个人主页 | L1 + 首屏分层入场、列表错落、图片轻微缩放、导航变化 |
| L3 沉浸体验 | 品牌专题、作品展示，且明确需要 | L2 + 滚动驱动叙事、转场或轻 3D；需确认性能与依赖 |

**默认选 L1 或 L2。** 不要为了炫技选 L3。

## 七、怎么验收

用 agent-browser 实际点一遍，录屏或逐步截图（按下、悬停、聚焦、加载、成功、出错），检查：

- [ ] 按下有即时反馈，悬停和聚焦样式可见
- [ ] 弹窗/菜单从触发处展开，能正常关闭，不卡住后续点击
- [ ] 没有动画卡顿、页面跳动或长时间等待
- [ ] 在系统「减少动态」下页面仍然完整可用
- [ ] 没有每个区块都在动的喧闹感

代码片段和可直接复用的例子见 `references/motion-patterns.md`。

动效原理（时长、缓动、编排、迪士尼 12 条在界面里的用法）还可以看 LottieFiles 的 [motion-design-skill](https://github.com/LottieFiles/motion-design-skill)（4.9k 星，MIT）。需要更多做法时翻 `.agents/design-kit/taste-skill/references/motion.md`、`interactions.md`，`.agents/design-kit/hallmark/references/microinteractions.md`，以及 `.agents/design-kit/unslop/references/tokens.md` 里的动效数值；`.agents/design-kit/huashu-design/references/animation-best-practices.md`、`animation-pitfalls.md` 有动画常见坑。别整包照抄重特效，先满足默认 L1/L2。
