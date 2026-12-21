#!/bin/bash
# 把 templates/global/rules.md 写进这台电脑上每个 AI 的全局规则文件（见 ais.sh）。
# 用 zero-ship:begin / end 标记包起来：重复执行只替换这一段，不动原有内容；文件是符号链接时写到它指向的文件。
here=$(dirname "$0")
. "$here/ais.sh"
ZS=$(bash "$here/../../zero-ship/scripts/zs-home.sh")
rules="$ZS/templates/global/rules.md"
B='<!-- zero-ship:begin -->'; E='<!-- zero-ship:end -->'
ais=$(installed_ais)
[ -n "$ais" ] || { echo "没检测到 Claude、Codex、Gemini 中的任何一个，先装好一个再来" >&2; exit 1; }
for ai in $ais; do
  f=$(ai_rules_file "$ai")
  mkdir -p "$(dirname "$f")"; [ -e "$f" ] || : > "$f"
  nb=$(grep -cxF "$B" "$f"); ne=$(grep -cxF "$E" "$f")
  if [ "$nb" != "$ne" ]; then
    echo "⚠️ 未改动 ${f}：开始和结束标记数量对不上（可能被手动改过），请先人工检查" >&2; continue
  fi
  tmp=$(mktemp)
  awk -v b="$B" -v e="$E" '
    $0==b {skip=1; blank=0; next}
    $0==e {skip=0; next}
    skip {next}
    /^[[:space:]]*$/ {blank++; next}
    {for (i=0; i<blank; i++) print ""; blank=0; print}
  ' "$f" > "$tmp"
  { cat "$tmp"; [ -s "$tmp" ] && echo; echo "$B"; cat "$rules"; echo "$E"; } > "$f"
  rm -f "$tmp"
  echo "已写入 $f（$ai）"
done
