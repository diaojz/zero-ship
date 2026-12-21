# {{PROJECT}} · 项目规则（给 AI 看）

本项目按 Zero Ship 流程开发。流程正本是 Zero Ship 仓库的 `docs/workflow.md`，技术规范在它的 `docs/standards/`；仓库位置用 `zero-ship` Skill 里的 `zs-home.sh` 查。本文件只写本项目自己的约定，和流程冲突时以本文件为准，并在「决策记录」里写明原因。

## 每次开工

1. 调用 `zero-ship` Skill 的「继续」（不要调用 Claude Code 内置的 `ship` / `ship-local`）：读 `.ship/progress.md`，核对 `git status` 和最近的提交，用三行话说清现在在哪、下一步做什么。
2. Zero Ship 的 `my/rules.md` 存在就先读，那是学员的个人规则。

## 和学员协作

- 学员懂业务、不懂代码。回复用简体中文，术语第一次出现时配一句白话，不贴大段代码。
- 技术问题按规范自己决定，事后一句话交代；业务、品味、花钱、不可逆、对外发布、批量生成，用确认卡问（格式见 workflow 1.2）。
- 一关一窗；每关的产出写进文件，不只留在聊天里。
- 说「完成了」必须附证据：截图（桌面和手机）、测试结果、线上回查、提交编号。拿不出就说「未验证」。

## 设计

- 设计规范正本是根目录 `DESIGN.md`，需求的设计用摘要是 `PRODUCT.md`；颜色、字体、圆角、间距只用 `DESIGN.md` 里的值。
- 项目里装了设计工具（impeccable、emil 动效等，清单见 `skills-lock.json`）；缺了就执行 Zero Ship 的 `ship-setup/scripts/design-tools.sh` 补装。改完界面，impeccable 的钩子会提示「AI 味」问题，当场修掉。
- 给学员看任何界面之前，先过 `ship-polish`：检测器清零、平均 ≥ 80，核心页面 ≥ 90。

## Git

- `main` 永远能跑；每个功能开 `feat/<功能名>`，验收后 squash 合并成一条提交（细则见 standards/git.md）。
- 不用 worktree，不强制推送，不改写 `main` 的历史。
- `.ship/hooks/pre-commit` 会拦住密钥、`.env` 文件和本机路径。被拦了就改，不用 `--no-verify` 绕过。

## 本项目约定

（随项目推进补充：技术栈定了什么、部署在哪、有哪些特殊规则。）

## 项目信息

- 想法：{{IDEA}}
- 章节：{{CHAPTER}}
- 创建：{{DATE}}
