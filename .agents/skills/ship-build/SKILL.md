---
name: ship-build
description: Zero Ship 第 4 关「造出来」：按 docs/plan.md 一个模块一个会话地开发——写模块规格、开 feat 分支、先写测试、实现、浏览器自测、第二个 AI 审查、推送拿预览链接，✋④ 学员验收后 squash 合并。第 3 关确认后说「继续」进入，修 bug、改功能也走这里。
---

# ship-build · 第 4 关 造出来

> 下文的 `$ZS` 是 Zero Ship 仓库的位置，规范、设计资料和学员的经验库都在那里，不在当前项目里。用之前先取：`ZS=$(bash <zero-ship Skill 目录>/scripts/zs-home.sh)`；变量不会带到下一次命令，新开一条命令要重新取。

细则见 workflow 第三节「第 4 关」，Git 流程见 `$ZS/docs/standards/git.md`，安全要求见 `$ZS/docs/standards/security.md`。**一个模块一个会话**：本次会话只做 `.ship/progress.md`「当前：」里那一个模块。

开工：读 `.ship/progress.md`、`docs/plan.md`（本模块的条目和验收标准）、`docs/design.md`、`docs/design-review.md`、`prototype/` 里对应页面、`AGENTS.md`「本项目约定」；`git status` 确认在 `main` 上、没有未提交的改动、已经 `git pull`。

## 小改动走简化流程

只改文字、图片、颜色、间距，不动数据、权限、接口、费用，也不加新页面或新功能，就算小改动。几处小改可以一起做：

1. 不写模块规格，不补 PRD 和 plan；改动和 `docs/design.md` 冲突时，先同步改它。
2. 开 `feat/<改了什么>` 分支 → 改 → 跑第四步的三项命令 → 只截改动页面的桌面和手机图。原有测试因为文字变了而失败，就更新测试里的预期文字，不删测试。
3. 省掉第五步的第二个 AI 审查；第六步推送拿预览、第七步 ✋④ 照常。

做着做着发现不止这些，停下来告诉学员，改走完整流程。

## 第一步：写模块规格

按 `spec-template.md`（本 Skill 目录下）写 `docs/specs/<模块英文名>.md`：做什么、不做什么、改哪些页面和文件、数据怎么变、验收步骤（从 plan.md 抄过来，补全细节）。写完不用学员确认，验收标准已经在 ✋③ 确认过了；**规格和 plan.md 对不上、或者发现要多做 plan 里没有的东西时，停下来发确认卡**。

## 第二步：开分支，先写测试

```bash
git switch -c feat/<模块英文名>
```

- 按验收标准写端到端测试：`app/tests/e2e/<模块>.spec.ts`（Playwright，用 Chromium 无头模式），正常流程和 plan 里列的异常情况各一条以上。会往数据库写东西的测试加上标签：`test("提交报名", { tag: "@write" }, …)`，上线后对着正式域名跑时要靠它跳过。
- 有独立的计算或处理逻辑（价格计算、日期处理、数据校验）时，再写单元测试。
- 先跑一遍，确认测试是「失败」的（功能还没做），证明测试真的在检查东西。

## 第三步：实现

- 颜色、字号、圆角、间距只用 `docs/design.md` 里的值（已经写进全局样式），不临时编新颜色。
- 从 HTML 原型搬样式时注意：Tailwind 的基础重置会去掉标题加粗、列表圆点和段落间距，要在全局样式里按原型补回，并截图和原型对比。
- 组件优先用 shadcn/ui，再按 design.md 调样式；不要停在「能跑的默认样式」——输入框、下拉框（箭头自绘并留约 28px 边距）、按钮、卡片、提示都要按 design.md 做成定稿的样子，并把悬停/聚焦/按下/禁用/加载/空/出错/成功状态做全（见 `../ship-polish/references/interaction-states.md`）。
- 交互手感按 `../ship-motion/SKILL.md`：按下即反馈、只动 `transform`/`opacity`、时长 150–300ms、尊重 `prefers-reduced-motion`；默认 L1 或 L2，不随手加动画库。
- 文案用 PRD 和原型里的真实内容，不写「示例文本 / Lorem ipsum」；图片用真实素材，图标统一用 SVG 图标库，不用 emoji 当图标。
- 数据相关：新表用迁移文件（`supabase/migrations/`），同一个文件里开 RLS；第二章默认不给公开角色加任何允许规则，提交走 Next.js 服务端（Route Handler 或 Server Action），先校验必填、长度、格式，再做频率限制和蜜罐字段防刷，通过后用 secret key 写入。有登录的接口开头检查身份和权限（security.md 第二、三节）。
- 密钥放 `app/.env.local`，新增的密钥名同步写进根目录 `.env.example`，并提醒学员（或用 `npx vercel@latest env add`）在 Vercel 里配好。
- 小步提交：每做完一个能跑的小段就提交一次。

