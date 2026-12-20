---
name: ship-build
description: Zero Ship 第 4 关「造出来」：按 docs/plan.md 一个模块一个窗口地开发——写模块规格、开 feat 分支、先写测试、实现、浏览器自测、第二个 AI 审查、推送拿预览链接，✋④ 学员验收后 squash 合并。第 3 关确认后说「继续」进入，修 bug、改功能也走这里。
---

# ship-build · 第 4 关 造出来

细则见 workflow 第三节「第 4 关」，Git 流程见 `docs/standards/git.md`，安全要求见 `docs/standards/security.md`。**一个模块一个窗口**：本窗口只做 `.ship/progress.md`「当前：」里那一个模块。

开工：读 `.ship/progress.md`、`docs/plan.md`（本模块的条目和验收标准）、`docs/design.md`、`AGENTS.md`「本项目约定」；`git status` 确认在 `main` 上、没有未提交的改动、已经 `git pull`。

## 第一步：写模块规格

按 `spec-template.md`（本 Skill 目录下）写 `docs/specs/<模块英文名>.md`：做什么、不做什么、改哪些页面和文件、数据怎么变、验收步骤（从 plan.md 抄过来，补全细节）。写完不用学员确认，验收标准已经在 ✋③ 确认过了；**规格和 plan.md 对不上、或者发现要多做 plan 里没有的东西时，停下来发确认卡**。

## 第二步：开分支，先写测试

```bash
git switch -c feat/<模块英文名>
```

- 按验收标准写端到端测试：`app/tests/e2e/<模块>.spec.ts`（Playwright，用 Chromium 无头模式），正常流程和 plan 里列的异常情况各一条以上。
- 有独立的计算或处理逻辑（价格计算、日期处理、数据校验）时，再写单元测试。
- 先跑一遍，确认测试是「失败」的（功能还没做），证明测试真的在检查东西。

## 第三步：实现

- 颜色、字号、圆角、间距只用 `docs/design.md` 里的值（已经写进全局样式），不临时编新颜色。
- 组件优先用 shadcn/ui，再按 design.md 调样式。
- 数据相关：新表用迁移文件（`supabase/migrations/`），同一个文件里开 RLS、写权限规则；接口开头检查登录和权限（security.md 第二、三节）。
- 密钥放 `app/.env.local`，新增的密钥名同步写进根目录 `.env.example`，并提醒学员（或用 `npx vercel@latest env add`）在 Vercel 里配好。
- 小步提交：每做完一个能跑的小段就提交一次。

## 第四步：自测（拿证据）

```bash
cd app && npm run lint && npm run build && npx playwright test
```

三项全过之后，用 agent-browser 按验收步骤在本地（`npm run dev`）真正走一遍，桌面 1440×900 和手机 390×844 各截图，存到 `.ship/shots/<模块>/`（不入库）。检查：控制台没有报错、没有横向滚动、文字没有溢出或被遮挡、加载中 / 空数据 / 出错这几种状态都正常显示。

## 第五步：第二意见

用干净的上下文审代码，按能用的顺序选一个：

1. 装了 Codex CLI：`codex exec -s read-only "<审查指令>"`
2. 否则开一个只读子 agent，只给它审查指令，不给你的结论。

```
审查当前分支相对 main 的改动（git diff main...HEAD），对照 docs/specs/<模块>.md 和 docs/standards/security.md。
只挑问题，不改文件。重点：功能是否符合规格、有没有越权或密钥泄露风险、出错和空数据有没有处理、
有没有明显的性能问题或多余的复杂度。每条写：文件和位置、问题、建议、严重程度（高/中/低）。
```

自己再按这份清单过一遍（借鉴 gstack review 的思路）：浏览器代码里没有服务端密钥；新表开了 RLS；接口检查了登录和权限；用户输入有校验；没有留下调试输出和注释掉的大段代码；没有用不到的新依赖。高、中问题修完再往下走，修完重跑第四步的三项检查。

## 第六步：推送，拿预览链接

```bash
git push -u origin feat/<模块英文名>
gh pr create --base main --title "<模块中文名>" --body "规格：docs/specs/<模块>.md"
gh pr checks --watch          # 等 Vercel 部署完成
gh pr view --comments         # Vercel 机器人的评论里有预览链接
```

用 agent-browser 打开预览链接把主流程再走一遍（线上环境变量、数据库连接只有在这里才测得到），截图。

**模块 1「骨架与部署」的特殊步骤**（只做一次）：

- 建项目：`npx create-next-app@latest app --yes`，确认 TypeScript、Tailwind CSS、ESLint、App Router 都在；`cd app && npx shadcn@latest init`；把 design.md 的颜色字体写进全局样式。
- 装测试工具：`npm i -D @playwright/test && npx playwright install chromium`，写 `playwright.config.ts`：只用 chromium，桌面和手机（390×844）各一个项目；`baseURL` 读环境变量 `PLAYWRIGHT_BASE_URL`，没设置时用本地地址并由 `webServer` 启动 `npm run dev`，设置了就不启动本地服务（第 5 关用它直接测线上）。
- 连 Vercel：请学员在 Vercel 网页上点 Add New → Project → 选这个 GitHub 仓库 → **Root Directory 选 `app`** → Deploy。把每一步要点哪里写清楚发给学员，学员做完后 AI 用 `gh pr checks` 确认 PR 上出现了 Vercel 部署。
- 更新 `README.md`「在自己电脑上运行」一节。

## 第七步：✋④ 模块验收

发 `docs/standards/confirm-card.md` 里的 ✋④ 卡片：预览链接、按验收标准写的点击步骤、自测截图。

- **要改**：在同一个分支上改，重跑第四步，推送后预览链接会自动更新，再发卡片。
- **通过**：
  ```bash
  gh pr merge --squash --delete-branch --subject "<一句话说清这个功能>"
  git switch main && git pull
  ```
  等 `main` 自动部署完，打开正式网址（`*.vercel.app` 或已绑定的域名）确认返回 200、首页正常。然后更新 `.ship/progress.md`：「已完成」加 `模块 x/y「<名>」✋④ <日期> 通过（<合并后的提交编号>）`，「当前：」改为下一个模块（全部做完改为 `第 5 关 · 验得住`），提交 `更新进度：模块 x/y 完成` 并推送。
- 对学员说：「模块 x 已经合进正式版本。请开一个新窗口，说『继续』，做下一个模块。」

## 出错时

1. **先复现**：用测试或 agent-browser 把问题稳定地重现出来，截图。
2. **找根因**：看报错原文、日志（本地终端、Vercel 的 Logs 页、浏览器控制台），说清「为什么会这样」再改，不靠猜着试。
3. **修复并补测试**：先补一条能重现这个问题的测试，再修，修完它要通过。
4. **同一个问题修了 2 次还没好**：停下来，把现象、试过的办法、怀疑的方向写进 `.ship/progress.md`「当前进行中」，提交，请学员开新窗口换个思路。

线上出的 bug 也按这个流程：从 `main` 开 `feat/fix-<问题>` 分支，修完照样走 ✋④。
