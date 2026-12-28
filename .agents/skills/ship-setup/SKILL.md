---
name: ship-setup
description: Zero Ship 第 0 关「装备」：环境体检、安装工具和 Skill、写全局规则、做一次 Hello 部署演练。第一次用 Zero Ship、换了电脑、或学员说「体检」「环境有问题」「装工具」时使用。
---

# ship-setup · 第 0 关 装备

目标：工具、账号、Skill 一次配齐，之后不再因为环境问题卡住。细则见 `$ZS/docs/workflow.md` 第三节「第 0 关」。

```bash
ZS=$(bash <zero-ship Skill 目录>/scripts/zs-home.sh)      # 在 Zero Ship 仓库里时就是当前目录
S="$ZS/.agents/skills/ship-setup/scripts"
```

## 第一步：体检

```bash
mkdir -p "$ZS/.ship" && bash "$S/check.sh" | tee "$ZS/.ship/env-check.md"
```

把结果用人话讲给学员：几项已经好了、还差几项、哪些需要学员自己动手。然后发一张确认卡。装的工具本身都不收费（Fork 是可以免费试用的付费软件，见下表），但这是学员的电脑，最后的演练还会把一个页面发布到公开网址，所以开装前要把「装什么、改哪里、发布什么」说全，已经做过的项目不用列：

```
✋ 确认卡 · 第 0 关 · 开始安装
做了什么：检查了这台电脑，还缺 <N> 样东西：<列表，每样一句白话>
请你看：除了装软件，我还会动这几处
  · 终端的启动设置（~/.zprofile）加一行，让电脑找得到 Homebrew
  · 设置 Git 的全局姓名和邮箱（邮箱用 GitHub 提供的隐私邮箱）
  · 在 <已装的 AI> 读 Skill 的目录里加上 Zero Ship 的链接，在它的全局规则文件里加一段带标记的 Zero Ship 规则（以后这个 AI 的每次会话都会读到；想撤掉，删掉标记之间那一段就行）
  · 最后做一次发布演练：在你的 GitHub 账号下建一个私有仓库 ship-hello，把一个只有标题和日期的 Hello 页面发布到 Vercel 给的公开网址（拿到网址的人都能打开）
需要你决定：
  A. 开始装（推荐）。中间有 <M> 次需要你输入开机密码或在网页上点「允许」，到时我会提醒
  B. 先只装必需的，可选的以后再说
  C. 先不装，我有问题要问
不决定的后果：环境不齐，后面的关卡会卡住
```

选装 gstack 时，把它那一行括号里的提醒也讲给学员，学员说不装就跳过。

## 第二步：按顺序补齐

按下表从上往下装，前面的是后面的前提。每装好一样重跑一次 `check.sh` 确认，不要只看安装命令有没有报错。

