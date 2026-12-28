#!/bin/bash
# 重新生成 README 的动图：bash docs/images/src/render.sh demo compare（需要 agent-browser、ffmpeg）
cd "$(dirname "$0")" || exit 1
FPS=10; AB="agent-browser --session zero-ship-gif"
for n in "$@"; do
  f=$(mktemp -d); $AB set viewport 1000 600 >/dev/null; $AB open "file://$PWD/$n.html" >/dev/null; $AB wait 500 >/dev/null
  total=$($AB eval "Math.round(DUR*$FPS)" | tr -dc 0-9)
  for ((i=0; i<total; i++)); do $AB eval "seek($i/$FPS)" >/dev/null; $AB screenshot "$(printf '%s/%04d.png' "$f" "$i")" >/dev/null; done
  ffmpeg -v error -y -framerate $FPS -i "$f/%04d.png" -vf "split[a][b];[a]palettegen=max_colors=160:stats_mode=full[p];[b][p]paletteuse=dither=bayer:bayer_scale=4:diff_mode=rectangle" "../$n.gif"
  echo "$n.gif：$total 帧，$(du -h "../$n.gif" | cut -f1)"; cp "$f"/*.png "${KEEP:-$f}/" 2>/dev/null; rm -rf "$f"
done
$AB close >/dev/null
