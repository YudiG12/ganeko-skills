#!/usr/bin/env bash
# Regenerates every diagram (LLD v1, flow maps, banner, HLD) and renders them to PNG at 2x.
set -euo pipefail
cd "$(dirname "$0")/.."
# python3 on macOS/Linux; on Windows `python3` is often the Microsoft Store stub, so fall back to python
PYTHON=python3; python3 -c "" >/dev/null 2>&1 || PYTHON=python
# Chrome: $CHROME, else the usual macOS / Windows / Linux locations
if [ -z "${CHROME:-}" ]; then
  for c in "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
           "/c/Program Files/Google/Chrome/Application/chrome.exe" \
           "/c/Program Files (x86)/Google/Chrome/Application/chrome.exe" \
           "${LOCALAPPDATA:-}/Google/Chrome/Application/chrome.exe" \
           "$(command -v google-chrome || true)" "$(command -v chromium || true)"; do
    [ -n "$c" ] && [ -x "$c" ] && { CHROME="$c"; break; }
  done
fi
[ -n "${CHROME:-}" ] || { echo "✗ Chrome not found; set CHROME to its path"; exit 1; }
# Windows Chrome needs C:/... paths, not Git Bash's /c/...
winpath() { if command -v cygpath >/dev/null; then cygpath -m "$1"; else echo "$1"; fi; }
shot() { local out; out="$(winpath "$PWD/$4")"; "$CHROME" --headless=new --disable-gpu --hide-scrollbars --force-device-scale-factor=2 --virtual-time-budget=4000 --window-size="$2,$3" --screenshot="$out" "file:///$(winpath "$PWD/$1" | sed 's|^/||')" 2>/dev/null; }
size() { "$PYTHON" -c "import re,sys;m=re.search(r'viewBox=\"0 0 (\d+) (\d+)',open(sys.argv[1],encoding='utf-8').read());print(m[1],m[2])" "$1" | tr -d '\r'; }
"$PYTHON" architecture/draw_flows.py >/dev/null
for f in architecture/v*.svg architecture/flows/*.svg; do read w h < <(size "$f"); shot "$f" "$w" "$h" "${f%.svg}.png"; done
if [ -f assets/build.py ]; then
  bh=$("$PYTHON" assets/build.py | tr -d '\r')
  shot assets/banner.html 1280 "$bh" assets/banner.png
  shot assets/hld.html 1200 500 assets/hld-light.png
fi
echo "rendered; now open every PNG and check it"
