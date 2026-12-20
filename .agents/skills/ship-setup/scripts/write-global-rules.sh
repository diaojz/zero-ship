#!/bin/bash
# 把 templates/global/rules.md 写进各 AI 的全局规则文件。
# 用 zero-ship:begin / end 标记包起来：重复执行只替换这一段，不动原有内容；文件是符号链接时写到它指向的文件。
ZS=$(bash "$(dirname "$0")/../../ship/scripts/zs-home.sh")
rules="$ZS/templates/global/rules.md"
B='<!-- zero-ship:begin -->'; E='<!-- zero-ship:end -->'
for f in "$HOME/.claude/CLAUDE.md" "$HOME/.codex/AGENTS.md" "$HOME/.gemini/GEMINI.md"; do
  dir=$(dirname "$f")
  if [ "$dir" != "$HOME/.claude" ] && [ ! -d "$dir" ]; then echo "跳过 ${f}（没装这个 AI）"; continue; fi
  mkdir -p "$dir"; [ -e "$f" ] || : > "$f"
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
  echo "已写入 $f"
done
