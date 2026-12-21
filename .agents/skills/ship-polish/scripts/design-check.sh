#!/bin/bash
# 设计体检：一条命令跑完两个不靠 AI 的「AI 味」检测器，结果写成一份报告。
# 用法（在项目根目录）：bash <本文件> <要查的文件/文件夹/网址…>
#   例：bash design-check.sh prototype/            # 第 2 关查 HTML 原型
#       bash design-check.sh http://localhost:3000  # 第 4、5 关查正在运行的网页（能查对比度、字太小等要渲染才看得出的问题）
# 两个检测器：
#   impeccable detect（pbakaus/impeccable，Apache-2.0）：63 条规则，项目里装了就用项目里的，没装用 npx
#   hallmark sloplint（Nutlope/hallmark，MIT，Zero Ship 内置在 .agents/design-kit/hallmark）
# 项目根目录有 DESIGN.md 时，再加一项：
#   design.md lint（google-labs-code/design.md，Apache-2.0）：查规范本身——格式、引用断了的令牌、令牌里的颜色对比度
# 报告：.ship/design-check/<时间>.md；最后一行打印「严重问题数」，0 才算过。
set -uo pipefail
[ $# -gt 0 ] || { sed -n 2,6p "$0"; exit 2; }

HERE=$(cd "$(dirname "$0")" && pwd)
KIT=$(cd "$HERE/../../../design-kit" 2>/dev/null && pwd)
stamp=$(date +%Y%m%d-%H%M%S)
mkdir -p .ship/design-check
report=".ship/design-check/$stamp.md"

if [ -x .agents/skills/impeccable/scripts/impeccable ] && .agents/skills/impeccable/scripts/impeccable detect --help >/dev/null 2>&1; then
  IMP=(.agents/skills/impeccable/scripts/impeccable detect)
else
  IMP=(npx -y impeccable@latest detect)
fi

{
  echo "# 设计体检 · $(date '+%Y-%m-%d %H:%M')"
  echo
  echo "检查对象：$*"
  echo
  echo "## 1. impeccable detect"
  echo
  echo '```'
} > "$report"

imp_json=$(mktemp)
"${IMP[@]}" --json "$@" > "$imp_json" 2>/dev/null
imp_rc=$?
"${IMP[@]}" "$@" >> "$report" 2>&1
imp_n=$(node -e 'try{const j=JSON.parse(require("fs").readFileSync(process.argv[1],"utf8"));const a=Array.isArray(j)?j:(j.findings||j.results||[]);console.log(a.length)}catch(e){console.log("?")}' "$imp_json")
rm -f "$imp_json"
{ echo '```'; echo; echo "## 2. hallmark sloplint"; echo; echo '```'; } >> "$report"

slop_n="?"
if [ -n "$KIT" ] && [ -f "$KIT/hallmark/scripts/sloplint.mjs" ]; then
  paths=(); urls=()
  for t in "$@"; do case "$t" in http://*|https://*) urls+=(--url "$t") ;; *) paths+=("$t") ;; esac; done
  slop_out=$(node "$KIT/hallmark/scripts/sloplint.mjs" "${paths[@]}" "${urls[@]}" 2>&1)
  echo "$slop_out" >> "$report"
  # 第 20 条是 hallmark 自家的「CSS 首行盖章」约定，和学员项目无关，不计数
  slop_n=$(printf '%s\n' "$slop_out" | grep -E '^\s*FAIL' | grep -v -c 'Hallmark stamp' || true)
else
  echo "没找到 Zero Ship 内置的 hallmark，跳过" >> "$report"
fi
echo '```' >> "$report"

lint_n="-"
if [ -f DESIGN.md ]; then
  { echo; echo "## 3. design.md lint（规范本身）"; echo; echo '```'; } >> "$report"
  # --prefer-offline：下载过一次就直接用本机缓存，不再每次联网查最新版（@latest 在网络慢时会卡住）
  lint_json=$(npx --prefer-offline -y @google/design.md lint DESIGN.md 2>/dev/null)
  [ -n "$lint_json" ] || lint_json="没查成：@google/design.md 下载失败（多半是网络），联网后重跑本脚本"
  printf '%s\n' "$lint_json" >> "$report"
  echo '```' >> "$report"
  lint_n=$(printf '%s' "$lint_json" | node -e 'let s="";process.stdin.on("data",d=>s+=d).on("end",()=>{try{const j=JSON.parse(s).summary;console.log(j.errors+j.warnings)}catch(e){console.log("?")}})')
fi

{
  echo
  echo "## 小结"
  echo
  echo "- impeccable：${imp_n} 条（退出码 ${imp_rc}：0 没问题，2 有问题，1 有目标没查成）"
  echo "- hallmark：${slop_n} 条 FAIL（不含第 20 条「Hallmark stamp」，那是 hallmark 自家的盖章约定，忽略）"
  echo "- DESIGN.md：${lint_n} 条错误或警告（「-」表示项目里还没有 DESIGN.md）"
  echo "- 下一步：按 ship-polish 第三步逐条修，修完重跑本脚本，并重新截图对比"
  echo "- ⚠️ 清零 ≠ 没问题：检测器只看颜色、字体、套路，看不出布局——大图撑满首屏把下面内容盖住或挤走、元素叠在一起，它们都报 0。必须打开桌面和手机截图亲眼看一遍"
} >> "$report"

echo "报告：$report"
echo "impeccable ${imp_n} 条 · hallmark ${slop_n} 条 FAIL · DESIGN.md ${lint_n} 条"
echo "清零后还要看截图：检测器看不出布局问题（大图盖住下面内容、元素重叠）"
[ "$imp_rc" = 1 ] && echo "⚠️ 有目标没查成（网址打不开或文件不存在），看报告第 1 节"
exit 0
