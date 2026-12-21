#!/bin/bash
# 用法：new-project.sh <项目名> "<一句话想法>" <章节 1|2|3> [父目录，默认 ~/Documents/projects]
# 复制 templates/project 骨架，填占位符，git init，挂提交前检查，做第一个提交。
set -euo pipefail

slug=${1:-}; idea=${2:-}; chapter=${3:-}; parent=${4:-$HOME/Documents/projects}
if ! [[ $slug =~ ^[a-z0-9][a-z0-9-]{1,38}$ ]]; then
  echo "项目名只能用小写英文字母、数字和连字符（2 到 39 个字符），例如 yoga-booking" >&2; exit 2
fi
[ -n "$idea" ] || { echo "缺少一句话想法" >&2; exit 2; }
case "$chapter" in
  1) chapter_label="第一章 新手村" ;;
  2) chapter_label="第二章 进阶" ;;
  3) chapter_label="第三章 毕业" ;;
  *) echo "章节只能是 1、2、3" >&2; exit 2 ;;
esac

ZS=$(bash "$(dirname "$0")/zs-home.sh")
dest="$parent/$slug"
[ -e "$dest" ] && { echo "已经存在：${dest}（换个名字，或者直接用这个文件夹说「继续」）" >&2; exit 3; }
git config user.name >/dev/null && git config user.email >/dev/null || { echo "Git 还没设置提交身份，先完成第 0 关" >&2; exit 4; }

mkdir -p "$parent"
cp -R "$ZS/templates/project" "$dest"
cd "$dest"

export ZS_PROJECT="$slug" ZS_IDEA="$idea" ZS_CHAPTER="$chapter_label" ZS_DATE="$(date +%F)"
grep -rl '{{' . | while IFS= read -r f; do
  perl -pi -e 's/\{\{PROJECT\}\}/$ENV{ZS_PROJECT}/g; s/\{\{IDEA\}\}/$ENV{ZS_IDEA}/g; s/\{\{CHAPTER\}\}/$ENV{ZS_CHAPTER}/g; s/\{\{DATE\}\}/$ENV{ZS_DATE}/g' "$f"
done

chmod +x .ship/hooks/*
git init -q -b main
git config core.hooksPath .ship/hooks
# 装设计工具（impeccable、emil 动效等，需要几分钟，看网速）；失败不挡建项目，之后说「装设计工具」补装
echo "正在装设计工具（需要几分钟，看网速）…"
bash "$ZS/.agents/skills/ship-setup/scripts/design-tools.sh" || echo "⚠️ 设计工具没装全，项目照常建好；之后对 AI 说「装设计工具」补装"
git add -A
git commit -q -m "初始化项目骨架"
echo "项目已建好：$dest"
git log --oneline -1
