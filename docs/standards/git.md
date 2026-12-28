# Git 规范

原则见 workflow 2.3。学员不用敲命令，这些都由 AI 执行；学员在 Fork 里看历史。

## 一、分支

- `main`：永远能跑、能上线。不直接在 `main` 上写功能。
- `feat/<功能名>`：每个功能一条，名字和 `docs/specs/<功能名>.md` 一致。做完合回 `main` 后删除（本地和 GitHub 上都删）。
- 例外：项目骨架、文档、进度更新这类不改代码的提交，可以直接提交到 `main`。
- 不用 worktree：Claude 桌面 App 新建会话时运行环境选 Local、Worktree 开关保持关闭；Codex（在 ChatGPT 桌面 App 里）运行位置选「本地」，不选「工作树」和「云端」；命令行直接在项目文件夹里启动。

## 二、提交

- 提交说明用中文，动词开头，说清改了什么，30 字以内：`新增预约提交表单`、`修复手机上按钮被遮挡`、`更新进度：第 1 关完成`。
- 在 feat 分支上可以随时提交存档，说明可以简单些；合回 `main` 时会压成一条。
- 每次提交都会经过 `.ship/hooks/pre-commit`。换电脑后如果检查没生效，执行 `git config core.hooksPath .ship/hooks`（`zero-ship` Skill「继续」时会自动检查）。

## 三、一个功能的完整流程

```bash
git switch main && git pull
git switch -c feat/<功能名>
# …写代码、自测、提交（可以多次）…
git push -u origin feat/<功能名>
gh pr create --fill --base main          # Vercel 会在这个 PR 上生成预览链接
# ✋④ 学员打开预览链接验收
gh pr merge --squash --delete-branch --subject "<一句话说清这个功能>"
git switch main && git pull
```

前提：第 4 关模块 1 已经把这个 GitHub 仓库连上 Vercel（Root Directory 设为 `app`，做法见 `ship-build`），之后每次推送都会自动部署。

用 PR 合并而不是本地合并：Vercel 自动给每个 PR 生成预览链接，学员验收看的就是它；合并记录也能在 GitHub 网页上查到。

合并后更新 `.ship/progress.md` 并提交。

**合并的署名**：`gh pr merge --squash` 生成的提交，作者是 GitHub 账号的**主邮箱**（`--author-email` 只认账号里已验证的邮箱）。仓库将来要公开、又不想露出私人邮箱时：

- **标准做法**：GitHub → Settings → Emails，勾选「Keep my email addresses private」，以后网页和命令行合并都用 `…@users.noreply.github.com`，照常用上面的 `gh pr merge`。这是学员自己的账号设置，AI 只提醒不代改。
- **备用**（学员暂时不想改设置时）：✋④ 已通过、PR 上的检查全绿之后，在本地合并：`git switch main && git merge --squash feat/<功能名> && git commit -m "<一句话>" && git push`，再 `gh pr close <编号> --comment "已在本地 squash 合并：<提交编号>" --delete-branch`。提交作者用本仓库 `git config user.email` 里设的那个。

## 四、回退

- **还没合并的功能不要了**：关掉 PR（`gh pr close --delete-branch`），删除本地分支。
- **已经合进 `main` 的功能要撤掉**：`git revert <提交编号>`，生成一条新的「撤销」提交。不用 `reset` 改写历史，`main` 上的历史只增不改。
- **回到某个旧版本看看**：在 Fork 里双击那条提交，看完切回 `main`。
- 回退前用人话说清：会撤掉哪些功能、线上会不会跟着变、数据会不会受影响，✋ 确认后再做。

## 五、红线

以下操作必须先确认（workflow 1.3），并且说清后果：

- 强制推送（`git push --force`）、改写 `main` 的历史
- 删除 GitHub 仓库、把仓库改成公开
- 删除还没合并的分支（里面的改动会丢）

## 六、提交前检查

提交前检查会拦住：`.env` 类密钥文件、私钥、常见平台的密钥格式、把密钥直接写在代码里的赋值、包含用户名的本机路径。被拦下时：

1. 密钥：移到 `.env.local`，代码里改用环境变量读取。
2. 本机路径：改成相对路径。
3. 如果密钥已经出现在聊天、截图或任何一次提交里，按 security.md 第五节作废换新，不是删掉提交就算了。

不用 `--no-verify` 绕过检查。确实是误报（比如文档里的示例写法），把示例改成明显的占位，如 `sk-<你的密钥>`。
