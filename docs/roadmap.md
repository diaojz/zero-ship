# 建设路线

> Zero Ship 的建设分窗口推进，每个窗口完成一个里程碑。每个里程碑完成后要实际跑一遍，确认能用。

| # | 里程碑 | 内容 | 状态 |
|---|---|---|---|
| W1 | 顶层设计 | README、`docs/workflow.md`、`docs/research.md`、本路线图、AGENTS.md | ✅ 2026-12-20 |
| W2 | 第 0 关 + 总入口 | `zero-ship` 总入口 Skill（新建项目 / 继续 / 更新 Zero Ship / 进度管理）；`ship-setup` 环境体检与工具安装；`templates/` 项目骨架；`docs/standards/`（技术栈、目录、Git、安全） | ✅ 2026-12-20 |
| W3 | 第 1 到 3 关 | `ship-prd`、`ship-design`、`ship-plan`；确认卡模板；`my/style-library/` 结构；先样后批的通用流程（`ship-media`） | ✅ 2026-12-20 |
| W4 | 第 4、5 关 | `ship-build`（模块循环、Codex 交叉审查）、`ship-test`（agent-browser 回归、安全六条） | ✅ 2026-12-20 |
| W5 | 第 6、7 关 | `ship-launch`（Vercel、Cloudflare、上线回查）、`ship-ops`（监控、备份、runbook）；国内上线分支说明 | ✅ 2026-12-20 |
| W6 | 第 8 关 + 参考库 | `ship-learn` 飞轮；`playbook/`：维护者的程序员视角工作流（从历史会话中提炼）、成功案例 | ✅ 2026-12-20（案例在 W7 产生） |
| W7 | 实战验收 | 用一个第一章的新手村项目把 0 到 8 关完整跑一遍，修问题；清理个人信息后公开到 GitHub；按需上线 ship.diaoye.org | 部分完成：✅ 第一章练手项目 zero-ship-site 用 Claude Code 跑通 0 到 8 关并上线 ship.diaoye.org（2026-12-21），发现的 15 个框架问题已回修；✅ 公开仓库（2026-12-21）；⬜ 三个 AI 在干净环境各跑一次（新电脑实测） |

## 每个里程碑的完成标准

- Skill 能在 Claude、Codex、Gemini CLI 里被正确触发，并且实际跑过一次。
- 文档和 Skill 的描述保持一致（以 workflow.md 为准）。
- 提交前扫描：不包含个人信息、本机路径、内网地址、私有工具名称。

## 维护者私有能力（不进开源版）

维护者本机的多模型调度、额度看板、本地模型、公司模型、私有中转站等能力，在开源版里统一作为**可选插槽**：文档只写「可以接入自己的多模型调度工具」，不写具体名称和地址。

## 待办

- [x] 公开仓库（2026-12-21），同日放开介绍页的搜索引擎收录
- [ ] 第二章实跑：用一个报名表 / 留言板练手项目把「只收集数据」的第二章走一遍 0 到 8 关
- [ ] 新电脑实测：找一台没装过 Zero Ship 的 Mac、用非维护者的 GitHub 账号，分别用 Claude、Codex、Gemini CLI 从 README 快速开始走完第 0 关（尽快完成）
- [x] GitHub 仓库放个人账号
- [x] 作者署名「Diaoye」
