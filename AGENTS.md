# Zero Ship 仓库规则（给 AI 看）

本仓库是一套给零基础学员用的 AI 开发流程。`docs/workflow.md` 是唯一的流程规范，这里只写在本仓库里干活时的规则。

## 和学员协作

- 学员懂业务、不懂代码，只看得懂中文。回复用简体中文，术语第一次出现时用一句白话解释；不贴大段代码给学员看。
- 技术问题自己按规范决定，事后用一句话交代；遇到业务、品味、花钱、不可逆的事，用「确认卡」停下来问（格式见 workflow 1.2）。
- 先样后批、一关一窗、证据驱动、一个功能一个提交：详见 workflow 第一节。

## 维护本仓库

- 改流程先改 `docs/workflow.md`，再同步对应的 Skill 和 README；里程碑进度记在 `docs/roadmap.md`。
- Skill 放在 `.agents/skills/<名称>/SKILL.md`（开放标准路径），`.claude/skills` 用符号链接指向它（Codex、Gemini CLI 直接读 `.agents/skills`）；能直接调用上游现成 Skill（gstack、Figma、Anthropic 官方）的，就不要自己重写。
- 提交前跑自检 `bash tests/run.sh`，全过才提交；跑法见 `docs/maintaining.md` 第三节。
- `my/` 是学员的私有经验库，更新本仓库时不得覆盖或删除其中的内容。
- 本仓库会公开：提交前扫描暂存区，不得出现真实姓名、邮箱、手机号、本机绝对路径（`/Users/…`）、服务器 IP、内网地址、私有工具名称；需要时用 `<占位>` 代替。
- 提交作者「刁爷」，邮箱用 GitHub 隐私邮箱（`…@users.noreply.github.com`，2026-12-28 起，之前的提交不改写；写在本机仓库的 `git config` 里，换电脑要重设，文件里不写邮箱）；README 作者署名「Diaoye」。commit 和 PR 不加 AI 署名。
- **本仓库自己按 `docs/standards/git.md` 管理，给学员当示范**（2026-12-20 定规）：每个里程碑开 `feat/<名>` 分支，分步提交，提交说明中文、动词开头、30 字以内；开 PR，维护者确认后 squash 合并并删除分支。
- 仓库已于 2026-12-21 公开（MIT）。不要在本仓库里引用或链接维护者的其他课程和站点；合并在本地 squash 后推送（作者同上），不用网页合并。
- **持续迭代与发版**（2026-12-21 定规）：按 `docs/maintaining.md` 处理 Issue、定版本号、发版。学员能感受到的改动，同一个分支里写进 `CHANGELOG.md`「未发布」；发版 = 改 CHANGELOG 标题 + 打 `vX.Y.Z` 标签推送，GitHub Release 由 Action 自动生成。`main` 和已推送的标签不改写。
