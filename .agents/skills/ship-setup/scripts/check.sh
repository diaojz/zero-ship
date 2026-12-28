#!/bin/bash
# Zero Ship 第 0 关体检：只读检查，不安装任何东西。输出 Markdown，可直接写进 .ship/env-check.md。
# 兼容 macOS 自带的 bash 3.2。
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
miss=0; opt=0
row() { # 状态 项 说明 是否必需(1/0)
  local mark="✅"
  if [ "$1" != ok ]; then
    if [ "$4" = 1 ]; then mark="❌"; miss=$((miss+1)); else mark="⬜"; opt=$((opt+1)); fi
  fi
  printf '| %s | %s | %s |\n' "$mark" "$2" "$3"
}
# 路径里的用户名换成 ~：体检结果可能会贴进求助 Issue。~ 要放进变量，新版 bash 会把直接写的 ~ 又展开回去
tilde="~"; short() { printf '%s' "${1/#$HOME/$tilde}"; }
has() { command -v "$1" >/dev/null 2>&1; }
ver() { "$@" 2>/dev/null | head -1; }

echo "# 环境体检"
echo
echo "体检时间：$(date '+%F %H:%M')　❌ 必需未就绪　⬜ 可选未装"
echo
echo "| 状态 | 项 | 说明 |"
echo "|---|---|---|"

if [ "$(uname)" = Darwin ]; then
  row ok "系统" "macOS $(sw_vers -productVersion) · $(uname -m)" 1
  if xcode-select -p >/dev/null 2>&1; then row ok "命令行工具" "已装" 1; else row no "命令行工具" "未装：xcode-select --install" 1; fi
else
  row no "系统" "$(uname -s)：Zero Ship 目前只按 macOS 写，其他系统需要自己对照调整" 1
fi

if has brew; then row ok "Homebrew" "$(ver brew --version)" 1; else row no "Homebrew" "未装" 1; fi

if has git; then
  row ok "Git" "$(ver git --version)" 1
  if [ -n "$(git config --global user.name)" ] && [ -n "$(git config --global user.email)" ]; then
    row ok "Git 提交身份" "已设置" 1
  else row no "Git 提交身份" "未设置 user.name / user.email" 1; fi
else row no "Git" "未装" 1; row no "Git 提交身份" "未设置" 1; fi

if has node; then
  nv=$(node -v | sed 's/^v//'); major=${nv%%.*}; rest=${nv#*.}; minor=${rest%%.*}
  if [ "$major" -gt 20 ] || { [ "$major" -eq 20 ] && [ "$minor" -ge 9 ]; }; then
    row ok "Node.js" "v$nv · npm $(ver npm -v)" 1
  else row no "Node.js" "v$nv 太旧，Next.js 需要 20.9 以上：brew upgrade node" 1; fi
else row no "Node.js" "未装" 1; fi

if has gh; then
  row ok "GitHub CLI" "$(ver gh --version)" 1
  if gh auth status >/dev/null 2>&1; then row ok "GitHub 登录" "已登录" 1; else row no "GitHub 登录" "未登录：gh auth login" 1; fi
else row no "GitHub CLI" "未装" 1; row no "GitHub 登录" "未登录" 1; fi

if has agent-browser; then row ok "agent-browser" "$(ver agent-browser --version)" 1; else row no "agent-browser" "未装" 1; fi

. "$(dirname "$0")/ais.sh"
ais=$(installed_ais)
if [ -n "$ais" ]; then row ok "主力 AI" "检测到：$ais" 1; else row no "主力 AI" "Claude Code、Codex、Gemini CLI 至少装一个" 1; fi
skills_root="$(dirname "$0")/../.."   # 本仓库的 .agents/skills：里面每个带 SKILL.md 的文件夹都要链接到，不只查其中两个
for ai in $ais; do
  sd=$(ai_skill_dir "$ai"); rf=$(ai_rules_file "$ai"); lost=""; total=0
  for d in "$skills_root"/*/; do
    [ -f "${d}SKILL.md" ] || continue
    s=$(basename "$d"); total=$((total+1))
    [ -e "$sd/$s/SKILL.md" ] || lost="$lost $s"
  done
  if [ -z "$lost" ]; then row ok "关卡 Skill（${ai}）" "${total} 个都已链接到 $(short "$sd")" 1; else row no "关卡 Skill（${ai}）" "还差${lost}：重跑 link-skills.sh" 1; fi
  if grep -q 'zero-ship:begin' "$rf" 2>/dev/null; then row ok "全局规则（${ai}）" "已写入 $(short "$rf")" 1; else row no "全局规则（${ai}）" "未写入：write-global-rules.sh" 1; fi
done

gs=""
for p in "$HOME/.claude/skills/gstack" "$HOME/.agents/skills/gstack" "$HOME/.codex/skills/gstack"; do [ -d "$p" ] && gs=$p; done
if [ -n "$gs" ]; then row ok "gstack" "已装（$(short "$gs")）" 0; else row no "gstack" "可选：额外的规划、审查类 Skill，关卡 Skill 不依赖它" 0; fi

vauth=""
for p in "$HOME/Library/Application Support/com.vercel.cli/auth.json" "$HOME/.local/share/com.vercel.cli/auth.json"; do grep -q '"token"' "$p" 2>/dev/null && vauth=1; done   # 退出登录后文件还在，内容是 {}
if [ -n "$vauth" ]; then row ok "Vercel 登录" "本机有登录凭据" 1; else row no "Vercel 登录" "未登录：Hello 演练时登录" 1; fi

app() { # 项 App名 说明 必需
  if [ -d "/Applications/$2.app" ] || [ -d "$HOME/Applications/$2.app" ]; then row ok "$1" "已装" "$4"; else row no "$1" "$3" "$4"; fi
}
app "Fork" "Fork" "未装：brew install --cask fork" 1
app "ChatGPT（Codex）" "ChatGPT" "可选：第 2 到 4 关做第二意见、出图" 0
app "Figma" "Figma" "可选：第 2 关需要精细设计稿时" 0

echo
if [ $miss = 0 ]; then echo "**结论：必需项全部就绪**（可选未装 $opt 项）"; else echo "**结论：必需项还差 $miss 项**（可选未装 $opt 项）"; fi
