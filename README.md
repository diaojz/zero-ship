# Zero Ship · 从零上线

[在线介绍页](https://ship.diaoye.org) · [快速开始](#快速开始) · [完整流程](docs/workflow.md) · [实战案例](playbook/cases/zero-ship-site.md) · [建设路线](docs/roadmap.md)

![一个想法沿着关卡走到上线](docs/images/hero.webp)

> 不会写代码，也能用 AI 把想法做成一个拿得出手的完整产品。
> 前端、后端、数据库、上线、运维，按关卡一关一关打通——每一关都有标准、有存档、有人把关。

**当前状态**：`v0.9` · 全流程规范与 0–8 关 Skill 已完成，首个实战项目 [zero-ship-site](playbook/cases/zero-ship-site.md)（即 [ship.diaoye.org](https://ship.diaoye.org)）已用 Claude Code 跑通全部关卡；下一步将在全新 Mac 环境分别实测 Claude、Codex、Gemini CLI，见 [建设路线](docs/roadmap.md)。  
**适用范围**：macOS · Claude / Codex / Gemini CLI · 作者 Diaoye · MIT License

---

## 这是什么

Zero Ship 是一套放进 AI 里就能用的**产品开发流程**。把它克隆到电脑上，用你常用的 AI（Claude、Codex、Gemini CLI 都行）打开，说一句「我想做一个 ××」，AI 就会按 0 到 8 关带你一路做到上线：

![0 到 8 关的路线，插旗的是需要你确认的关](docs/images/levels-map.webp)

| 关卡 | 一句话 | AI 干什么 | 你干什么 | 留下什么 |
|---|---|---|---|---|
| 0 装备 | 把工具和账号配齐 | 检查环境、装工具、写配置 | 注册账号、点授权 | 环境体检报告 |
| 1 想清楚 | 把一句话想法变成需求文档 | 一题一题问你，写 PRD | 回答问题，✋确认需求 | `docs/prd.md` |
| 2 看得见 | 先看到样子再动工 | 找参考、出设计规范和可点的原型 | 挑风格，✋确认设计 | `docs/design.md`、原型 |
| 3 拆得开 | 定技术方案，拆成小模块 | 选型、画架构、排开发计划 | 看「人话版」方案，✋确认范围 | `docs/plan.md` |
| 4 造出来 | 一个模块一个模块地做 | 写代码、自测、自查、提交 | 打开预览点一点，✋逐个验收 | 代码 + 每个功能一个提交 |
| 5 验得住 | 全面测试和安全检查 | 跑回归测试、过安全清单 | 看报告 | 测试报告 |
| 6 上线 | 绑域名，正式发布 | 配部署、配域名、上线后回查 | ✋确认发布 | 线上地址 |
| 7 守得住 | 上线后不出事 | 配监控、备份、告警 | 收到告警时拍板 | 运维手册 |
| 8 沉淀 | 这次的经验下次直接用 | 整理踩坑、更新规则和 Skill | 确认哪些值得留下 | `my/` 经验库 |

![确认卡：AI 给出选项，你点一个](docs/images/confirm-card.webp)

✋ 是**人工确认卡点**：AI 会停下来，用人话说清「做了什么、要你决定什么」，并给出推荐选项。你确认后它才继续，其余技术活全部交给它。

### 由浅入深：三章，同一套关卡

关卡不变，项目难度逐章递增。每一章都完整走一遍 0→8 关：

![三章由浅入深](docs/images/chapters.webp)

| 章节 | 练手项目 | 新学会的东西 |
|---|---|---|
| 第一章 新手村 | 个人主页 / 活动落地页（纯前端） | 完整走通一次流程：需求 → 设计 → 提交 → 上线 → 域名 |
| 第二章 进阶 | 报名表、留言板、问卷（访客直接提交，只有你在 Supabase 后台查看和导出） | 数据表、服务端校验、防刷、安全和备份 |
| 第三章 毕业 | 你自己的真实产品（按需加登录、付费、多模态或手机 App） | 模块拆分、多 AI 协作、监控运维、经验沉淀 |

每过一关，进度都会写入项目里的 `.ship/progress.md`。关掉窗口或换台电脑，说一句「继续」就能无缝接上。

---

## 快速开始

> **开始前确认三件事**，其余准备工作都交给第 0 关：
>
> 1. **一台 Mac**。暂不支持 Windows 和 Linux。
> 2. **一个能正常使用的 AI**，任选其一：**Claude**（桌面 App 或 Claude Code）、**Codex**（App 或命令行）、**Gemini CLI**。它们一般需要付费订阅，或有每天的用量上限，价格以各家官网为准。这是用 Zero Ship 唯一固定要花的钱。
> 3. **能正常打开 github.com 和 vercel.com**。代码存在 GitHub，网站发布在 Vercel，两个账号都免费，第 0 关会带你注册。
>
> 第一章的项目每月 0 元；以后要买域名、用付费服务，AI 都会先报价、等你点头。

1. 打开你的 AI，新建一个会话，把下面这段话发给它：
   ```
   帮我把 https://github.com/diaojz/zero-ship 克隆到 ~/Documents/zero-ship。克隆好后告诉我怎么用这个文件夹开新会话。
   ```
2. 按下表用 `~/Documents/zero-ship` 这个文件夹开一个新会话，说「开始第 0 关」：

   | 你用的 AI | 怎么用一个文件夹开新会话 |
   |---|---|
   | Claude 桌面 App | Code 页 → 新建会话 → 选这个文件夹（Worktree 开关保持关闭） |
   | Codex App | 新建任务 → 选这个文件夹 → 选 Local 模式（不选 Worktree） |
   | 命令行（Claude Code / Codex / Gemini CLI） | 打开「终端」，输入 `cd ~/Documents/zero-ship` 回车，再输入 `claude`、`codex` 或 `gemini` 回车 |

3. AI 会先做环境体检：检查 Git、Node.js、GitHub 账号等，缺什么就带你装什么。
4. 体检通过后，同样用 `~/Documents/zero-ship` 开一个新会话，说「我想做一个 ××」，正式进入第 1 关。

以后每次开工，用你的项目文件夹开新会话（做法同上表），说「继续」，AI 会读进度，告诉你当前在哪一关、下一步做什么。

### 卡住了怎么办

1. 把报错原文或截图发给你的 AI，说「帮我看看」。Zero Ship 要求它先查原因再动手；同一个问题试 2 次还不行，它会停下来用人话告诉你卡在哪。
2. 还是解决不了，到本仓库的 [Issues](https://github.com/diaojz/zero-ship/issues/new/choose) 选「卡住求助」，写清在第几关、用的哪个 AI、报错原文。可以让 AI 帮你整理，发之前请它去掉密钥、邮箱等个人信息。
3. 觉得流程哪里不合理，选「改进建议」。第 8 关整理出的 `my/feedback/` 也可以直接贴进来。

---

## 五条铁律

![你拍板，AI 动手](docs/images/roles.webp)

1. **先确认再动手**：需求、设计、方案、发布这几个节点，必须你点头才往下走。
2. **先样后批**：出图、出视频、出配音，一律先出 1 张或 1 条给你看，确认后再批量生成。
3. **一关一窗**：每关结束把要点存进文件，然后开新窗口。上下文干净，AI 才不会变慢、忘事。
4. **一个功能一个提交**：每个功能都能单独回退，随时回到任何一个能跑的版本。
5. **AI 说做完了不算**：必须拿出证据（截图、测试结果、线上回查），你再亲手点一遍。

---

## 它是怎么做到的

Zero Ship 不是新的 AI，也不是一键生成网站的工具。它是写给 AI 的一套工作手册：把规矩放在它每次都读得到的地方，把进度写进文件，把能自动检查的事交给脚本（也可直接看在线版 [工作原理](https://ship.diaoye.org/#how)）。

**11 个 Skill，各管一段**：`zero-ship` 总入口听懂你的话，再调用对应的关卡 Skill 干活；需要图片、视频或配音时，按需调用 `ship-media`。

![Skill 关系图：总入口连接 0 到 8 关，ship-media 按需调用](docs/images/skill-map.svg)

**说一句「继续」，AI 是这样接上的**：读进度和文件 → 进当前关的 Skill → 把产出写进文件 → 需要你决定时发确认卡 → 存档，进入下一关或开新窗口。

![调用流程图：说继续之后的调用链和确认卡分支](docs/images/flow.svg)

**你拍板，AI 干活，中间隔着一张确认卡**：业务、品味、花钱、发布由你定；技术、代码、测试、部署交给 AI。五个固定确认点、四类红线动作，遇到一定先问你。

![分工图：你负责业务判断，AI 负责技术执行，中间是确认卡、五个确认点和四类红线动作](docs/images/roles.svg)

---

## 多个 AI 怎么配合

主线只需要一个主力 AI，其余角色按需加入，各干最擅长的事：

| 角色 | 谁来当 | 什么时候用 |
|---|---|---|
| **主力**：规划、写代码、操作电脑 | Claude、Codex、Gemini CLI 任选一个，用你最顺手的 | 全程 |
| **第二意见**：交叉审查、出图 | 主力之外的另一个 AI（常用 Codex）；没有的话，主力会开一个只读「分身」来审 | 第 3 关审方案、第 4 关审代码、第 2 关出图 |
| **调研员**：查最新资料、读超长文档 | Gemini（或主力自己联网查） | 第 1 关查竞品、第 3 关查选型 |
| **视听**：视频、配音、音效 | Grok Imagine | 产品需要视频或音频素材时 |

规则只写一份：项目里的 `AGENTS.md` 是正本，`CLAUDE.md` 和 `GEMINI.md` 都指向它；Skill 放在 `.agents/skills/`，`.claude/skills` 软链接到它（Codex、Gemini CLI 直接读 `.agents/skills`），确保几个 AI 读到同一套规矩。

---

## 仓库结构

```
zero-ship/
├── README.md              ← 你正在看的这份
├── AGENTS.md              ← 给 AI 看的总规则（CLAUDE.md / GEMINI.md 指向它）
├── docs/
│   ├── workflow.md        ← 标准开发流程：每一关的细则（核心文档）
│   ├── research.md        ← 调研依据：为什么这样设计，参考了谁
│   ├── roadmap.md         ← 本仓库的建设进度
│   ├── images/            ← README 配图与流程图
│   └── standards/         ← 规范：技术选型、目录结构、Git、安全
├── .agents/skills/        ← 所有 Skill（开放标准路径，多个 AI 读同一份）
│   ├── zero-ship/         ← 总入口：新建项目、说「继续」接着做、更新 Zero Ship、维护进度
│   ├── ship-setup/        ← 第 0 关 装备：环境体检、装工具、Hello 部署演练
│   ├── ship-prd/          ← 第 1 关 想清楚：一问一答写成需求文档
│   ├── ship-design/       ← 第 2 关 看得见：设计规范 + 可点的原型
│   ├── ship-plan/         ← 第 3 关 拆得开：技术方案、模块清单、费用
│   ├── ship-build/        ← 第 4 关 造出来：逐模块开发、自测、提交
│   ├── ship-test/         ← 第 5 关 验得住：回归测试、安全清单
│   ├── ship-launch/       ← 第 6 关 上线：部署、绑域名、上线回查
│   ├── ship-ops/          ← 第 7 关 守得住：监控、备份、运维手册
│   ├── ship-learn/        ← 第 8 关 沉淀：踩坑与经验写回规则和 Skill
│   └── ship-media/        ← 素材生成：出图、视频、配音，先做 1 个样再批量
├── templates/             ← 新项目骨架（project/）和全局规则片段（global/）
├── playbook/              ← 参考库：程序员视角工作流、实战案例
└── my/                    ← 你自己的经验库，更新本仓库时不会被覆盖
```

![做项目、存经验、下一个更快](docs/images/flywheel.webp)

每个项目做完，第 8 关会把踩过的坑和好用的做法存进 `my/`，下一个项目直接用上。

**更新**：对 AI 说「更新 Zero Ship」，AI 会拉取最新版本，你在 `my/` 里沉淀的内容不会被覆盖。

---

## 致谢与参考

设计参考了 Anthropic 的 Claude Code 最佳实践，以及 [gstack](https://github.com/garrytan/gstack)、[Compound Engineering](https://github.com/EveryInc/compound-engineering-plugin)、[Superpowers](https://github.com/obra/superpowers)、[GitHub Spec Kit](https://github.com/github/spec-kit) 等开源项目。详细依据和取舍见 [docs/research.md](docs/research.md)。

## License

MIT
