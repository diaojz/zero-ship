#!/bin/bash
# Zero Ship 自检：语法、提交前检查、第 0 关脚本、新建项目、Lighthouse 脚本、文档链接、个人信息。
# 用法：bash tests/run.sh          （macOS 上同时用自带的 bash 3.2 再跑一遍：/bin/bash tests/run.sh）
# 全部在临时文件夹里进行，用假的 HOME，不碰本机的 Git 配置、Skill 和全局规则，也不联网。
# 假密钥都在运行时拼出来：完整写在文件里会被 GitHub 的推送保护拦下。
set -u
ROOT=$(cd -P "$(dirname "$0")/.." && pwd -P)
SH=$BASH                     # 用哪个 bash 跑本文件，就用哪个 bash 跑被测脚本
BOX=$(cd -P "$(mktemp -d)" && pwd -P)
trap 'rm -rf "$BOX"' EXIT
pass=0; bad=0
ok()    { pass=$((pass+1)); }
no()    { bad=$((bad+1)); echo "  ❌ $1"; }
check() { local name=$1; shift; if "$@" >/dev/null 2>&1; then ok; else no "$name"; fi; }
deny()  { local name=$1; shift; if "$@" >/dev/null 2>&1; then no "$name"; else ok; fi; }
has()   { printf '%s' "$1" | grep -qF -- "$2"; }
part()  { echo "· $1"; }

echo "bash $BASH_VERSION"
export GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL="$BOX/gitconfig"
git config --file "$BOX/gitconfig" user.name "测试"
git config --file "$BOX/gitconfig" user.email "test@example.com"

# ---------------------------------------------------------------- 语法
part "脚本语法"
while IFS= read -r f; do check "语法：$f" "$SH" -n "$ROOT/$f"
done < <(cd "$ROOT" && git ls-files -co --exclude-standard | grep -E '\.sh$|/hooks/' | grep -v '^\.agents/design-kit/')

# 变量后面紧跟中文要写成 ${x}：终端不是 UTF-8 时，$x 会把中文的字节也当成变量名
bare=$(cd "$ROOT" && git ls-files -co --exclude-standard | grep -E '\.(sh|yml)$|/hooks/' | grep -v '^\.agents/design-kit/' |
  while IFS= read -r f; do LC_ALL=C grep -nE '\$[A-Za-z_][A-Za-z0-9_]*['$'\x80''-'$'\xff'']' "$f" | grep -vE '^[0-9]+:[[:space:]]*#' | sed "s|^|$f:|"; done)
if [ -n "$bare" ]; then no "变量后面紧跟中文，要写成 \${x}："; printf '%s\n' "$bare" | cut -d: -f1,2 | sed 's/^/     /'; else ok; fi