## 第四步：自测（拿证据）

```bash
cd app && npm run lint && npm run build && npx playwright test
```

三项全过之后，用 agent-browser 按验收步骤在本地（`npm run dev`）真正走一遍，桌面 1440×900 和手机 390×844 各截图，存到 `.ship/shots/<模块>/`（不入库）。检查：控制台没有报错、没有横向滚动、文字没有溢出或被遮挡、加载中 / 空数据 / 出错这几种状态都正常显示。

**视觉自检（发预览前必做）**：调用 `ship-polish` Skill，对模块涉及的页面在桌面和手机各截图，对照 `docs/design.md` 和原型检查还原度，按 100 分制打分并追加到 `docs/design-review.md`。平均 **≥ 80** 且没有单项 ≤ 6 才能推送；核心页面目标 **≥ 90**。按 `ship-polish/references/anti-ai-slop.md` 排雷，改完重新截图复核；配色对比度用 `ship-polish/scripts/check-contrast.mjs` 验证。自检截图和分数在 ✋④ 卡片里附一句话说明。

## 第五步：第二意见

用干净的上下文审代码，按能用的顺序选一个（发出去之前把审查指令里的 `$ZS` 换成真实路径，对方不认识这个变量）：

1. 装了 Codex CLI：`codex exec -s read-only "<审查指令>"`
2. 否则开一个只读子 agent，只给它审查指令，不给你的结论。

```
审查当前分支相对 main 的改动（git diff main...HEAD），对照 docs/specs/<模块>.md 和 $ZS/docs/standards/security.md。
只挑问题，不改文件。重点：功能是否符合规格、有没有越权或密钥泄露风险、出错和空数据有没有处理、
与 docs/design.md 的还原度和交互状态是否完整、有没有明显的性能问题或多余的复杂度。每条写：文件和位置、问题、建议、严重程度（高/中/低）。
```

自己再按这份清单过一遍（借鉴 gstack review 的思路）：浏览器代码里没有服务端密钥；新表开了 RLS 且没有多余的公开规则；提交接口有校验和防刷；有登录的接口检查了身份和权限；用户输入有校验；没有留下调试输出和注释掉的大段代码；没有用不到的新依赖。高、中问题修完再往下走，修完重跑第四步的三项检查。

## 第六步：推送，拿预览链接

```bash
git push -u origin feat/<模块英文名>
gh pr create --base main --title "<模块中文名>" --body "规格：docs/specs/<模块>.md"
for i in $(seq 1 30); do gh pr checks --json name --jq '.[].name' 2>/dev/null | grep -q . && break; sleep 5; done   # 等检查出现
gh pr checks --watch          # 再等 Vercel 部署完成。刚推送就直接运行这句，会因为「还没有检查」立刻退出
gh pr view --comments         # Vercel 机器人的评论里有预览链接
```

用 agent-browser 打开预览链接把主流程再走一遍（线上环境变量、数据库连接只有在这里才测得到），截图。

预览链接开了部署保护，要登录才能看。AI 用本机的 Vercel 登录换一个短期令牌进去（令牌只放环境变量，不打印、不入库）：

```bash
TOKEN="$(npx vercel@latest project token <项目名>)"   # 需要 Vercel 命令行 53.3 以上；老版本会把令牌打到屏幕上
agent-browser --session <名> open <预览链接> --headers "{\"x-vercel-trusted-oidc-idp-token\":\"$TOKEN\"}"
VERCEL_PREVIEW_TOKEN="$TOKEN" PLAYWRIGHT_BASE_URL=<预览链接> npx playwright test
```

Playwright 用本 Skill 目录下的 `playwright-fixtures.ts`（复制到 `app/tests/e2e/fixtures.ts`，测试从它导入 `test`）：令牌只加在发往预览域名本身的请求上，不会带到别的网站。测试里要取同站文件时，在页面里 `fetch`，不要用独立的 `request`（它不经过这层，拿不到令牌）。这个令牌只对预览部署有效；测正式部署见 `ship-test`。

用 `vercel ls <项目名>` 找到这次提交对应的预览部署，核对提交编号再测，免得测到旧版本。

**模块 1「骨架与部署」的特殊步骤**（只做一次）：

