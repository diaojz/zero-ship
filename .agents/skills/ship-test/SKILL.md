---
name: ship-test
description: Zero Ship 第 5 关「验得住」：上线前全量回归（按 PRD 用户故事、桌面和手机两个尺寸）、极端数据、安全六条逐条打勾、越权测试（第二章匿名、有登录时双账号）、性能和体验检查，写 docs/test-report.md。所有模块验收完后说「继续」进入，或学员说「全面测一下」「上线前检查」时使用。
---

# ship-test · 第 5 关 验得住

> 下文的 `$ZS` 是 Zero Ship 仓库的位置，规范、设计资料和学员的经验库都在那里，不在当前项目里。用之前先取：`ZS=$(bash <zero-ship Skill 目录>/scripts/zs-home.sh)`；变量不会带到下一次命令，新开一条命令要重新取。

目标：上线前把能想到的坑都踩一遍。细则见 workflow 第三节「第 5 关」，安全检查见 `$ZS/docs/standards/security.md`（尤其第六节）。

测试对象是 **`main` 的线上部署**（`*.vercel.app` 正式网址），不是本地。

上线前正式部署也开着「全部部署」保护（ship-build 模块 1），预览用的短期令牌对正式部署无效。用 Vercel 给自动化测试准备的通行密钥（Settings → Deployment Protection → Protection Bypass for Automation；项目接口里 `protectionBypass` 下 scope 为 `automation-bypass` 的那一个）：只放环境变量 `VERCEL_AUTOMATION_BYPASS_SECRET`，不打印、不入库，请求头是 `x-vercel-protection-bypass`。Playwright 的 `fixtures.ts`（ship-build 提供）会自动只加在同域请求上；agent-browser 用 `open <网址> --headers '{"x-vercel-protection-bypass":"…"}'`；Lighthouse 用 `--extra-headers=<存着这个请求头的 JSON 文件>`，用完删掉文件。开工：读 `docs/prd.md`（用户故事）、`docs/plan.md`（验收标准）、`.ship/progress.md`；确认 `main` 是最新的，线上部署成功。

报告按 `test-report-template.md`（本 Skill 目录下）写 `docs/test-report.md`，边测边写，截图存 `.ship/shots/test/`（不入库，报告里写文件名）。

## 第一步：自动化回归

```bash
cd app && npm run build && npx playwright test
PLAYWRIGHT_BASE_URL=<线上网址> npx playwright test   # 同一套测试直接跑线上（配置见 ship-build 模块 1）
```

对线上跑会留下测试数据（上线前还没有真实用户，可以写；测完按第四步末尾的规则清掉）。顺便检查：会写数据的测试都标了 `@write`，第 6 关上线后要靠它跳过。

所有模块的测试一起跑，全过才往下走；有失败的先按 `ship-build`「出错时」修。

## 第二步：按用户故事走一遍

用 agent-browser，把 PRD 里每一条用户故事从头到尾当真实用户走一遍，桌面 1440×900 和手机 390×844 各一次，每一步截图。看：

- 每一步看到的东西和 PRD、design.md 一致
- 控制台没有报错，网络请求没有失败（4xx / 5xx）
- 没有横向滚动、文字溢出、按钮被遮挡；手机上按钮足够大好点
- 页面之间来回切换、刷新、浏览器后退都正常

## 第三步：极端数据

每个能输入的地方都试：

| 情况 | 例子 |
|---|---|
| 超长 | 200 个字的名字、很长的英文单词不换行 |
| 空 | 什么都不填就提交；列表一条数据都没有 |
| 特殊字符 | emoji、`<script>`、引号、换行 |
| 重复 | 连续快速点两次提交 |
| 网络慢 | agent-browser 模拟慢速网络或离线，看加载状态和出错提示 |
| 数据多 | 列表 100 条以上时会不会卡、有没有分页 |

## 第四步：安全六条

逐条执行 `security.md` 第六节的检查表，命令输出或截图贴进报告。越权测试按 security.md 第二节第 4 条做。

**第二章：匿名越权测试**（没有登录）

1. 从浏览器拿到的公开 key（publishable，旧版叫 anon）直接调 Supabase 接口：读、改、删、直接插入，全部被拒绝；测之前和测之后各回读一次（用后台或 secret key，不打印密钥），记录没有变化。
2. 对提交接口发：缺必填项、超长内容、格式错误、蜜罐字段有值、短时间连续提交 20 次，全部被拒绝或限流，数据库里没有多出记录。
3. 在构建产物和线上页面里搜 `sb_secret_` 和实际密钥值，搜不到。
4. 打开 Supabase 后台 Security Advisor，截图警告数（要求为 0）。

