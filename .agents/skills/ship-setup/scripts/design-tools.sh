#!/bin/bash
# 给当前项目装上设计工具（项目级，只在这个项目里生效，跟着项目文件夹走）。
# 用法：在项目根目录执行 bash <本文件> [--check | --react | --wow]
#   --react：网页项目建好 Next.js 之后（第 4 关模块 1）再执行一次，补装组件库的官方 Skill：
#            shadcn（shadcn-ui/ui，MIT）和 magic-ui（magicuidesign/magicui，MIT）
#   --wow：DESIGN.md 定了 L3 沉浸体验（滚动叙事、大段编排动画）时才装：GSAP 官方 Skill（greensock/gsap-skills，MIT；
#          GSAP 本体 2025-04-30 起含全部插件免费、可商用）
#   新项目由 new-project.sh 自动调用；老项目想补装，对 AI 说「装设计工具」。
# 装什么（都用上游官方安装器，能跟着上游更新）：
#   1. impeccable（pbakaus/impeccable，Apache-2.0）：24 个设计指令 + AI 味检测器 + 改完界面自动检查的钩子
#   2. emilkowalski/skills 里的 6 个（MIT）：设计工程总纲、做动效、审动效、找该动的地方、极端数据压测、把纠正沉淀成规则
#   3. make-interfaces-feel-better（jakubkrehel，MIT）：让界面「手感更好」的细节清单
#   4. addyosmani/agent-skills 里的 2 个（MIT）：frontend-ui-engineering（工程级界面实现）、accessibility-engineering（无障碍）
# 版本锁在 skills-lock.json 和 .agents/skills/impeccable/SKILL.md 的 version，换电脑用 `npx skills install` 恢复。
set -uo pipefail

EMIL_SKILLS=(emil-design-eng animate review-animations find-animation-opportunities break-ui learn-taste)
FEEL_REPO=jakubkrehel/make-interfaces-feel-better
ADDY_SKILLS=(frontend-ui-engineering accessibility-engineering)

[ -d .git ] || { echo "请在项目根目录（有 .git 的文件夹）里执行" >&2; exit 2; }
command -v npx >/dev/null || { echo "没找到 npx：先完成第 0 关安装 Node.js" >&2; exit 2; }

check() {
  local ok=0
  for s in impeccable "${EMIL_SKILLS[@]}" make-interfaces-feel-better "${ADDY_SKILLS[@]}"; do
    if [ -f ".agents/skills/$s/SKILL.md" ]; then echo "✅ $s"; else echo "❌ $s"; ok=1; fi
  done
  local v; v=$(sed -n 's/^  version: *//p' .agents/skills/impeccable/SKILL.md 2>/dev/null | head -1)
  [ -n "$v" ] && echo "impeccable 版本：$v"
  return $ok
}

if [ "${1:-}" = "--check" ]; then check; exit $?; fi

if [ "${1:-}" = "--react" ]; then
  rc=0
  npx -y skills@latest add shadcn-ui/ui -s shadcn -y --no-telemetry >/tmp/zs-shadcn.log 2>&1 && echo "✅ shadcn" || { echo "⚠️ shadcn 装失败，详情 /tmp/zs-shadcn.log"; rc=1; }
  npx -y skills@latest add magicuidesign/magicui -s magic-ui -y --no-telemetry >/tmp/zs-magicui.log 2>&1 && echo "✅ magic-ui" || { echo "⚠️ magic-ui 装失败，详情 /tmp/zs-magicui.log"; rc=1; }
  exit $rc
fi

if [ "${1:-}" = "--wow" ]; then
  npx -y skills@latest add greensock/gsap-skills -y --no-telemetry >/tmp/zs-gsap.log 2>&1 && echo "✅ gsap（core、timeline、scrolltrigger 等官方 Skill）" || { echo "⚠️ gsap 装失败，详情 /tmp/zs-gsap.log"; exit 1; }
  exit 0
fi

fail=0
echo "① impeccable（设计指令 + AI 味检测）"
if [ -f .agents/skills/impeccable/SKILL.md ]; then
  npx -y impeccable@latest update -y >/dev/null 2>&1 || true
  echo "   已安装，已尝试更新"
else
  # claude / codex / gemini 三家都装：Skill 文件在项目里，学员换 AI 也能用
  if npx -y impeccable@latest install -y --providers=claude,codex,gemini --project >/tmp/zs-impeccable.log 2>&1; then
    echo "   已安装（Claude、Codex、Gemini）"
  else
    echo "   ⚠️ 安装失败（多半是网络），详情 /tmp/zs-impeccable.log；稍后对 AI 说「装设计工具」重试"; fail=1
  fi
fi
# 匿名使用统计默认关掉：不往外发任何数据
npx -y impeccable@latest telemetry off >/dev/null 2>&1 || true

echo "② emil 设计工程 Skill（${#EMIL_SKILLS[@]} 个）"
args=(); for s in "${EMIL_SKILLS[@]}"; do args+=(-s "$s"); done
if npx -y skills@latest add emilkowalski/skills "${args[@]}" -y --no-telemetry >/tmp/zs-emil.log 2>&1; then
  echo "   已安装"
else
  echo "   ⚠️ 安装失败，详情 /tmp/zs-emil.log"; fail=1
fi

echo "③ make-interfaces-feel-better（界面手感细节）"
if npx -y skills@latest add "$FEEL_REPO" -y --no-telemetry >/tmp/zs-feel.log 2>&1; then
  echo "   已安装"
else
  echo "   ⚠️ 安装失败，详情 /tmp/zs-feel.log"; fail=1
fi

echo "④ 前端工程与无障碍（addyosmani/agent-skills）"
args=(); for s in "${ADDY_SKILLS[@]}"; do args+=(-s "$s"); done
if npx -y skills@latest add addyosmani/agent-skills "${args[@]}" -y --no-telemetry >/tmp/zs-addy.log 2>&1; then
  echo "   已安装"
else
  echo "   ⚠️ 安装失败，详情 /tmp/zs-addy.log"; fail=1
fi

# impeccable 的运行缓存不入库；它的共享配置（.impeccable/config.json 等）要入库
if [ -f .gitignore ] && ! grep -q 'impeccable-ignore-start' .gitignore; then
  cat >> .gitignore <<'EOF'

# impeccable-ignore-start（设计检测工具的缓存和截图，不入库）
**/.impeccable/config.local.json
**/.impeccable/hook.cache.json
**/.impeccable/hook.pending.json
**/.impeccable/*.png
**/.impeccable/review/
**/.impeccable/questions/
**/.impeccable/live/server.json
**/.impeccable/live/sessions/
**/.impeccable/live/previews/
**/.impeccable/live/annotations/
**/.impeccable/live/cache/
**/.impeccable/live/*.png
# impeccable-ignore-end
EOF
fi

echo
check
if [ $fail -ne 0 ]; then exit 1; fi
echo "设计工具已就绪。用 Codex 的话：打开 /hooks 批准一次项目钩子，改完界面才会自动检查。"
