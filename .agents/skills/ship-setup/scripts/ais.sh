#!/bin/bash
# 被其他脚本 source：判断这台电脑装了哪些 AI，以及各自读 Skill、全局规则的位置。
# Claude 读 ~/.claude/skills；Codex 读 ~/.agents/skills（开放标准路径）；Gemini CLI 也读 ~/.agents/skills（同时放进 ~/.gemini/skills 会报 Skill 冲突）。
# Antigravity CLI（命令是 agy）读的位置和 Gemini CLI 一样（~/.agents/skills、~/.gemini/GEMINI.md），这里一并记作 Gemini。
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
_has() { command -v "$1" >/dev/null 2>&1; }
has_claude() { _has claude || [ -d /Applications/Claude.app ] || [ -d "$HOME/Applications/Claude.app" ]; }
has_codex()  { _has codex || [ -d /Applications/Codex.app ] || [ -d "$HOME/.codex" ]; }
has_gemini() { _has gemini || _has agy || [ -d "$HOME/.gemini" ]; }
# 用法：ai_skill_dir <Claude|Codex|Gemini>、ai_rules_file <同上>
ai_skill_dir() { case $1 in Claude) echo "$HOME/.claude/skills";; Codex) echo "$HOME/.agents/skills";; Gemini) echo "$HOME/.agents/skills";; esac; }
ai_rules_file() { case $1 in Claude) echo "$HOME/.claude/CLAUDE.md";; Codex) echo "$HOME/.codex/AGENTS.md";; Gemini) echo "$HOME/.gemini/GEMINI.md";; esac; }
installed_ais() { local l=""; has_claude && l="$l Claude"; has_codex && l="$l Codex"; has_gemini && l="$l Gemini"; echo "${l# }"; }