**有登录时（第三章）：双账号测试**

1. 注册测试账号 A、B（用学员能收信的邮箱别名，或 Supabase 后台手动建），密码不写进报告。
2. A 创建数据，记下这条数据的 ID。
3. B 登录后：在页面上找不到 A 的数据；直接用 A 数据的 ID 调接口去读、改、删，全部被拒绝。
4. 不登录时调同样的接口，全部被拒绝。
5. 打开 Supabase 后台 Security Advisor，截图警告数（要求为 0）。

测完删掉测试提交、测试账号和测试数据前，先确认没有混进真实用户数据（删除是红线动作，只删自己建的）。

## 第五步：性能和体验

把本 Skill 目录下的 `lighthouse.sh` 复制到 `app/scripts/`，在 `package.json` 加 `"lighthouse": "bash scripts/lighthouse.sh"`（不用再写 `next build`，脚本查本地成品前会自己构建）：

```bash
cd app && npm run lighthouse                 # 第一章：先构建，在本地查 out/ 成品（手机、电脑两种预设）
npm run lighthouse -- <网址>                 # 查线上；第二章先 npm run build && npm start，再查本地地址
LH_HEADERS=<请求头 JSON 文件> npm run lighthouse -- <网址>   # 受保护的部署（文件里放通行密钥，用完删掉）
```

它用 Playwright 装好的 Chromium，报告存在 `.ship/lighthouse/`（模板已忽略，不入库）。性能或可访问性低于门槛会报失败：默认 80（和下面「低于 80 的要评估」一致）；plan.md 验收标准写得更高的（例如 90），在 `package.json` 里写 `LH_MIN=90 bash scripts/lighthouse.sh`。

把四项分数写进报告，低于 80 的列出最主要的 3 条原因并评估要不要修。另外检查：图片都压缩过（单张一般不超过 300KB）、首屏没有明显跳动、页面标题和分享卡片（Open Graph）有内容、站点图标在。

## 第五步半：视觉与交互验收

调用 `ship-polish` Skill 做一次完整评审，不要只看代码：

- 每个 P0 页面桌面 1440×900、手机 390×844 各截图，含空 / 加载 / 出错 / 成功等关键状态；对照 `docs/design.md`、原型和 `docs/design-review.md` 看还原度和一致性。
- 按 10 个维度打分，证据和分数写进 `docs/test-report.md` 的「视觉与交互验收」一节。门槛：平均 ≥ 80、核心页面 ≥ 90、没有单项 ≤ 6；不达标按问题清单走（体验明显不好记 P1，主流程受阻/明显破版记 P0）。
- 对照 `ship-polish/references/anti-ai-slop.md` 逐条排雷；用 `check-contrast.mjs` 抽验正文和按钮对比度；检查所有可交互控件状态齐全、手机可点区域 ≥ 44px、`prefers-reduced-motion` 生效。
- 修正后重新截图复核并更新分数，别在报告里留旧截图。

## 第六步：修问题，出结论

- 问题按严重程度分：**P0** 主流程走不通、数据错、安全问题、明显破版或页面崩坏；**P1** 体验明显不好（界面生硬、像默认表单、状态缺失、手机难用、视觉分数不达标）；**P2** 小瑕疵。
- P0 必须全部修完：每个问题开 `feat/fix-<问题>` 分支，按 `ship-build` 走（含 ✋④，可以几个小修一起验收），修完在报告里写上修复提交编号，并复测。
- P1 和学员商量：修，还是记进待办上线后再修。

通关标准：P0 为 0；安全六条全部打勾；视觉验收平均 ≥ 80、核心页面 ≥ 90、无单项 ≤ 6。达到后：

1. 报告开头写摘要（给学员看）：测了什么、发现几个问题、修了几个、还剩什么。
2. `.ship/progress.md`：「已完成」加 `第 5 关 <日期> 测试通过（docs/test-report.md）`，「当前：」改为 `第 6 关 · 上线`。
3. 提交并推送：`测试报告`。
4. 对学员说：「第 5 关完成，测试报告摘要：<三句>。可以拉一两个朋友先试用（发线上网址给他们）。准备好了就开新窗口，说『继续』，我们正式上线。」
