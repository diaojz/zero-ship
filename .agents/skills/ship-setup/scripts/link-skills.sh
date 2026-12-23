#!/bin/bash
# 把 Zero Ship 的关卡 Skill 链接到这台电脑上每个 AI 读 Skill 的位置（见 ais.sh）。
# 已存在的同名项只报告，不覆盖。可重复执行。
here=$(dirname "$0")
. "$here/ais.sh"
ZS=$(bash "$here/../../zero-ship/scripts/zs-home.sh")
ais=$(installed_ais)
[ -n "$ais" ] || { echo "没检测到 Claude、Codex、Gemini 中的任何一个，先装好一个再来" >&2; exit 1; }
bases=$(for ai in $ais; do ai_skill_dir "$ai"; done | sort -u)
# 清理失效的旧链接：只动「目标已经不存在、并且形状是 Zero Ship 链接」的，别的软链接一律不碰。
# 两种情况会失效：Zero Ship 文件夹挪了位置；某个 Skill 改名或删掉了（例如旧总入口 ship 改名为 zero-ship）。
while IFS= read -r base; do
  for t in "$base"/*; do
    [ -L "$t" ] && [ ! -e "$t" ] || continue
    cur=$(readlink "$t"); name=$(basename "$t")
    case "$cur" in
      "$ZS"/.agents/skills/"$name"|"$ZS"/my/skills/"$name") ;;
      */.agents/skills/"$name"|*/my/skills/"$name")
        # 旧位置在别处：只有现在的仓库里也有同名 Skill，才认定是搬家留下的
        [ -f "$ZS/.agents/skills/$name/SKILL.md" ] || [ -f "$ZS/my/skills/$name/SKILL.md" ] || [ "$name" = ship ] || continue ;;
      *) continue ;;
    esac
    rm "$t" && echo "已清理失效链接  $t"
  done
done <<< "$bases"
# 学员自己沉淀的 Skill（my/skills/）也一起链接
for d in "$ZS"/.agents/skills/*/ "$ZS"/my/skills/*/; do
  [ -f "${d}SKILL.md" ] || continue
  src=${d%/}; name=$(basename "$src")
  while IFS= read -r base; do
    mkdir -p "$base"; t="$base/$name"
    if [ -L "$t" ]; then
      cur=$(readlink "$t")
      if [ "$cur" = "$src" ]; then echo "已链接  $t"; else echo "⚠️ 未改动 ${t}：已指向 $cur"; fi
    elif [ -e "$t" ]; then
      echo "⚠️ 未改动 ${t}：已存在同名文件夹"
    else
      ln -s "$src" "$t" && echo "新链接  $t"
    fi
  done <<< "$bases"
done
