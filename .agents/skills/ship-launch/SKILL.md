---
name: ship-launch
description: Zero Ship 第 6 关「上线」：准备上线清单、买域名并绑定到 Vercel、✋⑤ 发布确认、打版本标签、上线后回查，写好 README 的部署和回退方法。第 5 关通过后说「继续」进入，或学员说「上线」「绑域名」「发布」时使用。
---

# ship-launch · 第 6 关 上线

> 下文的 `$ZS` 是 Zero Ship 仓库的位置，规范、设计资料和学员的经验库都在那里，不在当前项目里。用之前先取：`ZS=$(bash <zero-ship Skill 目录>/scripts/zs-home.sh)`；变量不会带到下一次命令，新开一条命令要重新取。

目标：把产品正式发布出去（用自己的域名，或先用 Vercel 免费给的 `<项目名>.vercel.app` 网址），并且知道出事了怎么退回去。细则见 workflow 第三节「第 6 关」。部署地区在第 3 关已经定了；选了国内的，按 `$ZS/docs/standards/china-deploy.md` 走，本 Skill 的域名和回查部分照样适用。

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

先问学员：有没有已经买好的域名？想用什么名字？

**已经有域名、用它的二级域名**（例如 `ship.<已有域名>`）：不用买，也没有 www，跳过下面的购买确认卡，直接绑定。

没有域名时，给 3 个候选（短、好记、和产品名相关），查能不能注册。域名不是必需的：学员不想买，可以选下面卡片里的 C。

访客主要在中国大陆时，发卡前先把 workflow 2.2「海外部署在中国大陆的访问」如实讲一遍：`vercel.app` 网址在大陆可能打不开，绑自己的域名被拦的可能性小一些、但仍可能受影响。这种情况不要把「先不买」写成推荐项。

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
  C. 先不买，用 Vercel 免费给的 <项目名>.vercel.app 上线（以后随时可以再买、再绑）
不决定的后果：只能用 vercel.app 地址
```

价格以学员在 Cloudflare 购物车里看到的为准（有的域名首年和续费价格不同，有的是溢价域名），付款由学员自己操作。买好后在 Cloudflare 里确认「自动续费」是开着的。

**绑定到 Vercel**（AI 可以全程用命令行：`npx vercel@latest domains add <域名> <项目名>`；要添加的 DNS 记录从接口 `GET /v6/domains/<域名>/config` 的 `recommendedCNAME` / `recommendedIPv4` 取，DNS 托管方有接口或命令行工具时直接添加；没有就按下面让学员在网页上操作）：

1. Vercel 项目 → Settings → Domains → 添加 `<域名>`。用的是根域名（如 `example.com`）时再加 `www.<域名>`，选其中一个为主，另一个自动跳转过去；二级域名不需要 www。
2. Vercel 会显示要添加的 DNS 记录（类型、名称、值）。**照 Vercel 当时显示的值填**，不要用网上查到的旧值。
3. 在 Cloudflare 的 DNS 页面添加这些记录，代理状态选「仅 DNS」（灰色云朵），HTTPS 证书由 Vercel 签发。
4. 回到 Vercel，等域名状态变成有效（通常几分钟，最长可能要几小时）。

绑好以后，正式域名暂时也要登录才能看（ship-build 模块 1 开了「全部部署」保护），这是对的：在学员确认发布之前，页面不对外。

**选了 C（先不买域名）**：不用绑定，正式网址就是 `<项目名>.vercel.app`，第四步改保护后它就公开了。

## 第三步：✋⑤ 发布确认

发 `$ZS/docs/standards/confirm-card.md` 里的 ✋⑤ 卡片，附上 `docs/launch.md` 的清单和测试报告摘要。没有明确的「A」不发布。

## 第四步：发布

**先打开访问**：拿到 ✋⑤ 的「A」之后，把部署保护改回 Standard Protection（接口 `{"ssoProtection":{"deploymentType":"all_except_custom_domains"}}`，或 Settings → Deployment Protection 里选 Standard）。改完匿名访问正式网址要返回 200，预览链接仍然要登录。改回后 `<项目名>.vercel.app` 也会公开，内容和正式域名一样。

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
curl -s -o /dev/null -w '%{http_code} %{redirect_url}\n' https://www.<域名>   # 配了 www 时：301/308 跳到主域名
curl -s -o /dev/null -w '%{http_code} %{redirect_url}\n' http://<域名>        # 301/308 跳到 https
```

不用 `curl -sI | head -1`：电脑的网络请求经过中转时，第一行是中转返回的「200 Connection established」，不是网站的状态码。

- 用 agent-browser 在正式域名上把主流程走一遍（桌面和手机），截图存到 `.ship/shots/launch/`。
- 对正式域名重跑 `security.md` 第六节的「敏感文件」和「HTTPS」两项。
- 分享卡片：从正式域名的页面源码里取 `og:image` 的地址，匿名请求一次，确认返回 200 且尺寸对。（Next.js 在 Vercel 上会把分享图地址换成当前部署的域名：预览链接里是分支域名，正式部署才是正式域名，所以这一项只能上线后查。）
- 用 ship-test 的自动化测试直接跑正式域名：`PLAYWRIGHT_BASE_URL=https://<域名> npx playwright test --grep-invert @write`。`--grep-invert @write` 会跳过所有写数据的测试：正式库里从现在起有真实用户的数据，不能让自动测试往里灌。跑之前先用 `npx playwright test --list --grep-invert @write` 看一眼，确认剩下的都是只读的；有漏标的先补标签。
- 第二章起，在线上真实提交一次（内容写明「测试」），到 Supabase 后台确认写进去了，然后删掉这条测试数据；收集个人信息的，确认表单旁有用途说明、隐私说明页能打开。

## 第六步：写 README，收尾

README 补全两节：

- **部署**：在哪个平台、正式域名、推送到 `main` 就会自动更新、环境变量在哪里改。
- **出问题时怎么回退**：最快的办法是在 Vercel 的 Deployments 页面找到上一个正常的部署，使用 Instant Rollback 把线上切回去（几秒钟生效，不改代码）；然后再用 `git revert` 撤掉出问题的提交（见 git.md 第四节），修好后重新上线。数据库改动不会跟着回退，需要单独处理。

然后：

1. `.ship/progress.md`：「已完成」加 `第 6 关 ✋⑤ <日期> 发布（<域名>，v1.0.0）`，「当前：」改为 `第 7 关 · 守得住`，域名、续费日期写进决策记录。
2. 提交并推送：`补充部署与回退说明`。
3. 对学员说：「上线了！网址是 <域名>。想先请几个人试用，说『上线了然后呢』，我帮你想找谁、怎么问。下一关给它装上监控和备份，出了问题能第一时间知道。请开新会话，说『继续』。」
