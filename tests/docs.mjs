// 文档检查：相对链接和图片存在、锚点对得上、Skill 里 $ZS/… 指向的文件存在、
// Skill 不写「学员项目里没有」的裸路径、Skill 头部完整、没有个人信息。由 tests/run.sh 调用。
import { execFileSync } from 'node:child_process';
import { existsSync, readFileSync } from 'node:fs';
import { basename, dirname, join, normalize } from 'node:path';

const files = execFileSync('git', ['ls-files', '-coz', '--exclude-standard'], { encoding: 'utf8' })
  .split('\0').filter((f) => f && existsSync(f) && !f.startsWith('.agents/design-kit/'));
const errors = [];
const err = (f, line, msg) => errors.push(`${f}:${line} ${msg}`);
const read = (f) => readFileSync(f, 'utf8');
const lines = (s) => s.split('\n');

// GitHub 生成锚点的规则：转小写，去掉标点，空格变连字符
const slug = (h) => h.replace(/\[([^\]]*)\]\([^)]*\)/g, '$1').replace(/[`*]/g, '').trim().toLowerCase()
  .replace(/[^\p{L}\p{N}\p{M}\s_-]/gu, '').replace(/\s/g, '-');
const anchors = (f) => {
  const seen = {}, out = new Set();
  let code = false;
  for (const l of lines(read(f))) {
    if (/^\s*```/.test(l)) code = !code;
    const m = !code && l.match(/^#{1,6}\s+(.*)$/);
    if (!m) continue;
    const s = slug(m[1]);
    out.add(seen[s] ? `${s}-${seen[s]}` : s);
    seen[s] = (seen[s] || 0) + 1;
  }
  return out;
};

for (const f of files.filter((f) => f.endsWith('.md'))) {
  let code = false;
  lines(read(f)).forEach((l, i) => {
    if (/^\s*```/.test(l)) { code = !code; return; }
    if (code) return;
    for (const m of l.replace(/`[^`]*`/g, '').matchAll(/\]\(([^)\s]+)[^)]*\)|<img[^>]+src="([^"]+)"/g)) {
      const url = decodeURI(m[1] || m[2]);
      if (/^([a-z]+:|\/\/)/i.test(url) || /[<{]/.test(url)) continue;
      const [path, hash] = url.split('#');
      const target = path ? normalize(join(dirname(f), path)) : f;
      if (!existsSync(target)) err(f, i + 1, `链接失效：${url}`);
      else if (hash && target.endsWith('.md') && !anchors(target).has(hash.toLowerCase())) err(f, i + 1, `锚点不存在：${url}`);
    }
  });
}

for (const f of files.filter((f) => /^(\.agents\/skills|templates)\/.*\.(md|sh|yml|ts)$/.test(f))) {
  lines(read(f)).forEach((l, i) => {
    for (const m of l.matchAll(/\$ZS\/([A-Za-z0-9_.\/-]+)/g)) {
      const p = m[1].replace(/[.\/]+$/, '');
      if (/^(my|\.ship)(\/|$)/.test(p)) continue; // 学员本机才有
      if (!existsSync(p)) err(f, i + 1, `$ZS 里没有这个文件：${p}`);
    }
    // 关卡 Skill 在学员的项目文件夹里运行，规范和经验库都在 Zero Ship 仓库里，必须写 $ZS/
    if (/^\.agents\/skills\/.*\.md$/.test(f)) {
      const bare = l.match(/(^|[^\w$/.])((docs\/standards|docs\/workflow\.md|\.agents\/design-kit|my\/(rules|cases|style-library|prompts|skills|feedback|README))[\w./-]*)/);
      if (bare) err(f, i + 1, `要写成 $ZS/${bare[2]}`);
    }
  });
}

for (const f of files.filter((f) => /^\.agents\/skills\/[^/]+\/SKILL\.md$/.test(f))) {
  const head = read(f).match(/^---\n([\s\S]*?)\n---\n/)?.[1] ?? '';
  const name = head.match(/^name: (.+)$/m)?.[1];
  const desc = head.match(/^description: (.+)$/m)?.[1] ?? '';
  if (name !== basename(dirname(f))) err(f, 1, 'name 和文件夹名不一致');
  if (!desc || desc.length > 1024) err(f, 1, 'description 为空或超过 1024 字符');
}

// 公开仓库：不能有邮箱、手机号、本机路径、内网地址。只报位置，不打印内容
const privacy = [
  ['邮箱', /[\w.+-]+@(?!example\.|users\.noreply\.github|x\.|2x|latest)[a-z0-9-]+(\.[a-z]{2,})+/i],
  ['手机号', /(^|[^\d.])1[3-9]\d{9}(?!\d)/],
  ['本机路径', /(^|[^\w.-])\/(Users|home)\/[a-z][\w.-]*\//],
  ['内网地址', /\b(192\.168|10\.\d{1,3}|172\.(1[6-9]|2\d|3[01]))\.\d{1,3}\.\d{1,3}\b/],
];
for (const f of files.filter((f) => /\.(md|sh|ya?ml|m?[jt]sx?|json|html|svg|css|txt)$|\/hooks\//.test(f))) {
  if (f.startsWith('tests/')) continue;
  lines(read(f)).forEach((l, i) => privacy.forEach(([n, re]) => re.test(l) && err(f, i + 1, `疑似${n}`)));
}

errors.forEach((e) => console.log(`  ${e}`));
process.exit(errors.length ? 1 : 0);