- 建项目：`npx create-next-app@latest app --yes`，确认 TypeScript、Tailwind CSS、ESLint、App Router 都在；`cd app && npx shadcn@latest init`（页面只有按钮和卡片时可以不装，见 tech-stack.md）；把 design.md 的颜色字体写进全局样式。第一章静态导出按 tech-stack.md 改 `next.config`。新版 Next.js 的写法以 `app/node_modules/next/dist/docs/` 为准，不凭记忆。
- 装测试工具：`npm i -D @playwright/test && npx playwright install chromium`，写 `playwright.config.ts`：只用 chromium，桌面和手机（390×844）各一个项目；`baseURL` 读环境变量 `PLAYWRIGHT_BASE_URL`，没设置时用本地地址并由 `webServer` 启动 `npm run dev`，设置了就不启动本地服务（第 5 关用它直接测线上）。第一章静态导出改成测成品：`package.json` 加 `"pretest": "next build"`，`webServer` 用 `npx serve out` 起 `out/`（`npm i -D serve`），本地统一用 `npm test` 跑（它会先构建，不会测到旧页面）。
- 连 Vercel（AI 用命令行做，学员不用去网页点），**顺序不能反**：
  1. 在项目根目录 `npx vercel@latest link --yes --project <项目名>` 建项目（这时还没连 Git，不会部署）。`vercel link` 会在根目录生成 `.env.local`（Vercel 的临时令牌），模板的 `.gitignore` 已经忽略，删掉即可。
  2. 把项目的 Root Directory 设为 `app`，并把部署保护改成「全部部署」：Vercel 项目接口 `PATCH /v9/projects/<项目>`，`{"rootDirectory":"app","framework":"nextjs","ssoProtection":{"deploymentType":"all"}}`（用本机 Vercel 命令行的登录）。命令行做不了时，请学员在 Settings → Build and Deployment 改 Root Directory、在 Settings → Deployment Protection → Vercel Authentication 选 All Deployments。改完读一次项目设置，确认两项都生效。
  3. 最后 `npx vercel@latest git connect --yes` 连上 GitHub 仓库。

  为什么先改保护：新项目的第一次 Git 部署（哪怕来自 feat 分支）会直接成为正式部署，而默认的 Standard Protection 不保护 `<项目名>.vercel.app`，没上线的页面谁都能打开。第一次部署完成后，用 `curl -s -o /dev/null -w '%{http_code}' https://<项目名>.vercel.app` 匿名访问，要返回 302 或 401。第 6 关学员确认发布后再改回 Standard。
- 推送后用 `gh pr checks` 确认 PR 上出现了 Vercel 部署。
- 更新 `README.md`「在自己电脑上运行」一节。

## 第七步：✋④ 模块验收

发 `$ZS/docs/standards/confirm-card.md` 里的 ✋④ 卡片：预览链接、按验收标准写的点击步骤、自测截图，以及一句视觉自检结论（如「视觉自检 86 分，手机上也看过了」）。

- **要改**：在同一个分支上改，重跑第四步，推送后预览链接会自动更新，再发卡片。
- **通过**：
  ```bash
  gh pr merge --squash --delete-branch --subject "<一句话说清这个功能>"
  git switch main && git pull
  ```
  （提交作者署名会用 GitHub 账号主邮箱，介意的话见 `$ZS/docs/standards/git.md`「合并的署名」。）
  等 `main` 自动部署完，回查正式部署：上线前它受保护，匿名访问 `https://<项目名>.vercel.app` 应返回 302/401（保护还在）；带上 ship-test 说的自动化通行密钥再访问，返回 200、首页正常。上线后直接匿名访问正式域名，返回 200。然后更新 `.ship/progress.md`：「已完成」加 `模块 x/y「<名>」✋④ <日期> 通过（<合并后的提交编号>）`，「当前：」改为下一个模块（全部做完改为 `第 5 关 · 验得住`），提交 `更新进度：模块 x/y 完成` 并推送。
- 对学员说：「模块 x 已经合进正式版本。请开一个新会话，说『继续』，做下一个模块。」

## 出错时

1. **先复现**：用测试或 agent-browser 把问题稳定地重现出来，截图。
2. **找根因**：看报错原文、日志（本地终端、Vercel 的 Logs 页、浏览器控制台），说清「为什么会这样」再改，不靠猜着试。
3. **修复并补测试**：先补一条能重现这个问题的测试，再修，修完它要通过。
4. **同一个问题修了 2 次还没好**：停下来，把现象、试过的办法、怀疑的方向写进 `.ship/progress.md`「当前进行中」，提交，请学员开新会话换个思路。

线上出的 bug 也按这个流程：从 `main` 开 `feat/fix-<问题>` 分支，修完照样走 ✋④。