# ---------------------------------------------------------------- 提交前检查
part "提交前检查 pre-commit"
R="$BOX/hook"; mkdir -p "$R"; cd "$R" || exit 1
git init -q -b main
HOOK="$ROOT/templates/project/.ship/hooks/pre-commit"
try() { # 文件名 内容 → 运行检查，返回它的退出码
  git rm -rq --cached . >/dev/null 2>&1; rm -rf ./*
  mkdir -p "$(dirname "$1")"; printf '%s\n' "$2" > "$1"
  git add -f -- "$1"; OUT=$("$SH" "$HOOK" 2>&1); local rc=$?
  git --literal-pathspecs rm -q --cached -- "$1"; rm -f -- "$1"; return $rc
}
stop() { if try "$2" "$3"; then no "应该拦下：$1"; elif ! has "$OUT" "✋"; then no "拦下了但没有说明原因：$1"; else ok; fi; }
let_() { if try "$2" "$3"; then ok; else no "不该拦：$1 → $(printf '%s' "$OUT" | head -1)"; fi; }

n32=0a1b2c3d4e5f6a7b8c9d0e1f2a3b4c5d
jwt() { local p; p=$(printf '{"iss":"supabase","role":"%s","iat":1}' "$1" | base64 | tr -d '\n=' | tr '/+' '_-'); echo "eyJhbGciOiJIUzI1NiJ9.$p.c2lnbmF0dXJl"; }
P=postgres
stop "sk- 密钥"            a.ts "const k = '""sk""-ant-$n32'"
stop "Google 密钥"         a.ts "k = '""AI""zaSyA${n32}ab'"
stop "GitHub 令牌"         a.ts "ghp""_${n32}abcd"
stop "GitHub 细粒度令牌"   a.ts "github""_pat_${n32}_${n32}"
stop "AWS 密钥"            a.ts "AK""IA0123456789ABCDEF"
stop "Stripe 正式密钥"     a.ts "sk""_live_$n32"
stop "Supabase 服务端密钥" a.ts "sb""_secret_$n32"
stop "service_role JWT"    a.ts "$(jwt service_role)"
let_ "anon JWT 可以公开"   a.ts "$(jwt anon)"
stop "Sentry 令牌"         a.ts "sn""trys_${n32}$n32"
stop "Resend 密钥"         a.ts "re""_Ab12Cd34_$n32"
stop "带密码的连接串"      a.md "$P""ql://$P.abc:Hunter22x@db.example.com:5432/$P"
let_ "占位连接串"          a.md "$P""ql://$P:[YOUR-PASSWORD]@db.example.com:5432/$P"
let_ "本机数据库"          a.md "$P""ql://$P:$P@localhost:5432/$P"
stop "私钥"                a.txt "-----BEGIN RSA ""PRIVATE KEY-----"
stop "写死的 api_key"      a.ts "const api_key = \"$n32\""
stop "写死的纯字母密码"    a.ts "password: \"abcdefghijklmnopqrstuvwx\""
stop ".env.local"          .env.local "A=1"
stop "子目录 .env"         app/.env.production "A=1"
let_ ".env.example"        .env.example "OPENAI_API_KEY="
stop "证书"                dev.p12 "x"
stop "本机路径"            a.md "图在 /Us""ers/someone/Desktop/a.png"
let_ "占位路径"            a.md "图在 /Us""ers/<你的用户名>/Desktop"
let_ "接口路径 /api/Users" a.ts "fetch('/api/Us""ers/list')"
let_ "从环境变量读取"      a.ts "const apiKey = process.env.NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY_V2"
let_ "task- 开头的类名"    a.css ".task-list-item-container-wrapper-2 { color: red }"
let_ "mask- 开头的类名"    a.css ".mask-radial-gradient-from-center-50 {}"
stop "中文文件名"          "说明 文档.md" "sk""-proj-$n32"
stop "中文文件夹里的 .env" "备份/.env" "A=1"
stop "文件名含方括号"      "app/[id]/page.tsx" "sk""-proj-$n32"
stop "文件名含引号"        'a"b.ts' "sk""-proj-$n32"
try a.ts "const k = 'sk""-ant-$n32'"
if has "$OUT" "$n32"; then no "拦下时不该把密钥打印出来"; else ok; fi
# 旧内容里有、这次没改到的，不重复拦；删掉密钥的提交要放行
printf 'sk%s\nb\n' "-ant-$n32" > old.ts; git add old.ts; git commit -qm x --no-verify
printf 'sk%s\nc\n' "-ant-$n32" > old.ts; git add old.ts; check "只查新增的行" "$SH" "$HOOK"
printf 'c\n' > old.ts; git add old.ts; check "删掉密钥的提交放行" "$SH" "$HOOK"

# ---------------------------------------------------------------- 新建项目
part "新建项目 new-project.sh"
NEW="$ROOT/.agents/skills/zero-ship/scripts/new-project.sh"
for s in "" a A-b yoga- -yoga yo--ga "yo ga" 瑜伽 aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa; do
  deny "不合格的项目名「${s}」应被拒绝" "$SH" "$NEW" "$s" 想法 1 "$BOX/p"
done
deny "章节 4 应被拒绝" "$SH" "$NEW" yoga 想法 4 "$BOX/p"
deny "缺想法应被拒绝" "$SH" "$NEW" yoga "" 1 "$BOX/p"
idea='瑜伽 & "约课" $HOME /斜杠\ @x'
check "新建项目" "$SH" "$NEW" yoga-booking "$idea" 2 "$BOX/p"
D="$BOX/p/yoga-booking"
check "想法原样写入（含特殊符号）" grep -rqF -- "$idea" "$D/.ship/progress.md"
if grep -rq '{{' "$D" --exclude-dir=.git; then no "还有没替换的占位符"; else ok; fi
check "提交前检查可执行" test -x "$D/.ship/hooks/pre-commit"
check "只有一个提交，没有遗漏的文件" test "$(git -C "$D" rev-list --count HEAD)$(git -C "$D" status --porcelain)" = 1
printf 'sk%s\n' "-ant-$n32" > "$D/密钥.txt"; git -C "$D" add -A
deny "新项目里提交密钥会被拦" git -C "$D" commit -qm 测试
deny "同名项目不覆盖" "$SH" "$NEW" yoga-booking 想法 1 "$BOX/p"

# ---------------------------------------------------------------- 第 0 关脚本（假 HOME + 仓库副本）
part "第 0 关脚本"
copy() { mkdir -p "$1" && (cd "$ROOT" && tar cf - .agents/skills templates) | tar xf - -C "$1"; }
copy "$BOX/zs1"
export REAL_HOME=$HOME; export HOME="$BOX/home/secretname"
mkdir -p "$HOME/.claude" "$HOME/.codex" "$HOME/.gemini" "$BOX/bin"
printf '#!/bin/sh\necho 1.0\n' > "$BOX/bin/claude"; chmod +x "$BOX/bin/claude"
OLDPATH=$PATH; export PATH="$BOX/bin:$PATH"
S=.agents/skills/ship-setup/scripts
check "链接 Skill" "$SH" "$BOX/zs1/$S/link-skills.sh"
n=$(ls "$BOX"/zs1/.agents/skills/*/SKILL.md | wc -l | tr -d ' ')
check "Claude 的 Skill 齐全" test "$(ls "$HOME/.claude/skills" | wc -l | tr -d ' ')" = "$n"
check "Codex/Gemini 的 Skill 齐全" test "$(ls "$HOME/.agents/skills" | wc -l | tr -d ' ')" = "$n"
out=$("$SH" "$BOX/zs1/$S/link-skills.sh"); if has "$out" "新链接"; then no "重复执行不该新建链接"; else ok; fi
ln -s "$BOX/nowhere/.agents/skills/other-tool" "$HOME/.claude/skills/other-tool"   # 别人的失效链接
mv "$BOX/zs1" "$BOX/zs2"
check "仓库挪位置后重新链接" "$SH" "$BOX/zs2/$S/link-skills.sh"
check "挪位置后链接有效" test -f "$HOME/.claude/skills/zero-ship/SKILL.md"
check "不碰别的工具的链接" test -L "$HOME/.claude/skills/other-tool"

