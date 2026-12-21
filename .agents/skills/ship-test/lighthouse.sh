#!/usr/bin/env bash
# 用 Lighthouse（谷歌的网页体检工具）检查网页：手机、电脑两种预设，性能和可访问性低于门槛（默认 80）就报失败
# 用法：npm run lighthouse            （第一章静态页：先 build，再在本地起服务检查 out/）
#      npm run lighthouse -- <网址>    （直接查这个网址：线上，或第二章用 npm run build && npm start 起的本地服务）
# 可选环境变量：LH_MIN=90（门槛分数）；LH_HEADERS=<JSON 文件>（受保护的部署要带的请求头，用完删掉文件）
set -euo pipefail
cd "$(dirname "$0")/.."
URL="${1:-}"
if [ -z "$URL" ]; then
  npx serve out -l 4399 --no-clipboard >/dev/null 2>&1 &
  SERVER=$!
  trap 'kill $SERVER' EXIT
  sleep 2
  URL="http://localhost:4399/"
fi
CHROME_PATH="$(node -e "console.log(require('playwright').chromium.executablePath())")"
export CHROME_PATH
OUT="../.ship/lighthouse"; mkdir -p "$OUT"
fail=0
for preset in mobile desktop; do
  flag=(); [ "$preset" = desktop ] && flag=(--preset=desktop)
  [ -n "${LH_HEADERS:-}" ] && flag+=("--extra-headers=$LH_HEADERS")
  npx -y lighthouse@latest "$URL" "${flag[@]}" --only-categories=performance,accessibility,best-practices,seo \
    --chrome-flags="--headless=new" --output=json --output-path="$OUT/$preset.json" --quiet
  node -e '
    const d = require(process.argv[1]); const s = {};
    for (const [k, v] of Object.entries(d.categories)) s[k] = Math.round(v.score * 100);
    console.log(process.argv[2], JSON.stringify(s));
    const min = Number(process.argv[3]);
    if (s.performance < min || s.accessibility < min) { console.log(`低于 ${min} 分`); process.exit(1); }
  ' "$(cd "$OUT" && pwd)/$preset.json" "$preset" "${LH_MIN:-80}" || fail=1
done
exit $fail