| 项 | 怎么装 | 谁动手 |
|---|---|---|
| 命令行工具（Xcode CLT） | `xcode-select --install`，会弹窗 | 学员点「安装」，等几分钟 |
| Homebrew（装软件的工具） | 需要开机密码，AI 不能代输：请学员打开「终端」App，粘贴 [brew.sh](https://brew.sh) 首页那一行命令回车，按提示输入密码（输入时屏幕不显示，是正常的） | 学员 |
| Homebrew 加入路径 | 装完后 AI 执行：`grep -q 'brew shellenv' ~/.zprofile 2>/dev/null \|\| echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile`（Intel 芯片改成 `/usr/local/bin/brew`），之后的命令前加 `eval "$(/opt/homebrew/bin/brew shellenv)"` | AI |
| Git、Node.js、GitHub CLI | `brew install git node gh` | AI |
| GitHub 登录 | 先问学员有没有 GitHub 账号，没有就带着注册（github.com，用常用邮箱）。然后 `gh auth login --hostname github.com --git-protocol https --web`：把屏幕上的 8 位验证码告诉学员，学员在弹出的网页里粘贴并点「Authorize」。命令卡住等输入时，改请学员在「终端」里执行。最后 `gh auth setup-git` | 学员点授权 |
| Git 提交身份 | 名字问学员（中英文都行）；邮箱用 GitHub 提供的隐私邮箱，不暴露真实邮箱：`git config --global user.name "<名字>"`，`git config --global user.email "$(gh api user --jq '"\(.id)+\(.login)@users.noreply.github.com"')"`，再加 `git config --global init.defaultBranch main` | AI |
| agent-browser（让 AI 自己打开网页检查） | `npm i -g agent-browser && agent-browser install` | AI |
| Zero Ship 关卡 Skill | `bash "$S/link-skills.sh"`：自动识别这台电脑装了哪些 AI，把 `.agents/skills/` 下每个 Skill 链接到它们各自读 Skill 的位置——Claude 读 `~/.claude/skills/`，Codex、Gemini CLI、OpenCode、Qwen Code 都读 `~/.agents/skills/`（Antigravity CLI 读的位置和 Gemini CLI 一样，体检里一并记作 Gemini）。已存在的同名项只报告、不覆盖。以后新装了一个 AI，重跑一次即可。体检会逐个核对每个 Skill 有没有链接到，少了哪个会直接列出来 | AI |
| 全局规则 | `bash "$S/write-global-rules.sh"`：把 `templates/global/rules.md` 写进每个已装 AI 的全局规则文件（`~/.claude/CLAUDE.md`、`~/.codex/AGENTS.md`、`~/.gemini/GEMINI.md`、`~/.qwen/QWEN.md`、`~/.config/opencode/AGENTS.md`；OpenCode 没有自己的规则文件、又有 Claude 的规则时，它读的就是 Claude 那份，不另建），用标记包起来，重复执行只会替换这一段，不动学员原有内容 | AI |
| gstack 核心包（可选：额外的规划、审查类 Skill，关卡 Skill 不依赖它。**装之前告诉学员**：它会往 `~/.claude/settings.json` 加两个钩子（执行危险命令前多问一句、会话结束时收尾），新装时默认开启匿名使用统计（`~/.claude/skills/gstack/bin/gstack-config set telemetry off` 可关），电脑上没有 Bun 时会自动装一份；上游 README 自己也写明，还没有哪个 Skill 被证明比直接提问效果更好。以上 2026-12 核对，以上游 README 当时的写法为准） | 用 Claude 时：`git clone --branch stable --single-branch --depth 1 https://github.com/garrytan/gstack.git ~/.claude/skills/gstack && cd ~/.claude/skills/gstack && GSTACK_UPDATE_CHANNEL=stable ./setup -y`，只装默认的核心包，不加 `--pack`；用 Codex 时再执行 `./setup --host codex -y` | AI |
| Fork（看 Git 历史的图形界面。可以免费下载和试用；按[官方许可](https://git-fork.com/license)，长期使用要买许可证，一次性 59.99 美元，以官网为准。把这一点如实告诉学员，买不买由学员定，不代买、不催买，也不说「不用买」） | `brew install --cask fork` | AI |
| ChatGPT（里面的 Codex 做第二意见、出图） | `brew install --cask chatgpt`，学员登录自己的账号 | 可选，学员登录 |
| Figma | `brew install --cask figma`；Figma 官方插件到第 2 关需要时再装 | 可选 |

**账号**：GitHub、Vercel 现在就要（第一章就会用到）；Vercel 注册时选「Continue with GitHub」，省一个密码。Supabase 到第二章、Cloudflare 到第 6 关买域名时再注册，用到时再带学员办，现在不催。

**安装出错**：先看报错原文，查当下的解决办法再动手；同一个问题试 2 次还不行，停下来把报错原文和已试过的办法写进 `$ZS/.ship/env-check.md` 末尾，告诉学员卡在哪，并建议到 Zero Ship 仓库的 Issues 选「卡住求助」（把报错原文和试过的办法整理好、去掉个人信息给学员看，学员同意后才用 `gh issue create` 提交，这是对外动作）。不要为了绕过问题去改系统设置、关安全选项或用 `sudo` 强装。

## 第三步：Hello 演练（通关标准）

让 AI 自己完整走一遍「建项目 → 推到 GitHub → Vercel 部署」，证明整条链路是通的：

```bash
mkdir -p ~/Documents/projects/ship-hello && cd ~/Documents/projects/ship-hello
# 写一个最简单的 index.html：标题「Hello, Zero Ship」+ 今天日期
echo .vercel > .gitignore        # 不带斜杠，否则 Vercel 认不出，会自己再追加一行，多出一处没提交的改动
git init -q -b main && git add -A && git commit -q -m "Hello 页面"
gh repo create ship-hello --private --source . --push
npx vercel@latest login          # 放到后台运行：它会打印一个授权链接，发给学员点「授权」，学员点完它自动结束
npx vercel@latest deploy --prod --yes
curl -s -o /dev/null -w '%{http_code}\n' <返回的网址>   # 要看到 200（不用 curl -sI：网络请求经过中转时，第一行可能是中转返回的 200）
```

再用 agent-browser 打开这个网址截一张图给学员看。演练项目留着当练习，不要删（删除是红线动作）。

## 通关

1. 重跑 `check.sh`，结果写回 `$ZS/.ship/env-check.md`，末尾追加一行：`Hello 演练：<网址> 返回 200，<日期>`。
2. 必需项全部打勾才算过；可选项没装可以过，但要告诉学员哪一关会用到。
3. 对学员说：
   > 第 0 关通过：<网址> 已经能打开了，这就是你上线的第一个网页。
   > 接下来请还用 Zero Ship 这个文件夹（<`$ZS` 的位置>）开一个新会话，做法和刚才一样，然后说「我想做一个 ××」，我们开始第一个项目。
