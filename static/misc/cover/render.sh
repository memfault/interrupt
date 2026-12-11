#!/usr/bin/env bash
# Render cover.html to a 1200x630 PNG with headless Chrome.
#
# Usage: misc/cover/render.sh [output.png]
# Default output: img/interrupt-cover-1200px.png

set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
repo="$(cd "$here/../.." && pwd)"
out="${1:-$repo/img/interrupt-cover-1200px.png}"

chrome="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"

"$chrome" --headless=new --disable-gpu --hide-scrollbars \
  --force-device-scale-factor=1 \
  --window-size=1200,630 \
  --virtual-time-budget=2000 \
  --screenshot="$out" \
  "file://$here/cover.html"

echo "Wrote $out"
