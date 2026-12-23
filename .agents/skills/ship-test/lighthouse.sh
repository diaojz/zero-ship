#!/bin/bash
# 用 Lighthouse（谷歌的网页体检工具）检查网页：手机、电脑两种预设，性能和可访问性低于门槛（默认 80）就报失败
# 用法：npm run lighthouse            （第一章静态页：先构建，再在本地起服务检查 out/）
#      npm run lighthouse -- <网址>    （直接查这个网址，不构建：线上，或第二章用 npm run build && npm start 起的本地服务）
# 可选环境变量：LH_MIN=90（门槛分数）；LH_HEADERS=<JSON 文件>（受保护的部署要带的请求头，用完删掉文件）
#             LH_PORT=4399（本地服务端口，被占用时换一个）
# 兼容 macOS 自带的 bash 3.2：空数组不能直接展开，要写成 ${flag[@]+"${flag[@]}"}
set -euo pipefail
# 请求头文件按运行时所在的文件夹找，要在 cd 之前换成完整路径
if [ -n "${LH_HEADERS:-}" ]; then
  [ -f "$LH_HEADERS" ] || { echo "找不到请求头文件：$LH_HEADERS" >&2; exit 2; }
  LH_HEADERS="$(cd "$(dirname "$LH_HEADERS")" && pwd)/$(basename "$LH_HEADERS")"
fi
cd "$(dirname "$0")/.."
URL="${1:-}"
if [ -z "$URL" ]; then
  PORT="${LH_PORT:-4399}"
  [ -x node_modules/.bin/serve ] || { echo "缺少 serve，先执行：npm i -D serve" >&2; exit 2; }
  if curl -s -o /dev/null -m 2 "http://localhost:$PORT/"; then
    echo "端口 $PORT 已经有别的服务在用，换一个：LH_PORT=4400 npm run lighthouse" >&2; exit 2
  fi
  npm run build
  [ -f out/index.html ] || { echo "构建后没有 out/index.html：这不是静态导出项目，先 npm start，再把本地网址传进来" >&2; exit 2; }
  # 直接启动 serve 本体，不经过 npx，退出时才能真正关掉它
  node_modules/.bin/serve out -l "$PORT" --no-clipboard >/dev/null 2>&1 &
  SERVER=$!
  trap 'kill "$SERVER" 2>/dev/null || true' EXIT
  URL="http://localhost:$PORT/"
  up=0
  for _ in $(seq 1 40); do
    kill -0 "$SERVER" 2>/dev/null || break
    if curl -sf -o /dev/null -m 2 "$URL"; then up=1; break; fi
    sleep 0.25
  done
  [ $up = 1 ] || { echo "本地服务没有起来：$URL" >&2; exit 2; }
fi
CHROME_PATH="$(node -e "console.log(require('playwright').chromium.executablePath())")"
export CHROME_PATH
OUT="../.ship/lighthouse"; mkdir -p "$OUT"; OUT="$(cd "$OUT" && pwd)"
fail=0
for preset in mobile desktop; do
  flag=()
  if [ "$preset" = desktop ]; then flag+=(--preset=desktop); fi
  if [ -n "${LH_HEADERS:-}" ]; then flag+=("--extra-headers=$LH_HEADERS"); fi
  rm -f "$OUT/$preset.json"   # 不留旧报告，免得这次没跑成却读到上次的分数
  npx -y lighthouse@latest "$URL" ${flag[@]+"${flag[@]}"} --only-categories=performance,accessibility,best-practices,seo \
    --chrome-flags="--headless=new" --output=json --output-path="$OUT/$preset.json" --quiet
  node -e '
    const d = require(process.argv[1]); const s = {};
    if (d.runtimeError) { console.log(process.argv[2], "没查成：", d.runtimeError.message); process.exit(1); }
    for (const [k, v] of Object.entries(d.categories)) s[k] = Math.round(v.score * 100);
    console.log(process.argv[2], JSON.stringify(s));
    const min = Number(process.argv[3]);
    if (s.performance < min || s.accessibility < min) { console.log(`低于 ${min} 分`); process.exit(1); }
  ' "$OUT/$preset.json" "$preset" "${LH_MIN:-80}" || fail=1
done
exit $fail