printf '# 我的规则\n\n- 保留这句\n' > "$HOME/.claude/CLAUDE.md"
mkdir -p "$HOME/dot"; : > "$HOME/dot/agents.md"; ln -s "$HOME/dot/agents.md" "$HOME/.codex/AGENTS.md"
check "写全局规则" "$SH" "$BOX/zs2/$S/write-global-rules.sh"
check "保留原有内容" grep -q 保留这句 "$HOME/.claude/CLAUDE.md"
check "符号链接还在" test -L "$HOME/.codex/AGENTS.md"
check "写到链接指向的文件" grep -q zero-ship:begin "$HOME/dot/agents.md"
cp "$HOME/.claude/CLAUDE.md" "$BOX/before"
"$SH" "$BOX/zs2/$S/write-global-rules.sh" >/dev/null 2>&1; check "重复执行内容不变" cmp "$BOX/before" "$HOME/.claude/CLAUDE.md"
echo "- 新规则" >> "$BOX/zs2/templates/global/rules.md"; "$SH" "$BOX/zs2/$S/write-global-rules.sh" >/dev/null 2>&1
check "规则更新后只有一段" test "$(grep -c zero-ship:begin "$HOME/.claude/CLAUDE.md")$(grep -c 新规则 "$HOME/.claude/CLAUDE.md")" = 11
echo '<!-- zero-ship:begin -->' >> "$HOME/.claude/CLAUDE.md"; cp "$HOME/.claude/CLAUDE.md" "$BOX/before"
deny "标记被改坏时报错" "$SH" "$BOX/zs2/$S/write-global-rules.sh"
check "标记被改坏时不动文件" cmp "$BOX/before" "$HOME/.claude/CLAUDE.md"

