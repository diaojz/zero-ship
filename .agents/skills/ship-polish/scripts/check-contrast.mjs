#!/usr/bin/env node
// 按 WCAG 2.1 计算颜色对比度。
// 用法：node check-contrast.mjs <前景> <背景> [<前景2> <背景2> ...]
// 例：node check-contrast.mjs "#1D2430" "#F6F7F9" "#FFFFFF" "#0F766E"
// 输出每组的对比度和等级：正文需 >= 4.5，大号文字/界面图形需 >= 3。

function parseHex(hex) {
  let h = String(hex).trim().replace(/^#/, '');
  if (h.length === 3) h = h.split('').map((c) => c + c).join('');
  if (!/^[0-9a-f]{6}$/i.test(h)) {
    throw new Error(`颜色格式不对：${hex}（需要 #RRGGBB 或 #RGB）`);
  }
  return [0, 2, 4].map((i) => parseInt(h.slice(i, i + 2), 16) / 255);
}

function luminance(rgb) {
  const [r, g, b] = rgb.map((v) =>
    v <= 0.03928 ? v / 12.92 : Math.pow((v + 0.055) / 1.055, 2.4)
  );
  return 0.2126 * r + 0.7152 * g + 0.0722 * b;
}

function ratio(a, b) {
  const la = luminance(parseHex(a));
  const lb = luminance(parseHex(b));
  return (Math.max(la, lb) + 0.05) / (Math.min(la, lb) + 0.05);
}

const args = process.argv.slice(2);
if (args.length < 2 || args.length % 2 !== 0) {
  console.error('用法：node check-contrast.mjs <前景> <背景> [<前景2> <背景2> ...]');
  process.exit(2);
}

let failed = false;
for (let i = 0; i < args.length; i += 2) {
  const fg = args[i];
  const bg = args[i + 1];
  const r = ratio(fg, bg);
  const body = r >= 4.5;
  const large = r >= 3;
  if (!body) failed = true;
  const verdict = body ? '✅ 正文通过' : large ? '⚠️ 仅大号文字/图形通过' : '❌ 不通过';
  console.log(`${fg} on ${bg}: ${r.toFixed(2)}:1  ${verdict}`);
}
process.exit(failed ? 1 : 0);
