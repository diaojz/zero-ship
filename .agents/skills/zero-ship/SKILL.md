---
name: zero-ship
description: Zero Ship 总入口（不是 Claude Code 内置的 ship / ship-local）。学员说「我想做一个 ××」「新建项目」「继续」「现在到哪了」「看进度」「更新 Zero Ship」「先试一下」「这是什么」「怎么用」「没人用怎么办」「收到反馈了」时使用：装环境前先做个网页试试、新建项目、读进度接着做、上线后找人用和定下一轮、更新 Zero Ship、维护 .ship/progress.md。也是每个新会话开工的第一步。
---

# zero-ship · 总入口

流程正本是 Zero Ship 仓库的 `$ZS/docs/workflow.md`，规范在 `$ZS/docs/standards/`。本 Skill 只负责「从哪开始、接着做什么、进度怎么记」。

## 先定位两个地方

```bash
ZS=$(bash <本 Skill 目录>/scripts/zs-home.sh)   # Zero Ship 仓库（Skill 是链接过来的，脚本会解析真实位置）
ls .ship/progress.md 2>/dev/null                 # 当前文件夹是不是一个 Zero Ship 项目
```

- 学员的项目默认放在 `~/Documents/projects/<项目名>/`，每个项目一个文件夹、一个 Git 仓库。
- 本机体检记录在 `$ZS/.ship/env-check.md`（不入库）。没有这个文件，或里面有必需项没打勾，说明第 0 关没过：先调用 `ship-setup`（学员说「先试一下」或第一次来时例外，不需要第 0 关）。

## 学员说什么 → 做什么

| 学员说 | 走哪一节 |
|---|---|
| 「这是什么」「怎么用」，或者第一次来、没说要做什么 | 照 `references/welcome.md` 接待，给三个选项 |
| 「先试一下」「先看看效果」 | 照 `references/try-first.md` 做，不装任何东西 |
| 「我想做一个 ××」「新建项目」 | A. 新建项目 |
| 「继续」「现在到哪了」「看进度」 | B. 继续 |
| 「没人用怎么办」「收到反馈了」「上线了然后呢」 | 照 `references/after-launch.md` 做 |
| 「更新 Zero Ship」 | C. 更新 |
| 「这里不对」「改几个字」「加个功能」「网站打不开了」「回到昨天那版」 | 按 workflow 第五节「常见场景速查」 |

## A. 新建项目

1. **查第 0 关**：读 `$ZS/.ship/env-check.md`。没过就先说明要配环境，并问一句要不要「先试一下」（不装东西，先看到一个网页）；不要就调用 `ship-setup`，体检通过后再回来。
2. **问两件事**（一次问一个，给选项）：
   - 项目叫什么：AI 根据想法起 2 到 3 个英文小写短名（如 `yoga-booking`），学员选一个。这个名字会成为文件夹名、GitHub 仓库名和默认网址的一部分。
   - 第几章：第一次用 Zero Ship 推荐「第一章 新手村」（纯前端展示页）；想法要收集访客提交的信息（报名、留言、问卷）时推荐「第二章 进阶」；必须让用户登录、有账号体系的，推荐「第三章 毕业」，并提醒学员最好先做过前两章。
3. **建骨架**：
   ```bash
   bash "$ZS/.agents/skills/zero-ship/scripts/new-project.sh" <项目名> "<一句话想法>" <1|2|3>
   ```
   脚本会复制 `templates/project/`、填好项目名、装上提交前检查（`.ship/hooks/pre-commit`）、在 `main` 上做第一个提交。
4. **建 GitHub 仓库（私有）**：
   ```bash
   cd ~/Documents/projects/<项目名> && gh repo create <项目名> --private --source . --push
   ```
   私有仓库不算「对外」，不用确认；改成公开属于红线动作，要先确认。
5. **交接给新会话**：告诉学员——
   > 项目建好了：`~/Documents/projects/<项目名>`。请用这个文件夹开一个新会话，然后说「继续」，我们从第 1 关开始。

   怎么「用这个文件夹开新会话」，按学员当前用的 AI 只说对应的一种（`$ZS/docs/guide.md`「怎么用一个文件夹开新会话」里有同一张表）：

   | AI | 做法 |
   |---|---|
   | Claude 桌面 App | 侧边栏顶部点 Code → 新建会话 → 输入框下面那一排：运行环境选 Local（本机），文件夹选 Open folder…（打开文件夹）后选中这个文件夹；Worktree 开关保持关闭 |
   | Codex（在 ChatGPT 桌面 App 里） | 侧边栏点 Codex → 打开这个文件夹 → 运行位置选「本地」（也可能写「此计算机」），不选「工作树」和「云端」 |
   | OpenCode 桌面版 | 打开 App → 打开项目 → 选中这个文件夹 → 新建会话 |
   | 命令行工具 | 打开「终端」，输入 `cd ~/Documents/projects/<项目名>` 回车，再输入 `claude`、`codex`、`gemini`、`opencode` 或 `qwen` 回车 |

   一关一窗：第 1 关不在当前会话里做。

## B. 继续

