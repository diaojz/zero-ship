# 技术选型

默认方案和理由见 workflow 2.2。本篇补充具体做法。

## 一、原则

1. **选 AI 最熟、资料最多的**：出了问题搜得到答案，AI 改起来不容易乱。
2. **学员看得懂控制台**：Vercel、Supabase、Cloudflare 都有图形后台，学员能自己看到部署状态、数据和账单。
3. **能免费起步**：第一章、第二章的项目都应该能在各平台的免费额度内跑起来。免费额度经常调整，第 3 关写方案时去官网查当下的额度和价格，写进 `docs/plan.md`，不凭记忆写数字。
4. **少而稳**：能用平台自带功能解决的，不引入新服务、新依赖。

## 二、版本

- 新项目一律用各工具**当前的稳定版**（`@latest`），装完把实际版本号写进 `docs/plan.md`。
- Node.js 用 Homebrew 装的版本，不低于 Next.js 官方要求的最低版本（目前是 20.9）。
- 包管理统一用 **npm**：Node.js 自带，少一个概念。不混用 pnpm、yarn、bun。
- 已经在跑的项目不随手升级大版本。要升级时单独开一个 feat 分支，升级完整回归一遍。

## 三、按项目类型选

| 项目类型 | 方案 | 建项目命令 |
|---|---|---|
| 展示页 / 落地页（第一章） | Next.js 静态导出 + Vercel，不要数据库 | `npx create-next-app@latest app --yes`，然后在 `next.config` 里设 `output: "export"`，并检查脚手架生成的 `next.config`：有 `cacheComponents`、`partialPrefetching` 就删掉（静态导出不支持；2026-12 的脚手架默认会写上），最后以 `npm run build` 成功、产物在 `out/` 为准；`npm start`（next start）在静态导出下不能用，改成 `serve out` |
| 只收集数据（第二章） | Next.js + Supabase + Vercel | 用 Next.js 服务端校验并写入，安装 `@supabase/supabase-js`，启用服务端运行 |
| 带登录的应用（第三章） | Next.js + Supabase Auth + Vercel | 需要账号时才加登录，按需使用 `@supabase/ssr` |
| 手机 App | Expo + Supabase；需要管理后台时再加 Next.js | `npx create-expo-app@latest mobile` |
| AI 功能（对话、生图、语音） | 按需选用上述方案，由服务端调用模型 API | 密钥只放服务端，接口必须登录才能调用并限制频率（见 security.md 第四节） |

`create-next-app --yes` 的默认选项是 TypeScript、Tailwind CSS、ESLint、App Router。建完先确认这几项都在；组件库用 shadcn/ui（`npx shadcn@latest init`）。

## 四、什么时候可以不用默认方案

可以换，但要满足两条：默认方案确实做不到（不是「换一个也行」），并且在第 3 关的人话版方案里写明「为什么换、换了多花多少钱、以后难不难迁」，由学员在 ✋③ 确认。常见的合理例外：

- 必须在国内访问、要备案：按 workflow 2.2 的国内分支。
- 只是一个表单收集：可以先用现成的表单工具，不必自己写后端。
- 学员已经有在用的平台账号和数据：优先接入已有的。

## 五、加新依赖前

装任何新的 npm 包之前，AI 自己先查三件事：最近一年还有人维护、下载量够大、许可证允许商用（MIT、Apache-2.0、BSD 等）。三条有一条不满足就换一个，或者自己写。功能很小（几十行能写完）的，不为它引入依赖。
