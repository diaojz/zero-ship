---
name: ship-launch
description: Zero Ship 第 6 关「上线」：准备上线清单、买域名并绑定到 Vercel、✋⑤ 发布确认、打版本标签、上线后回查，写好 README 的部署和回退方法。第 5 关通过后说「继续」进入，或学员说「上线」「绑域名」「发布」时使用。
---

# ship-launch · 第 6 关 上线

目标：用正式域名把产品发布出去，并且知道出事了怎么退回去。细则见 workflow 第三节「第 6 关」。部署地区在第 3 关已经定了；选了国内的，按 `docs/standards/china-deploy.md` 走，本 Skill 的域名和回查部分照样适用。

开工：读 `.ship/progress.md`、`docs/test-report.md`（结论必须是「可以上线」）、`docs/plan.md`（费用、部署地区）。

## 第一步：上线清单

逐项检查，结果写进 `docs/launch.md`（按 `launch-template.md`，本 Skill 目录下）：

| 项 | 怎么查 |
|---|---|
| 生产环境变量 | `npx vercel@latest env ls production`：`.env.example` 里的每个名字都有；服务端密钥没有 `NEXT_PUBLIC_` 前缀 |
| 数据库迁移 | 线上数据库已经执行了 `supabase/migrations/` 里的全部文件（Supabase 后台 Database → Migrations 能看到） |
| 错误页面 | 访问一个不存在的地址，看到按 design.md 做的 404 页，不是默认的白页 |
| 站点图标、标题 | 浏览器标签页有图标和正确的标题 |
| 分享卡片 | 页面有 Open Graph 标题、描述、图片（发到微信或社交平台时显示的卡片） |
| 隐私政策 | 收集了姓名、手机号、邮箱等个人信息的，要有隐私政策页面，写清收集什么、怎么用、怎么删除 |
| 搜索引擎 | 有 `robots.txt` 和 `sitemap.xml`（Next.js 用 `app/robots.ts`、`app/sitemap.ts` 生成）；不想被搜到的页面要排除 |
| 测试报告 | P0 为 0，安全六条全部打勾 |

缺的项按 `ship-build` 的流程补（一个 `feat/launch-prep` 分支，一次 ✋④ 验收）。

## 第二步：域名

先问学员：有没有已经买好的域名？想用什么名字？给 3 个候选（短、好记、和产品名相关），查能不能注册。

**买域名是红线动作（花钱）**：

```
✋ 确认卡 · 第 6 关 · 购买域名
做了什么：查了 3 个候选域名
请你看：
  <域名 1>：可注册，首年 <价格>，续费 <价格>/年
  <域名 2>：…
需要你决定：
  A. 买 <域名 1>（推荐，理由一句），在 Cloudflare 购买，按成本价续费
  B. 买 <域名 2>
  C. 先不买，用 Vercel 免费给的 <项目名>.vercel.app 上线
不决定的后果：只能用 vercel.app 地址
```

价格以学员在 Cloudflare 购物车里看到的为准（有的域名首年和续费价格不同，有的是溢价域名），付款由学员自己操作。买好后在 Cloudflare 里确认「自动续费」是开着的。

**绑定到 Vercel**：

1. Vercel 项目 → Settings → Domains → 添加 `<域名>` 和 `www.<域名>`，选其中一个为主，另一个自动跳转过去。
2. Vercel 会显示要添加的 DNS 记录（类型、名称、值）。**照 Vercel 当时显示的值填**，不要用网上查到的旧值。
3. 在 Cloudflare 的 DNS 页面添加这些记录，代理状态选「仅 DNS」（灰色云朵），HTTPS 证书由 Vercel 签发。
4. 回到 Vercel，等域名状态变成有效（通常几分钟，最长可能要几小时）。

## 第三步：✋⑤ 发布确认

发 `docs/standards/confirm-card.md` 里的 ✋⑤ 卡片，附上 `docs/launch.md` 的清单和测试报告摘要。没有明确的「A」不发布。

## 第四步：发布

`main` 的每次推送都会自动部署到正式环境，所以「发布」主要是确认线上就是要发布的版本，并给它打一个版本标签，以后能说清「1.0 是哪一版」：

```bash
git switch main && git pull
git tag -a v1.0.0 -m "首次上线"
git push origin v1.0.0
gh release create v1.0.0 --title "v1.0.0 首次上线" --notes "<用人话写：这一版有哪些功能>"
```

之后每次有一批功能上线，按「大改动 / 新功能 / 修问题」递增版本号（`v1.1.0`、`v1.1.1`）。

## 第五步：上线后回查

```bash
curl -s -o /dev/null -w '%{http_code} %{redirect_url}\n' https://<域名>       # 200
curl -s -o /dev/null -w '%{http_code} %{redirect_url}\n' https://www.<域名>   # 301/308 跳到主域名
curl -s -o /dev/null -w '%{http_code} %{redirect_url}\n' http://<域名>        # 301/308 跳到 https
```

不用 `curl -sI | head -1`：电脑开了代理时，第一行是代理的「200 Connection established」，不是网站的状态码。

- 用 agent-browser 在正式域名上把主流程走一遍（桌面和手机），截图存到 `.ship/shots/launch/`。
- 对正式域名重跑 `security.md` 第六节的「敏感文件」和「HTTPS」两项。
- 第二章起，用测试账号在线上真实提交一次数据，确认能写进数据库，然后删掉这条测试数据。

## 第六步：写 README，收尾

README 补全两节：

- **部署**：在哪个平台、正式域名、推送到 `main` 就会自动更新、环境变量在哪里改。
- **出问题时怎么回退**：最快的办法是在 Vercel 的 Deployments 页面找到上一个正常的部署，使用 Instant Rollback 把线上切回去（几秒钟生效，不改代码）；然后再用 `git revert` 撤掉出问题的提交（见 git.md 第四节），修好后重新上线。数据库改动不会跟着回退，需要单独处理。

然后：

1. `.ship/progress.md`：「已完成」加 `第 6 关 ✋⑤ <日期> 发布（<域名>，v1.0.0）`，「当前：」改为 `第 7 关 · 守得住`，域名、续费日期写进决策记录。
2. 提交并推送：`补充部署与回退说明`。
3. 对学员说：「上线了！网址是 <域名>。下一关给它装上监控和备份，出了问题能第一时间知道。请开新窗口，说『继续』。」
