---
name: ship-ops
description: Zero Ship 第 7 关「守得住」：接入错误监控（Sentry）和访问统计、配网站可用性监控、配数据库定期备份、写 docs/runbook.md，并故意制造一次报错验证告警能收到。上线后说「继续」进入；学员转来告警、说「网站打不开了」「数据不对」「密钥泄露了」时，按 runbook 排查也用这个 Skill。
---

# ship-ops · 第 7 关 守得住

目标：上线后出问题能第一时间知道，数据不会丢。细则见 workflow 第三节「第 7 关」。

开工：读 `.ship/progress.md`、`docs/plan.md`（用了哪些服务）、`docs/launch.md`。各个服务的免费额度和功能经常调整，动手前先查官网当下的说明，和下面写的不一样时以官网为准，并在 runbook 里注明。

本关的改动走 `ship-build` 的分支流程（`feat/monitoring`），在一次 ✋④ 里一起验收。

## 第一步：错误监控（Sentry）

1. 学员注册 Sentry（可以用 GitHub 登录），建一个 Next.js 项目。
2. 在 `app/` 里执行 `npx @sentry/wizard@latest -i nextjs`，按提示选择这个项目。向导会改几个配置文件并生成一个测试页面。
3. 向导写进来的 DSN 是可公开的；`SENTRY_AUTH_TOKEN`（上传源码映射用）是服务端密钥，只放 `.env.local`、`.env.sentry-build-plugin` 和 Vercel 环境变量，确认这两个文件在 `.gitignore` 里。
4. 在 Sentry 的告警设置里确认：出现新错误时给学员发邮件。

## 第二步：访问统计

`cd app && npm i @vercel/analytics`，在根布局里加上 `<Analytics />`，再到 Vercel 项目的 Analytics 页打开。学员以后在这里看每天有多少人访问、从哪来、看了哪些页面。

## 第三步：可用性监控

用一个网站监控服务（如 UptimeRobot、Better Stack，选当时免费方案能满足的），学员注册后由 AI 带着添加：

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
