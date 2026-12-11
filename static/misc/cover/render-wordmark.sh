#!/usr/bin/env bash
# Render wordmark.html to transparent 1200x1000 PNGs with headless Chrome:
#   img/interrupt-wordmark.png          dark text, for light backgrounds
#   img/interrupt-wordmark-on-dark.png  light text, for dark backgrounds
#
# Usage: misc/cover/render-wordmark.sh [output-dir]
# Default output dir: img/

set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
repo="$(cd "$here/../.." && pwd)"
out="${1:-$repo/img}"

chrome="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"

render() {
  "$chrome" --headless=new --disable-gpu --hide-scrollbars \
    --force-device-scale-factor=1 \
    --default-background-color=00000000 \
    --window-size=1200,1000 \
    --virtual-time-budget=2000 \
    --screenshot="$2" \
    "file://$here/wordmark.html$1"
  echo "Wrote $2"
}

render "" "$out/interrupt-wordmark.png"
render "#dark" "$out/interrupt-wordmark-on-dark.png"
