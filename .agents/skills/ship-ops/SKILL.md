---
name: ship-ops
description: Zero Ship 第 7 关「守得住」：接入错误监控（Sentry）和访问统计、配网站可用性监控、配数据库定期备份、写 docs/runbook.md，并故意制造一次报错验证告警能收到。上线后说「继续」进入；学员转来告警、说「网站打不开了」「数据不对」「密钥泄露了」时，按 runbook 排查也用这个 Skill。
---

# ship-ops · 第 7 关 守得住

目标：上线后出问题能第一时间知道，数据不会丢。细则见 workflow 第三节「第 7 关」。

开工：读 `.ship/progress.md`、`docs/plan.md`（用了哪些服务）、`docs/launch.md`。各个服务的免费额度和功能经常调整，动手前先查官网当下的说明，和下面写的不一样时以官网为准，并在 runbook 里注明。

本关的改动走 `ship-build` 的分支流程（`feat/monitoring`），在一次 ✋④ 里一起验收。

**第一章（纯静态网页，`output: "export"`，没有后台）走简化版**：跳过第一步 Sentry 和第四步备份，只做第二步访问统计、第三步可用性监控；第六步改用「监控演练」。原因：Sentry 向导生成的测试页要调用后台接口，静态网页没有后台，演练走不通；静态页也没有数据要备份。

## 第一步：错误监控（Sentry）

1. 学员注册 Sentry（可以用 GitHub 登录），建一个 Next.js 项目。
2. 在 `app/` 里执行 `npx @sentry/wizard@latest -i nextjs`，按提示选择这个项目。向导会改几个配置文件并生成一个测试页面。
3. 向导写进来的 DSN 是可公开的；`SENTRY_AUTH_TOKEN`（上传源码映射用）是服务端密钥，只放 `.env.local`、`.env.sentry-build-plugin` 和 Vercel 环境变量，确认这两个文件在 `.gitignore` 里。
4. 在 Sentry 的告警设置里确认：出现新错误时给学员发邮件。

## 第二步：访问统计

**先开通**：查项目所在账号的套餐（Hobby 免费；Pro、Enterprise 开通会产生费用，属于花钱，要先发确认卡）。免费的话 AI 直接用命令行开通：`npx vercel@latest project web-analytics enable <项目名>`；也可以请学员在 Vercel 项目的 Analytics 页点 Enable。开通后再 `cd app && npm i @vercel/analytics`，在根布局里加上 `<Analytics />`（Next.js 用 `@vercel/analytics/next`）。顺序反了的话，统计脚本 `/_vercel/insights/script.js` 返回 404，线上每个页面多一条控制台报错。本地构建同样会 404，自动测试检查控制台报错时要排除这个地址。合并前在预览链接上确认这个脚本返回 200。学员暂时开不了，就把代码留在一个 PR 里等着，不合并。学员以后在这里看每天有多少人访问、从哪来、看了哪些页面。

## 第三步：可用性监控

用一个网站监控服务（如 UptimeRobot、Better Stack，选当时免费方案能满足的），学员注册后由 AI 带着添加。

**不想多注册一个账号时**（第一章够用）：复制本 Skill 目录下的 `uptime-workflow.yml` 到项目的 `.github/workflows/uptime.yml`，把 `SITE_URL` 一处改成正式网址。GitHub Actions 定时打开网址，不是 200 就让这次运行失败，GitHub 按学员账号的通知设置（Settings → Notifications → Actions，默认失败时发邮件）告警。注意：私有仓库的 Actions 免费分钟数是整个账号共用的（以 GitHub 当时的规则为准，Free 账号每月 2000 分钟），每次检查按 1 分钟算，每 15 分钟一次一个月约 2900 分钟会超，建议每小时一次（约 750 分钟）；仓库公开后不计分钟。GitHub 的定时任务可能晚几分钟到十几分钟才跑。演练时在 Actions 页手动运行，地址填一个不存在的页面。

用监控服务时：

- 监控地址：正式域名首页；第二章起再加一个能检查数据库连接的地址（例如 `app/api/health/route.ts`，查一次数据库并返回 `ok`，不返回任何数据）。
- 检查间隔：免费方案允许的最短间隔。
- 告警：网站打不开时发邮件给学员。

## 第四步：数据库备份（第二章起）

Supabase 免费版能不能自动备份、能不能自己下载备份，以 Supabase 当时的文档为准。不管有没有，都配一份自己能拿到的定期备份：

1. 复制 `backup-workflow.yml`（本 Skill 目录下）到项目的 `.github/workflows/backup.yml`。
2. 在 Supabase 后台 Connect 里复制 **Session pooler** 连接串（GitHub 的服务器只能用这种方式连接），填上数据库密码后，存成 GitHub 仓库的 Secret：`gh secret set SUPABASE_DB_URL`（按提示粘贴，不要写在命令里或聊天里）。
3. 手动触发一次：`gh workflow run backup.yml`，`gh run watch` 等它跑完，确认产物里有 `roles.sql`、`schema.sql`、`data.sql` 三个文件且不是空的。

备份里有用户数据，只存在私有仓库的 Actions 产物里（默认保留 90 天），**不要提交进仓库**。仓库要改成公开时，先把备份移走。

## 第五步：写 runbook

按 `runbook-template.md`（本 Skill 目录下）写 `docs/runbook.md`，把本项目实际用到的服务、后台地址、谁的账号、在哪里看日志都填具体。学员看得懂的部分用人话写，排查命令留给 AI 用。

## 第六步：演练（通关标准）

故意制造一次报错，确认告警真的能收到：

1. 在正式环境打开 Sentry 向导生成的测试页面，点按钮触发报错。
2. 学员确认收到了 Sentry 的告警邮件，并在 Sentry 里看到这条错误。
3. 删掉测试页面（走 ✋④ 一起合并）。
4. 可用性监控：在监控服务里确认首次检查是「正常」，并让学员确认告警邮箱填对了。

**第一章的监控演练**（不改代码）：在可用性监控服务里临时加一个监控，地址填 `https://<正式域名>/zs-alert-test`（一个不存在的页面，会返回 404）→ 等它报「挂了」，学员确认收到告警邮件 → 删掉这个临时监控，确认首页监控仍是「正常」。

用 GitHub Actions 监控的，演练就是手动运行一次 `gh workflow run uptime.yml -f url=https://<正式域名>/zs-alert-test`，确认这次运行失败，学员确认收到「Run failed」邮件。

收到告警才算通过。没收到就排查（邮件进了垃圾箱、告警规则没开），不跳过。

## 收尾

1. `.ship/progress.md`：「已完成」加 `第 7 关 <日期> 监控与备份就绪，告警演练通过（docs/runbook.md）`，「当前：」改为 `第 8 关 · 沉淀`；用了哪些监控服务写进决策记录。
2. 提交并推送：`补充运维手册与监控配置`（代码改动已经在 feat 分支里合并过）。
3. 对学员说：「以后收到告警邮件，直接转给我，或者说『网站打不开了』，我按运维手册排查。最后一关把这次的经验存下来，请开新窗口，说『继续』。」

## 收到告警时

学员转来告警或说「出事了」：

1. 先判断影响多大：网站还能不能打开、影响全部用户还是部分用户、数据有没有出错。用一句话告诉学员。
2. 按 `docs/runbook.md` 对应的情况处理。需要回退、删数据、换密钥这类动作，先发确认卡。
3. 处理完把经过写进 `docs/lessons.md`：发生了什么、原因、怎么修的、以后怎么避免。
