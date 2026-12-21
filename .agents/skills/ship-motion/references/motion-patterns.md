# 动效与手感代码片段

按需取用，保持项目里只有少量、一致的动效。所有片段都默认兼容 `prefers-reduced-motion`（在全局样式里加一次降级规则即可）。

## 1. 全局变量与减少动态

```css
:root {
  --dur-fast: 140ms;
  --dur-ui: 220ms;
  --dur-enter: 420ms;
  --ease-out: cubic-bezier(.16, 1, .3, 1);
  --ease-in: cubic-bezier(.4, 0, 1, 1);
}

@media (prefers-reduced-motion: reduce) {
  *, *::before, *::after {
    animation-duration: .01ms !important;
    animation-iteration-count: 1 !important;
    transition-duration: .01ms !important;
    scroll-behavior: auto !important;
  }
}
```

## 2. 按钮：按下即反馈

```css
.btn {
  transition: background-color var(--dur-fast) ease-out,
              transform var(--dur-fast) ease-out,
              box-shadow var(--dur-fast) ease-out;
}
.btn:hover { background-color: var(--btn-hover); }
.btn:active { transform: scale(.97); }
.btn:focus-visible { outline: 2px solid var(--accent); outline-offset: 2px; }
.btn[disabled], .btn[aria-busy="true"] { opacity: .6; pointer-events: none; }
```

```html
<button class="btn" aria-busy="true" disabled>
  <span class="spinner" aria-hidden="true"></span> 提交中…
</button>
```

## 3. 页面/首屏分层入场（只做一次）

```css
.hero-title, .hero-sub, .hero-cta {
  opacity: 0;
  transform: translateY(14px);
  animation: rise var(--dur-enter) var(--ease-out) forwards;
}
.hero-title { animation-delay: 40ms; }
.hero-sub { animation-delay: 120ms; }
.hero-cta { animation-delay: 200ms; }
@keyframes rise {
  to { opacity: 1; transform: translateY(0); }
}
```

不要把所有 section 都套上 `.reveal`；视口外最多让主要图片或标题温和出现一次。

## 4. 弹窗 / 抽屉：从触发处展开

```css
.dialog {
  transform-origin: var(--origin, center);
  transition: opacity 200ms var(--ease-out), transform 200ms var(--ease-out);
  opacity: 0;
  transform: translateY(8px) scale(.98);
}
.dialog[open], .dialog[data-open="true"] { opacity: 1; transform: none; }
```

- `transform-origin` 指向触发按钮（可在点击时用按钮坐标设置 `--origin`）。
- 抽屉从侧边滑入，用 `transform: translateX()`，不要动 `left`。
- 退出用 150–200ms `ease-in`；关闭后立刻让焦点回到触发按钮。

## 5. 表单状态

```css
.field { transition: border-color var(--dur-fast), box-shadow var(--dur-fast); }
.field:focus { border-color: var(--accent); box-shadow: 0 0 0 3px var(--accent-ring); outline: none; }
.field[aria-invalid="true"] { border-color: var(--danger); }
.field-error { color: var(--danger); font-size: 14px; margin-top: 6px; }
```

错误提示直接出现在字段下方，不要只在顶部弹一句；提交失败保留输入。

## 6. 骨架屏

```css
.skeleton {
  background: linear-gradient(90deg, #ECEFF3 25%, #F5F7FA 37%, #ECEFF3 63%);
  background-size: 400% 100%;
  animation: shimmer 1.4s ease-in-out infinite;
  border-radius: 8px;
}
@keyframes shimmer { from { background-position: 100% 0; } to { background-position: 0 0; } }
```

骨架和真实内容同尺寸，避免加载完页面跳动。操作 ≤ 300ms 完成的不显示加载态。

## 7. 列表错落入场（克制使用）

```css
.list > * {
  opacity: 0;
  transform: translateY(8px);
  animation: rise 380ms var(--ease-out) forwards;
}
.list > *:nth-child(2) { animation-delay: 50ms; }
.list > *:nth-child(3) { animation-delay: 100ms; }
.list > *:nth-child(4) { animation-delay: 150ms; }
```

每项间隔 40–70ms，总数超过 8 项就不要再错落，直接一起出现。

## 8. 成功提示的小动作（可选）

```css
.toast {
  animation: toast-in 220ms var(--ease-out);
}
@keyframes toast-in {
  from { opacity: 0; transform: translateY(10px) scale(.98); }
  to { opacity: 1; transform: none; }
}
```

## 9. 数字滚动（可选，看板/统计）

只在数据刷新时做，150–250ms 从旧值过渡到新值；首次加载可不动。用 `requestAnimationFrame` 或 CSS `@property`，不要引入大库。

## 10. 可中断的拖拽 / 滑动（需要时）

- 用 Pointer Events，按下即记录起始值，移动时直接更新 `transform`，与指针 1:1。
- 松手时按速度决定吸附或回弹；动画期间再按下要能接管当前位置，不从头开始。
- 没有拖拽/滑动需求就别做。

## 依赖选择

| 需求 | 做法 |
|---|---|
| 最常见交互反馈、入场 | 纯 CSS 或 Tailwind 类 |
| 需要 JS 控制播放/暂停/错落 | Web Animations API |
| React 中需要布局动画、退场、手势 | `motion`（按 tech-stack.md 第五节先确认） |
| 复杂滚动叙事 / 3D | 仅 L3 且确认后引入 GSAP/Three.js 等 |
