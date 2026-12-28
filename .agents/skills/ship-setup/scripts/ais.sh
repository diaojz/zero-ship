#!/bin/bash
# 被其他脚本 source：判断这台电脑装了哪些 AI，以及各自读 Skill、全局规则的位置。
# Claude 读 ~/.claude/skills；其余都读 ~/.agents/skills（开放标准路径）。不要再放一份到 ~/.gemini/skills 等专用位置，会报 Skill 冲突。
# Antigravity CLI（命令是 agy）读的位置和 Gemini CLI 一样，一并记作 Gemini。
# OpenCode、Qwen Code 是开源工具，位置按官方文档（2026-12-28 核对）：opencode.ai/docs/skills、opencode.ai/docs/rules、Qwen Code 的 memory.md 和 skills.md。
# 新增一个 AI：在下面加 has_xxx、三个 case 分支里各加一项，并在 tests/run.sh 加用例。
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
AIS_HINT="Claude、Codex、Gemini CLI、OpenCode、Qwen Code"
_has() { command -v "$1" >/dev/null 2>&1; }
_app() { [ -d "/Applications/$1.app" ] || [ -d "$HOME/Applications/$1.app" ]; }
has_claude() { _has claude || _app Claude; }
has_codex()  { _has codex || _app Codex || [ -d "$HOME/.codex" ]; }
has_gemini() { _has gemini || _has agy || [ -d "$HOME/.gemini" ]; }
has_opencode() { _has opencode || [ -x "$HOME/.opencode/bin/opencode" ] || _app OpenCode; }
has_qwen()   { _has qwen || [ -d "$HOME/.qwen" ]; }
# 用法：ai_skill_dir <Claude|Codex|Gemini|OpenCode|Qwen>、ai_rules_file <同上>
ai_skill_dir() { case $1 in Claude) echo "$HOME/.claude/skills";; Codex|Gemini|OpenCode|Qwen) echo "$HOME/.agents/skills";; esac; }
ai_rules_file() {
  case $1 in
    Claude) echo "$HOME/.claude/CLAUDE.md";;
    Codex)  echo "$HOME/.codex/AGENTS.md";;
    Gemini) echo "$HOME/.gemini/GEMINI.md";;
    Qwen)   echo "$HOME/.qwen/QWEN.md";;
    # OpenCode 没有自己的全局规则时会改读 Claude 的那份；这时新建一份会让学员原来的规则失效，所以沿用 Claude 的
    OpenCode)
      if [ ! -e "$HOME/.config/opencode/AGENTS.md" ] && { [ -e "$HOME/.claude/CLAUDE.md" ] || has_claude; }; then echo "$HOME/.claude/CLAUDE.md"
      else echo "$HOME/.config/opencode/AGENTS.md"; fi;;
  esac
}
installed_ais() {
  local l=""
  has_claude && l="$l Claude"; has_codex && l="$l Codex"; has_gemini && l="$l Gemini"
  has_opencode && l="$l OpenCode"; has_qwen && l="$l Qwen"
  echo "${l# }"
}
