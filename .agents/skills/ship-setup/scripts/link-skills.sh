#!/bin/bash
# 把 Zero Ship 的关卡 Skill 链接到这台电脑上每个 AI 读 Skill 的位置（见 ais.sh）。
# 已存在的同名项只报告，不覆盖。可重复执行。
here=$(dirname "$0")
. "$here/ais.sh"
ZS=$(bash "$here/../../ship/scripts/zs-home.sh")
ais=$(installed_ais)
[ -n "$ais" ] || { echo "没检测到 Claude、Codex、Gemini 中的任何一个，先装好一个再来" >&2; exit 1; }
# 学员自己沉淀的 Skill（my/skills/）也一起链接
for d in "$ZS"/.agents/skills/*/ "$ZS"/my/skills/*/; do
  [ -f "${d}SKILL.md" ] || continue
  src=${d%/}; name=$(basename "$src")
  for base in $(for ai in $ais; do ai_skill_dir "$ai"; done | sort -u); do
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