1. **找项目**：当前文件夹有 `.ship/progress.md` 就是它。没有的话列出 `~/Documents/projects/*/.ship/progress.md` 里每个项目的「当前：」那一行，让学员选，并提醒学员用那个文件夹开新会话。
   **换了电脑、这台上没有项目文件夹**：先确认第 0 关在这台电脑上过了，再用 `gh repo list --limit 50` 找到项目，`gh repo clone <项目名> ~/Documents/projects/<项目名>` 取回来。密钥文件 `app/.env.local` 不在仓库里，按 `.env.example` 的名字重新配（能从 Vercel 取的用 `npx vercel@latest env pull`），取回后在 `app/` 里 `npm install`。
2. **核对实际状态**，不只信进度文件：
   ```bash
   cat .ship/progress.md; git status -s; git branch --show-current; git log --oneline -5
   git fetch -q && git status -sb | head -1                             # 显示 behind 说明别的电脑推过新内容：没有未提交的改动就 git pull --ff-only
   git config --local core.hooksPath || git config core.hooksPath .ship/hooks   # 换了电脑要重新挂上提交前检查
   cmp "$ZS/templates/project/.ship/hooks/pre-commit" .ship/hooks/pre-commit    # 不一样：Zero Ship 更新过检查规则
   ```
   进度说「模块 3 已合并」但 `main` 上没有对应提交、有没提交的改动、停在 feat 分支上——这些都要先说出来，问清楚再继续。提交前检查和模板不一样时，用模板覆盖并提交（`更新提交前检查`）；`git log -- .ship/hooks/pre-commit` 显示这个项目自己加过规则的，把新规则合进去，不直接覆盖。
3. **用三行话汇报**，有没解决的问题、没验证的部分或要花钱的事，加第四行放在最前面，不藏在后面：
   > 要留意：<坏消息或风险，没有就不写这行>
   > 现在在：第 N 关 · <关名>（<模块 x/y>）
   > 上次做到：<一句>
   > 下一步：<第一个动作>
4. **接着做**：调用这一关的 Skill（见下表）。「当前：」是「已完成全部关卡」时，照 `references/after-launch.md` 问反馈、定下一轮。开工前如果 `$ZS/my/rules.md` 存在，先读一遍（学员的个人规则，优先于默认做法）。

| 关卡 | Skill |
|---|---|
| 0 装备 | `ship-setup` |
| 1 想清楚 | `ship-prd` |
| 2 看得见 | `ship-design` |
| 3 拆得开 | `ship-plan` |
| 4 造出来 | `ship-build` |
| 5 验得住 | `ship-test` |
| 6 上线 | `ship-launch` |
| 7 守得住 | `ship-ops` |
| 8 沉淀 | `ship-learn` |

任何关卡要批量生成图片、视频、配音、文案时，调用 `ship-media`（先样后批）。设计相关有三件辅助 Skill：`ship-style`（第 2 关挑风格、出样张）、`ship-polish`（第 2/4/5 关视觉打分与打磨，80 分才交付）、`ship-motion`（交互手感与动效）。确认卡的写法和五个固定卡点模板见 `$ZS/docs/standards/confirm-card.md`。

## C. 更新 Zero Ship

```bash
cd "$ZS" && git status --porcelain && git fetch --tags; git describe --tags --abbrev=0; git describe --tags --abbrev=0 @{u}; git log --oneline HEAD..@{u}
```

先说清版本：「你现在是 vA，最新是 vB」（两次 `describe` 的结果；相同就说「已是最新版本，之后还有 N 处小改动」）。没有新提交就告诉学员已是最新，结束。

1. `my/` 和 `.ship/` 不入库，更新碰不到。除此之外如果有学员改过的文件，列出来，用确认卡问：A. 先存一份到 `my/backup-<日期>/` 再还原后更新（推荐）；B. 放弃这些改动；C. 先不更新。
2. `git pull --ff-only`，然后重跑 `bash "$ZS/.agents/skills/ship-setup/scripts/link-skills.sh"`（新增的关卡 Skill 要链接过去）和 `write-global-rules.sh`（同一个文件夹里，把最新的全局规则写进各个 AI）。两个都可以重复执行，不动学员自己的内容。
3. 用人话总结这次更新了什么：以 `$ZS/CHANGELOG.md` 里比当前版本新的几节（含「未发布」）为准，提交列表只作补充，不贴技术细节。有「需要你做」的，逐条带学员做完；跨了主版本（v1 → v2）的，先按那一节的迁移步骤处理正在做的项目，再说「继续」。

## 进度怎么记（`.ship/progress.md`）

格式见 workflow 1.5。由 AI 维护，学员不用手改。下面这些时刻必须写：

| 时刻 | 写什么 |
|---|---|
| 学员在 ✋ 卡点给出答复 | 「已完成」加一行：关卡、卡点、日期、对应文件；学员的选择和理由写进「决策记录」 |
| 一关结束 | 「当前：」改成下一关；清空「当前进行中」；提交（`更新进度：第 N 关完成`）并推送；按 `references/welcome.md`「每一关的亮点」用一句话指出学员这一关得到了什么；然后对学员说「本关已存档，请开一个新会话，说『继续』。」 |
| 中途要换会话（上下文用了一半左右、明显变慢、同一个错修了 2 次还没好） | 「当前进行中」写：目标 / 已做 / 未做 / 卡在哪 / 下一步第一个动作。写完提交，再提示学员开新会话 |
| 学员改了主意 | 决策记录加一行：日期、改成什么、为什么 |

日期一律写绝对日期（`2027-01-04`），不写「昨天」「下周」。