out=$("$SH" "$BOX/zs2/$S/check.sh" 2>"$BOX/err")
if has "$out" "**结论："; then ok; else no "体检没有给出结论"; fi
if has "$out" secretname; then no "体检结果里出现了用户名"; else ok; fi
if [ -s "$BOX/err" ]; then no "体检有报错输出：$(head -1 "$BOX/err")"; else ok; fi
if has "$out" "❌ | 关卡 Skill"; then no "Skill 都链接好了，体检却报缺"; else ok; fi
rm "$HOME/.claude/skills/ship-style"                                   # 少链接一个：以前只查其中两个，发现不了
out=$("$SH" "$BOX/zs2/$S/check.sh" 2>/dev/null)
if has "$out" "❌ | 关卡 Skill（Claude） | 还差 ship-style"; then ok; else no "少链接一个 Skill，体检没有发现"; fi
check "重跑链接后补齐" "$SH" "$BOX/zs2/$S/link-skills.sh"
out=$("$SH" "$BOX/zs2/$S/check.sh" 2>/dev/null)
if has "$out" "❌ | 关卡 Skill"; then no "重跑链接后体检仍报缺"; else ok; fi
# 只装了 Antigravity CLI（命令 agy）也要认得出：它和 Gemini CLI 读同样的位置
mkdir -p "$BOX/home2" "$BOX/agy"; printf '#!/bin/sh\necho 1.0\n' > "$BOX/agy/agy"; chmod +x "$BOX/agy/agy"
out=$(HOME="$BOX/home2" PATH="$BOX/agy:/usr/bin:/bin" "$SH" -c '. "$1"; installed_ais' _ "$BOX/zs2/$S/ais.sh")
if has "$out" Gemini; then ok; else no "只装了 agy 时没有认出来"; fi
# 开源工具：只装 OpenCode 或 Qwen Code 也能链接 Skill、写规则、通过体检
for pair in "opencode:OpenCode:.config/opencode/AGENTS.md" "qwen:Qwen:.qwen/QWEN.md"; do
  cmd=${pair%%:*}; rest=${pair#*:}; ai=${rest%%:*}; rf=${rest#*:}; h="$BOX/home-$cmd"
  mkdir -p "$h" "$BOX/only-$cmd"; printf '#!/bin/sh\necho 1.0\n' > "$BOX/only-$cmd/$cmd"; chmod +x "$BOX/only-$cmd/$cmd"
  only() { HOME="$h" PATH="$BOX/only-$cmd:/usr/bin:/bin" "$SH" -c '_x=$1; . "$_x/ais.sh"; has_claude() { false; }; has_codex() { false; }; has_gemini() { false; }; '"$1" _ "$BOX/zs2/$S"; }
  check "只装 $ai 能认出来" test "$(only installed_ais)" = "$ai"
  check "$ai 的规则位置" test "$(only "ai_rules_file $ai")" = "$h/$rf"
  check "$ai 链接 Skill" env HOME="$h" PATH="$BOX/only-$cmd:/usr/bin:/bin" "$SH" "$BOX/zs2/$S/link-skills.sh"
  check "$ai 能读到总入口" test -f "$h/.agents/skills/zero-ship/SKILL.md"
done
# OpenCode 没有自己的规则文件时沿用 Claude 的；硬建一份会让学员原来的规则失效
mkdir -p "$BOX/home-both/.claude"; : > "$BOX/home-both/.claude/CLAUDE.md"
out=$(HOME="$BOX/home-both" "$SH" -c '. "$1"; ai_rules_file OpenCode' _ "$BOX/zs2/$S/ais.sh")
check "OpenCode 沿用 Claude 的规则" test "$out" = "$BOX/home-both/.claude/CLAUDE.md"
mkdir -p "$BOX/home-both/.config/opencode"; : > "$BOX/home-both/.config/opencode/AGENTS.md"
out=$(HOME="$BOX/home-both" "$SH" -c '. "$1"; ai_rules_file OpenCode' _ "$BOX/zs2/$S/ais.sh")
check "OpenCode 有自己的规则就用自己的" test "$out" = "$BOX/home-both/.config/opencode/AGENTS.md"
export HOME=$REAL_HOME PATH=$OLDPATH

# ---------------------------------------------------------------- Lighthouse 脚本（假的 npm / npx / serve）
part "网页体检 lighthouse.sh"
A="$BOX/lh/app"; mkdir -p "$A/scripts" "$A/node_modules/.bin" "$A/node_modules/playwright" "$BOX/fake"
cp "$ROOT/.agents/skills/ship-test/lighthouse.sh" "$A/scripts/"
echo 'module.exports={chromium:{executablePath:()=>"/x/chrome"}}' > "$A/node_modules/playwright/index.js"
cat > "$BOX/fake/npm" <<'E'
#!/bin/sh
echo build >> ../npm.log; mkdir -p out; echo ok > out/index.html
E
cat > "$BOX/fake/npx" <<'E'
#!/bin/sh
echo "$*" >> ../npx.log
for a in "$@"; do case $a in --output-path=*) o=${a#--output-path=};; esac; done
s=${FAKE_SCORE:-0.95}
echo "{\"categories\":{\"performance\":{\"score\":$s},\"accessibility\":{\"score\":1}}}" > "$o"
E
cat > "$A/node_modules/.bin/serve" <<'E'
#!/usr/bin/env node
require('fs').writeFileSync('../serve.pid', String(process.pid));
require('http').createServer((q, r) => r.end('ok')).listen(Number(process.argv[4]));
E
chmod +x "$BOX"/fake/* "$A/node_modules/.bin/serve"
port=$(node -e 'const s=require("net").createServer().listen(0,()=>{console.log(s.address().port);s.close()})')
lh() { (cd "$A" && PATH="$BOX/fake:$PATH" LH_PORT=$port "$SH" scripts/lighthouse.sh "$@"); }
check "静态项目：构建、起服务、检查" lh
check "两种预设都跑了" test "$(wc -l < "$BOX/lh/npx.log" | tr -d ' ')" = 2
sleep 1; deny "结束后不留本地服务" kill -0 "$(cat "$BOX/lh/serve.pid")"
rm -f "$BOX/lh/npm.log"; check "传网址" lh https://example.com/
deny "传网址时不构建" test -f "$BOX/lh/npm.log"
FAKE_SCORE=0.5; export FAKE_SCORE; deny "低于门槛要失败" lh https://example.com/; unset FAKE_SCORE
echo '{}' > "$A/h.json"; : > "$BOX/lh/npx.log"
check "带请求头" env LH_HEADERS=h.json PATH="$BOX/fake:$PATH" "$SH" -c 'cd "$1" && "$2" scripts/lighthouse.sh https://example.com/' _ "$A" "$SH"
check "请求头用完整路径" grep -q -- "--extra-headers=/.*h.json" "$BOX/lh/npx.log"

# ---------------------------------------------------------------- 文档
part "文档与仓库内容"
cd "$ROOT" || exit 1
node tests/docs.mjs; if [ $? = 0 ]; then ok; else no "文档检查没通过（见上面）"; fi
C=.agents/skills/ship-polish/scripts/check-contrast.mjs
check "对比度：黑白通过" node $C "#000" "#fff"
deny "对比度：浅灰白底不通过" node $C "#aaa" "#fff"

echo
if [ $bad = 0 ]; then echo "全部通过：$pass 项"; else echo "没通过 $bad 项，通过 $pass 项"; exit 1; fi
