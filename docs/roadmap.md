# 建设路线

> Zero Ship 的建设分窗口推进，每个窗口完成一个里程碑。每个里程碑完成后要实际跑一遍，确认能用。

| # | 里程碑 | 内容 | 状态 |
|---|---|---|---|
| W1 | 顶层设计 | README、`docs/workflow.md`、`docs/research.md`、本路线图、AGENTS.md | ✅ 2026-12-20 |
| W2 | 第 0 关 + 总入口 | `ship` 总入口 Skill（新建项目 / 继续 / 更新 Zero Ship / 进度管理）；`ship-setup` 环境体检与工具安装；`templates/` 项目骨架；`docs/standards/`（技术栈、目录、Git、安全） | ✅ 2026-12-20 |
| W3 | 第 1 到 3 关 | `ship-prd`、`ship-design`、`ship-plan`；确认卡模板；`my/style-library/` 结构；先样后批的通用流程（`ship-media`） | ✅ 2026-12-20 |
| W4 | 第 4、5 关 | `ship-build`（模块循环、Codex 交叉审查）、`ship-test`（agent-browser 回归、安全六条） | 待做 |
| W5 | 第 6、7 关 | `ship-launch`（Vercel、Cloudflare、上线回查）、`ship-ops`（监控、备份、runbook）；国内上线分支说明 | 待做 |
| W6 | 第 8 关 + 参考库 | `ship-learn` 飞轮；`playbook/`：维护者的程序员视角工作流（从历史会话中提炼）、非程序员作者的工作流（等材料）、成功案例 | 待做 |
| W7 | 实战验收 | 用一个第一章的新手村项目把 0 到 8 关完整跑一遍，修问题；清理个人信息后公开到 GitHub；按需上线 ship.diaoye.org | 待做 |

## 每个里程碑的完成标准

- Skill 能在 Claude 桌面 App 里被正确触发，并且实际跑过一次。
- 文档和 Skill 的描述保持一致（以 workflow.md 为准）。
- 提交前扫描：不包含个人信息、本机路径、内网地址、私有工具名称。

## 维护者私有能力（不进开源版）

维护者本机的多模型调度、额度看板、本地模型、公司模型、私有中转站等能力，在开源版里统一作为**可选插槽**：文档只写「可以接入自己的多模型调度工具」，不写具体名称和地址。

## 待维护者提供

- [ ] 非程序员作者的分享材料（链接或文件）
- [x] GitHub 仓库放个人账号，暂设私有，公开时间待定
- [x] 作者署名「Diaoye」
