import { test as base, expect } from "@playwright/test";

// 测受保护的 Vercel 部署时，通行凭证只加在发往这个域名本身的请求上，跳到别的网站不会带过去：
// - 预览链接：VERCEL_PREVIEW_TOKEN，本机登录换的短期令牌（npx vercel@latest project token <项目名>）
// - 正式部署（*.vercel.app，上线前也受保护）：VERCEL_AUTOMATION_BYPASS_SECRET，Vercel 项目设置里的
//   「Protection Bypass for Automation」密钥。两者都只放在环境变量里，不入库、不打印
const previewToken = process.env.VERCEL_PREVIEW_TOKEN;
const bypassSecret = process.env.VERCEL_AUTOMATION_BYPASS_SECRET;
const target = process.env.PLAYWRIGHT_BASE_URL;

export const test = base.extend({
  context: async ({ context }, provide) => {
    if ((previewToken || bypassSecret) && target) {
      const { origin, protocol, hostname } = new URL(target);
      if (protocol !== "https:" || !hostname.endsWith(".vercel.app")) {
        throw new Error("Vercel 通行凭证只能用在 https://*.vercel.app 上");
      }
      const extra: Record<string, string> = previewToken
        ? { "x-vercel-trusted-oidc-idp-token": previewToken }
        : { "x-vercel-protection-bypass": bypassSecret! };
      // 已知限制：Playwright 会把这里加的请求头带到这个请求后续的跳转上。所以只用在自己的预览 / 正式部署上
      // （它们不会跳到别的网站），凭证都是短期或可随时作废的。没有改用 route.fetch 自己转发：
      // 它走测试程序自己的网络，在网络请求要经过中转才能访问 vercel.app 的电脑上会一直超时。
      await context.route(`${origin}/**`, (route) =>
        route.continue({ headers: { ...route.request().headers(), ...extra } }),
      );
    }
    await provide(context);
  },
});

export { expect };
