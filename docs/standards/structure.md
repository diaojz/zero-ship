# 目录结构

总览见 workflow 2.1。新项目由 `zero-ship` Skill 从 `templates/project/` 生成，本篇说明每个位置放什么。

## 一、根目录

| 位置 | 放什么 | 谁建 |
|---|---|---|
| `AGENTS.md` | 给 AI 看的项目规则（正本）；`CLAUDE.md`、`GEMINI.md` 只写一行 `@AGENTS.md` | 骨架自带 |
| `README.md` | 给人看：是什么、怎么运行、怎么部署、怎么回退 | 骨架自带，第 4、6 关补全 |
| `.env.example` | 需要哪些密钥（只写名字不写值） | 骨架自带，用到新密钥时补 |
| `.ship/progress.md` | 关卡进度、交接、决策记录 | 骨架自带，AI 维护 |
| `.ship/hooks/` | 提交前检查 | 骨架自带 |
| `docs/` | 每一关的文档（清单见 `docs/README.md`）；`design-review.md` 记录第 2、4、5 关的视觉自检分数和修改 | 各关 |
| `prototype/` | 可点击的 HTML 原型（`_styles/` 风格样张，`_shots/` 截图） | 第 2 关 |
| `app/` | 网页（Next.js 项目整个放这里） | 第 4 关 |
| `supabase/` | 数据库配置和迁移文件（`supabase/migrations/`，Supabase CLI 的默认位置） | 第 4 关，用到数据库时 |
| `mobile/` | 手机 App（Expo） | 需要时 |
| `assets/` | 素材原件：`_refs/` 风格参考，`_prompts/` 提示词与样张 | 第 2 关起 |
| `.ship/shots/` | 自测和测试截图（不入库，报告里只写文件名） | 第 4、5 关 |

自动化测试放在网页项目里：`app/tests/e2e/`（Playwright 端到端测试，按验收标准写），和 `app/package.json` 共用依赖。网页里直接用到的图片放 `app/public/`；`assets/` 放原件和生成记录，不直接被网页引用。

## 二、网页项目放在 `app/` 里

Next.js 项目整个建在 `app/` 子文件夹（`npx create-next-app@latest app --yes`），所以会出现 `app/app/` 这样的路径（外层是项目文件夹，内层是 Next.js 的页面目录），这是正常的。这样做是为了根目录只放文档和配置，以后加 `mobile/` 也不乱。

部署时在 Vercel 项目设置里把 **Root Directory** 设为 `app`。

后端逻辑默认写在 Next.js 里（Route Handlers、Server Actions），不单独建 `server/`。只有需要独立运行的后台服务（定时任务、长时间运行的程序）时才建 `server/`。

## 三、命名

- 文件夹和代码文件：英文小写，单词之间用连字符，如 `booking-form.tsx`。React 组件文件按 shadcn/ui 的习惯也用小写连字符。
- 文档：文件名英文（`prd.md`），内容中文。
- 模块规格：`docs/specs/<模块英文名>.md`，和 feat 分支名一致，如 `feat/booking` 对应 `docs/specs/booking.md`。
- 数据库表和字段：英文小写下划线，表名用复数，如 `bookings.created_at`。
- 不用中文、空格、特殊符号做文件名（部署和命令行里容易出错）。

## 四、什么不入库

由骨架的 `.gitignore` 管：密钥文件（`.env.local` 等）、依赖（`node_modules/`）、构建产物（`.next/`、`out/`）、部署工具的本机配置（`.vercel/`）、`.private/`。新加工具产生本机缓存时，先加进 `.gitignore` 再提交。
