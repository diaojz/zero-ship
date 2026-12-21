# Zero Ship · 从零上线

[在线介绍页](https://ship.diaoye.org) · [快速开始](#快速开始) · [常见问题](#常见问题) · [完整流程](docs/workflow.md) · [实战案例](playbook/cases/zero-ship-site.md) · [建设路线](docs/roadmap.md) · [更新记录](CHANGELOG.md)

![一个想法沿着关卡走到上线](docs/images/hero.webp)

> 不会写代码，也能跟着 AI 把第一个项目做出来、发上线。你决定做什么、好不好用、什么时候发布；AI 负责写代码和测试，每一关都留下看得见、查得到的成果。界面不好看、太像 AI 模板的页面不会交到你手上——每个交付物都先过视觉验收。

| 适合谁 | 你需要准备 | 第一个练手项目 |
|---|---|---|
| 懂业务、不会写代码，想亲手把想法做成网站的人 | 一台 Mac + 一个 AI（Claude / Codex / Gemini CLI 任选） | 个人主页或活动页，免费方案就能上线 |

**当前状态（`v0.10`）**：第 0–8 关的流程和 Skill（给 AI 的分关操作手册）已齐备，[首个实战项目](playbook/cases/zero-ship-site.md)已用 Claude Code 跑完全程并上线。用 Codex、Gemini CLI 跑全程的实测还在进行（见[建设路线](docs/roadmap.md)），遇到问题欢迎[反馈](#卡住了怎么办)。

---

## 这是什么

Zero Ship 是一套写给 AI 的**产品开发手册**，带零基础的你把一个想法走完全程：说清需求、做出设计、开发测试、发布上线，再到维护和复盘。

它不是新的 AI，也不是一键生成网站的工具：你照常和自己的 AI 聊天，AI 照着手册一关一关带你做，遇到要你拍板的地方就停下来问。不必一开始就做复杂产品，先做一个展示页，再试着收集报名，最后按需要加登录或付费。

### 0 到 8 关

![0 到 8 关的路线，插旗的是需要你确认的关](docs/images/levels-map.webp)

| 关卡 | 一句话 | AI 干什么 | 你干什么 | 留下什么 |
|---|---|---|---|---|
| 0&nbsp;装&#8288;备 | 把工具和账号配齐 | 检查环境、装工具、<br>写配置 | 注册账号、点授权 | 环境体检报告 |
| 1&nbsp;想&#8288;清&#8288;楚 | 把一句话想法<br>变成需求文档 | 一题一题问你，写 PRD | 回答问题，✋确认需求 | `docs/prd.md` |
| 2&nbsp;看&#8288;得&#8288;见 | 先看到喜欢的样子<br>再动工 | 访谈品味、出风格样张、<br>写设计规范、做高保真原型 | 挑风格，✋确认设计 | `DESIGN.md`、<br>`design-review.md`、原型 |
| 3&nbsp;拆&#8288;得&#8288;开 | 定技术方案，<br>拆成小模块 | 选型、画架构、<br>排开发计划、算费用 | 看「人话版」方案，<br>✋确认范围和费用 | `docs/plan.md` |
| 4&nbsp;造&#8288;出&#8288;来 | 一个模块<br>一个模块地做 | 写代码、自测、<br>自查、提交 | 打开预览点一点，<br>✋逐个验收 | 代码 +<br>每个功能一个提交 |
| 5&nbsp;验&#8288;得&#8288;住 | 全面测试<br>和安全检查 | 跑回归测试、<br>过安全清单 | 看报告 | 测试报告 |
| 6&nbsp;上&#8288;线 | 绑域名，正式发布 | 配部署、配域名、<br>上线后回查 | ✋确认发布 | 线上地址 |
| 7&nbsp;守&#8288;得&#8288;住 | 上线后不出事 | 配监控、备份、告警 | 收到告警时拍板 | 运维手册 |
| 8&nbsp;沉&#8288;淀 | 这次的经验<br>下次直接用 | 整理踩坑、<br>更新规则和 Skill | 确认哪些值得留下 | `my/` 经验库 |

✋ 是**人工确认卡点**：AI 会停下来，用人话说清「做了什么、要你决定什么」，并给出推荐选项。你回复 A、B 或直接说想法，它才继续；除此之外的技术活都由它完成。

![确认卡示例：第 2 关设计确认，AI 给出推荐选项 A 和选项 B，你回复 A，它存档后继续](docs/images/confirm-card.svg)

### 三章由浅入深

关卡不变，项目难度逐章递增。每一章都完整走一遍 0→8 关：

![三章由浅入深](docs/images/chapters.webp)

| 章节 | 练手项目 | 新学会的东西 |
|---|---|---|
| 第一章 新手村 | 个人主页 / 活动落地页（纯前端） | 完整走通一次流程：需求 → 设计 → 提交 → 上线 → 域名 |
| 第二章 进阶 | 报名表、留言板、问卷（访客直接提交，只有你在 Supabase 后台查看和导出） | 数据表、服务端校验、防刷、安全和备份 |
| 第三章 毕业 | 你自己的真实产品（按需加登录、付费、多模态或手机 App） | 模块拆分、多 AI 协作、监控运维、经验沉淀 |

---

## 快速开始

### 开始前准备

确认三件事即可，其余准备工作都交给第 0 关：

1. **一台 Mac**：暂不支持 Windows 和 Linux。
2. **一个能正常使用的 AI**（任选其一）：**Claude**（桌面 App 或 Claude Code）、**Codex**（App 或命令行）、**Gemini CLI**（终端工具）。费用和用量限制以各家说明为准。
3. **能正常打开 github.com 和 vercel.com**：GitHub 用来存代码，Vercel 用来发布网站；第 0 关会带你注册或登录。

### 五步跑起来

1. 打开你的 AI，新建一个会话（Claude 桌面 App 要在 Code 页新建，普通聊天页不能操作电脑），把下面这段话发给它：
   ```
   帮我把 https://github.com/diaojz/zero-ship 克隆到 ~/Documents/zero-ship。克隆好后告诉我怎么用这个文件夹开新会话。
   ```
   > 全新的 Mac 第一次克隆时，可能弹窗提示安装「命令行开发者工具」，点「安装」，等几分钟装完再让 AI 重试即可。
2. 按下表用 `~/Documents/zero-ship` 这个文件夹开一个新会话，说「开始第 0 关」：

   | 你用的 AI | 怎么用一个文件夹开新会话 |
   |---|---|
   | Claude 桌面 App | Code 页 → 新建会话 → 选这个文件夹（Worktree 开关保持关闭） |
   | Codex App | 新建任务 → 选这个文件夹 → 选 Local 模式（不选 Worktree） |
   | 命令行（Claude Code / Codex / Gemini CLI） | 打开「终端」，输入 `cd ~/Documents/zero-ship` 回车，再输入 `claude`、`codex` 或 `gemini` 回车 |

3. AI 会先做环境体检：检查 Git、Node.js、GitHub 账号等，缺什么就带你装什么。中间有一步要你在「终端」里粘贴一行命令、输入开机密码（输入时屏幕不显示，是正常的），AI 会提前提醒。
4. 第 0 关的发布演练跑通后，回到 `~/Documents/zero-ship` 开一个新会话，说「我想做一个个人主页」（也可以换成你的想法）。AI 会帮你选项目名称和章节，在 `~/Documents/projects/` 下建好项目文件夹。
5. 用**新建的项目文件夹**开一个新会话，说「继续」，从第 1 关开始。

**下次接着做**：每过一关，AI 都会把进度写进项目里的 `.ship/progress.md`。以后每次开工，都用项目文件夹开新会话、说「继续」，AI 会先告诉你现在在哪一步。常用的几句话：

| 你说 | AI 做 |
|---|---|
| 「继续」 | 读进度，核对实际状态，接着做 |
| 「现在到哪了」 | 汇报进度和下一步 |
| 「这里不对 / 不好看」 | 问清哪里不对，回到对应的关卡修改 |
| 「加个功能」 | 先补需求和计划，再动手，不直接写代码 |
| 「回到昨天那版」 | 说明回退会影响什么，你确认后回退 |
| 「网站打不开了」 | 按运维手册排查 |
| 「更新 Zero Ship」 | 告诉你这次更新了什么，再拉取最新版本，不动你的 `my/` |

### 卡住了怎么办

1. 把报错原文或截图发给你的 AI，说「帮我看看」。Zero Ship 要求它先查原因再动手；同一个问题试 2 次还不行，它会停下来用人话告诉你卡在哪。
2. 还是解决不了，到 GitHub 的[问题反馈页](https://github.com/diaojz/zero-ship/issues/new/choose)选「卡住求助」，写清在第几关、用的哪个 AI、看到什么报错。
3. 觉得流程哪里不合理，选「改进建议」。可以从 `my/feedback/` 摘取相关内容，但不要直接贴整份记录。

> 反馈是公开的。发出前，记得从文字和截图里去掉密钥、邮箱和私有项目链接。

---

## 常见问题

**要花多少钱？**
唯一的必需开销是 AI 本身的订阅或用量费（以各家说明为准），其余大多可以 0 元起步：

- **网站发布**：第一章用 Vercel 免费方案和它给的默认网址，0 元上线。
- **自己的域名**：可选，第 6 关再买，常见后缀每年几十元起，AI 先报价、你确认再买。
- **数据库**：第二章用的 Supabase 有免费额度。
- **图片、视频、配音**：可选，产品需要时才用。视频和配音用 Grok，要另开订阅或按秒付费，出图也可能按量收费；一律先出 1 个样，你点头才批量做。

每个项目在第 3 关都会给你一张费用表。

**要多久？**
[首个实战案例](playbook/cases/zero-ship-site.md)用两天走完了 0–8 关。第一次做会慢一些，好在进度都存在文件里，每关都可以分几次做完，隔几天再说「继续」也接得上。

**完全不会命令行，可以吗？**
可以。用 Claude 或 Codex 的桌面 App，全程在对话框里说话就行。整个过程只有第 0 关装 Homebrew 时，要你在「终端」里粘贴一行命令、输入开机密码，AI 会一步步告诉你。

**AI 会不会乱动我的电脑或乱花钱？**
花钱、删除或覆盖、对外发布、批量生成这四类动作，不管在哪一关都必须先发确认卡等你同意。第 0 关装的工具都不用付费，开装前也会先问你；遇到装不上的情况，AI 不会去改系统设置、关安全选项或强行安装。

**做坏了能回去吗？**
能。每个功能单独一个提交（相当于一个存档点），说「回到昨天那版」就能退回去。第 0 关还会装一个叫 Fork 的图形软件（可一直免费试用，偶尔弹出购买提示，点关闭即可），你可以像翻相册一样看每一次改了什么。

**代码和网站归谁？**
归你。代码在你自己 GitHub 账号下的私有仓库里，网站部署在你自己的 Vercel 账号里，不依赖 Zero Ship，也不被哪个平台锁住。

**国内的访客能打开吗？**
默认部署在海外（Vercel），好处是免备案、当天上线，代价是国内访问速度不一定稳定。产品主要给国内用户用、要在微信里频繁打开，或者要接微信支付、小程序这类只对国内开放的服务时，可以在第 3 关选「国内上线」：需要先办 ICP 备案（通常要几周），细节见[国内上线说明](docs/standards/china-deploy.md)。第一次做项目不建议走这条路。

**能做手机 App 或小程序吗？**
手机 App 放在第三章，用 Expo 做，可以和网页共用同一个数据库。微信小程序要走国内主体和备案，目前没有专门的流程。

**中途能换一个 AI 吗？**
能。进度和规则都存在项目文件里，Claude、Codex、Gemini CLI 读的是同一套。换了 AI 以后，用同一个项目文件夹开新会话，说「继续」就行。

**为什么老让我开新会话？**
AI 一次能记住的内容有限，聊得越久越容易变慢、忘事。所以每关结束会把要点存进文件，再开一个干净的新会话接着做，这就是下面说的「一关一窗」。

<details>
<summary><b>名词小抄</b>：文档里出现的几个词是什么意思</summary>

| 词 | 白话 |
|---|---|
| Skill | 给 AI 的分关操作手册，AI 到了哪一关就读哪一本 |
| PRD | 需求文档：做给谁、做哪些页面、怎样算做对、这次不做什么 |
| 原型 | 能点的样子货，看着像成品，但还没有真功能 |
| 仓库 / GitHub | 存代码的地方，每一次改动都留有记录 |
| 提交（commit） | 一个存档点，随时可以退回去 |
| 部署 / Vercel | 把代码变成别人能打开的网站 / 帮你做这件事的服务 |
| 预览链接 | 正式上线前只给你自己看的临时网址，用来验收 |
| 域名 | 网站的门牌号，例如 `ship.diaoye.org` |
| Supabase | 存数据的后台，第二章收报名、留言时才用 |
| 终端 | Mac 自带的输入命令的 App，按 ⌘ + 空格 搜「终端」就能打开 |

</details>

---

## 它是怎么运作的

Zero Ship 把规矩放在 AI 每次都读得到的地方，把进度写进文件，把能自动检查的事交给脚本（也可看在线版[工作原理](https://ship.diaoye.org/#how)）。

### 五条铁律

1. **先确认再继续**：需求、设计、方案、每个模块的验收和正式发布，都要你点头。
2. **先样后批**：出图、出视频、出配音，一律先出 1 张或 1 条给你看，确认后再批量生成。
3. **一关一窗**：每关结束把要点存进文件，然后开新会话。上下文干净，AI 才不会变慢、忘事。
4. **一个功能一个提交**：每个功能都能单独回退，随时回到任何一个能跑的版本。
5. **AI 说做完了不算**：必须拿出证据（截图、测试结果、线上回查），你再亲手点一遍。

### 架构与调用流程

**15 个 Skill，各管一段**：`zero-ship` 总入口听懂你的话，再调用对应的关卡 Skill 干活；需要图片、视频或配音时，按需调用 `ship-media`；想把界面做到好看、顺手，用设计四件套 `ship-style`（找风格）、`ship-ui`（零件与交互）、`ship-motion`（动效手感）、`ship-polish`（检测、打分与打磨）。

**界面好看，是有一条流水线管着的**。AI 不加引导写出来的页面通常只有 60 分：紫色渐变、卡片套卡片、默认表单，一看就是「AI 做的」。Zero Ship 把设计拆成七步，每一步都接上当下最好的开源工具：

| 步 | 你看到的 | 背后的工具（GitHub 星标，2026-12-21） |
|---|---|---|
| ① 说感觉、② 找参照 | 贴一个喜欢的网址，自动量出它的配色字体；说不出来就从真实品牌网站里挑最像的 | [dembrandt](https://github.com/dembrandt/dembrandt)（4k）、134 个品牌设计规范（[awesome-design-md](https://github.com/VoltAgent/awesome-design-md)，143k） |
| ③ 看样张 | 2–3 张接近成品、真正不同的样张对比；想自己调，拖滑块就行 | [ui-ux-pro-max](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill)（166k）、[花叔Design](https://github.com/alchaincyf/huashu-design)（33k）、[tweakcn](https://github.com/jnsahaj/tweakcn)（11k）；可选 Claude Design / Google Stitch 多出几版草稿 |
| ④ 定规范 | 一份通用格式的 `DESIGN.md`，AI 照着写，不再临场乱编颜色；中文字体选好、不拖慢页面 | [Google DESIGN.md 规范与校验工具](https://github.com/google-labs-code/design.md)（30k）、中文字体指南 |
| ⑤ 用好零件 | 弹窗、下拉、提示都好用，空 / 出错 / 成功都有样子 | [shadcn/ui](https://github.com/shadcn-ui/ui)（131k）、[addyosmani/agent-skills](https://github.com/addyosmani/agent-skills)（126k）、[React Bits](https://github.com/DavidHDev/react-bits)（55k）、[Magic UI](https://github.com/magicuidesign/magicui)（24k）；想要「哇」再加 [GSAP](https://github.com/greensock/gsap-skills) |
| ⑥ 调手感 | 按下就有反馈，动得克制不廉价 | [Emil Kowalski 的设计工程 Skill](https://github.com/emilkowalski/skills)（67k） |
| ⑦ 挑毛病 | 三个检测器自动抓「AI 味」和规范错误，100 分制打分，80 分才给你看 | [impeccable](https://github.com/pbakaus/impeccable)（129k）、[hallmark](https://github.com/Nutlope/hallmark)（72k）、[taste-skill](https://github.com/Leonxlnx/taste-skill)（132k）、[unslop](https://github.com/heydamir/unslop)（32k） |
| + 记口味 | 你说过一次「不好看」，下个项目自动避开 | `my/` 经验库 + learn-taste |

纯资料内置在 `.agents/design-kit/`；工具类的（impeccable、Emil 动效等）在你建新项目时自动用官方安装器装进项目文件夹，跟着上游更新。

![Skill 关系图：总入口连接 0 到 8 关，ship-media 按需调用](docs/images/skill-map.svg)

**说一句「继续」，AI 是这样接上的**：读进度和文件 → 进当前关的 Skill → 把产出写进文件 → 需要你决定时发确认卡 → 存档，进入下一关时开新会话。

![调用流程图：说继续之后的调用链和确认卡分支](docs/images/flow.svg)

**你拍板，AI 干活，中间隔着一张确认卡**：业务、品味、花钱、发布由你定；技术、代码、测试、部署交给 AI。五个固定确认点、四类红线动作，遇到一定先问你。

![分工图：你负责业务判断，AI 负责技术执行，中间是确认卡、五个确认点和四类红线动作](docs/images/roles.svg)

### 多个 AI 怎么配合

主线只需要一个主力 AI，其余角色按需加入，各干最擅长的事：

| 角色 | 谁来当 | 什么时候用 |
|---|---|---|
| **主力**：规划、写代码、操作电脑 | Claude、Codex、Gemini CLI 任选一个，用你最顺手的 | 全程 |
| **第二意见**：交叉审查、出图 | 主力之外的另一个 AI（常用 Codex）；没有的话，主力会开一个只读「分身」来审 | 第 2 关出图、第 3 关审方案、第 4 关审代码 |
| **调研员**：查最新资料、读超长文档 | Gemini（或主力自己联网查） | 第 1 关查竞品、第 3 关查选型 |
| **视听**：视频、配音、音效 | Grok Imagine（收费，用到再开） | 产品需要视频或音频素材时 |

换哪个 AI 都读同一套规矩：规则只写一份 `AGENTS.md`，Skill 只放一份在 `.agents/skills/`，其余 AI 的入口文件都指向它们。

---

## 仓库结构与更新

```
zero-ship/
├── README.md              ← 你正在看的这份
├── CHANGELOG.md           ← 更新记录：每一版改了什么
├── AGENTS.md              ← 给 AI 看的总规则（正本）
├── CLAUDE.md / GEMINI.md  ← 只指向 AGENTS.md，不单独维护
├── docs/
│   ├── workflow.md        ← 标准开发流程：每一关的细则（核心文档）
│   ├── research.md        ← 调研依据：为什么这样设计，参考了谁
│   ├── roadmap.md         ← 本仓库的建设进度
│   ├── maintaining.md     ← 维护与发版：反馈怎么处理、版本号怎么定
│   ├── images/            ← README 配图与流程图
│   └── standards/         ← 规范：技术选型、目录结构、Git、安全、国内上线
├── .agents/skills/        ← 所有 Skill（开放标准路径，多个 AI 读同一份；.claude/skills 链接到这里）
│   ├── zero-ship/         ← 总入口：新建项目、说「继续」接着做、更新 Zero Ship、维护进度
│   ├── ship-setup/        ← 第 0 关 装备：环境体检、装工具、Hello 部署演练
│   ├── ship-prd/          ← 第 1 关 想清楚：一问一答写成需求文档
│   ├── ship-design/       ← 第 2 关 看得见：设计规范 + 高保真原型
│   ├── ship-style/        ← 设计辅助：品味访谈、品牌参照、高完成度样张
│   ├── ship-ui/           ← 设计辅助：零件（shadcn/ui + 亮点组件）、五种状态、高光时刻
│   ├── ship-motion/       ← 设计辅助：交互手感与动效（默认 L1/L2）
│   ├── ship-polish/       ← 设计辅助：检测器清零 + 100 分制打分（80 及格 / 90 目标）
│   ├── ship-plan/         ← 第 3 关 拆得开：技术方案、模块清单、费用
│   ├── ship-build/        ← 第 4 关 造出来：逐模块开发、自测、提交
│   ├── ship-test/         ← 第 5 关 验得住：回归测试、安全清单
│   ├── ship-launch/       ← 第 6 关 上线：部署、绑域名、上线回查
│   ├── ship-ops/          ← 第 7 关 守得住：监控、备份、运维手册
│   ├── ship-learn/        ← 第 8 关 沉淀：踩坑与经验写回规则和 Skill
│   ├── ship-media/        ← 素材生成：出图、视频、配音，先做 1 个样再批量
│   └── _licenses/         ← 第三方设计 Skill 的许可与出处
├── .agents/design-kit/    ← 内置设计资料：134 个品牌规范、ui-ux-pro-max、taste-skill、hallmark、unslop、huashu-design、web-design-guidelines（总索引 README.md，各带来源与许可）
├── templates/             ← 新项目骨架（project/）和全局规则片段（global/）
├── playbook/              ← 参考库：程序员视角工作流、实战案例
└── my/                    ← 你自己的经验库，更新本仓库时不会被覆盖
```

你的项目不放在这里，而是建在 `~/Documents/projects/<项目名>/`，每个项目一个独立的仓库。

### 经验沉淀与更新

![经验循环：做项目，第 8 关存进 my/，下个项目 AI 先读 my/ 再开工](docs/images/flywheel.svg)

- **沉淀经验**：每个项目做完，第 8 关会把踩过的坑和好用的做法存进 `my/`，下一个项目直接用上。
- **更新流程**：Zero Ship 会根据大家的反馈持续更新，每一版改了什么都记在 [CHANGELOG.md](CHANGELOG.md)。对 AI 说「更新 Zero Ship」，它会先告诉你从哪个版本升到哪个版本、有什么变化，再拉取最新版本；你在 `my/` 里沉淀的内容不会被覆盖。

### 参与改进

- 流程问题、卡点、好用的做法，欢迎到[问题反馈页](https://github.com/diaojz/zero-ship/issues/new/choose)提。
- 想直接改：先改 `docs/workflow.md`（流程正本），再同步对应 Skill 和 README，并在 [CHANGELOG.md](CHANGELOG.md) 的「未发布」里记一笔；版本号和发版流程见 [docs/maintaining.md](docs/maintaining.md)，分支与提交规范见 [docs/standards/git.md](docs/standards/git.md)。

---

## 致谢与许可

设计参考了 Anthropic 的 Claude Code 最佳实践，以及 [gstack](https://github.com/garrytan/gstack)、[Compound Engineering](https://github.com/EveryInc/compound-engineering-plugin)、[Superpowers](https://github.com/obra/superpowers)、[GitHub Spec Kit](https://github.com/github/spec-kit) 等开源项目。详细依据和取舍见 [docs/research.md](docs/research.md)。视觉设计部分吸收了 Anthropic 官方 `frontend-design`（Apache-2.0）与 awesome-design-md、ui-ux-pro-max、taste-skill、hallmark、unslop、huashu-design、Vercel web-design-guidelines 等高星开源项目，并在项目里调用 impeccable、Emil Kowalski 的 Skill、shadcn/ui、Magic UI、React Bits 的官方安装器，详见 [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)。

作者：Diaoye · [MIT License](LICENSE)
