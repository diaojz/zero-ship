#!/bin/bash
# 把 Zero Ship 的关卡 Skill 链接到 ~/.claude/skills（Claude）和 ~/.agents/skills（Codex、Gemini）。
# 已存在的同名项只报告，不覆盖。可重复执行。
ZS=$(bash "$(dirname "$0")/../../ship/scripts/zs-home.sh")
# 学员自己沉淀的 Skill（my/skills/）也一起链接
for d in "$ZS"/.agents/skills/*/ "$ZS"/my/skills/*/; do
  [ -f "${d}SKILL.md" ] || continue
  src=${d%/}; name=$(basename "$src")
  for base in "$HOME/.claude/skills" "$HOME/.agents/skills"; do
    mkdir -p "$base"; t="$base/$name"
    if [ -L "$t" ]; then
      cur=$(readlink "$t")
      if [ "$cur" = "$src" ]; then echo "已链接  $t"; else echo "⚠️ 未改动 ${t}：已指向 $cur"; fi
    elif [ -e "$t" ]; then
      echo "⚠️ 未改动 ${t}：已存在同名文件夹"
    else
      ln -s "$src" "$t" && echo "新链接  $t"
    fi
  done
done
