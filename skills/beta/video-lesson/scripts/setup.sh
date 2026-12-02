#!/usr/bin/env bash
# One-time setup: Python env for narration + alignment, Node deps for the Remotion engine. Needs python3.10–3.12 (kokoro), node 18+, ffmpeg.
set -e
S="$(cd "$(dirname "$0")/.." && pwd)"; V="${VIDEO_LESSON_VENV:-$HOME/.cache/video-lesson/venv}"
vpy() { if [ -x "$V/Scripts/python.exe" ]; then echo "$V/Scripts/python.exe"; else echo "$V/bin/python"; fi; }
# a base Python kokoro supports (3.10–3.12): the Windows `py` launcher first, then python3 / python
base_py() {
  for v in 3.12 3.11 3.10; do py -$v -c "" >/dev/null 2>&1 && { echo "py -$v"; return; }; done
  for c in python3 python; do
    "$c" -c "import sys; sys.exit(not ((3,10) <= sys.version_info[:2] <= (3,12)))" >/dev/null 2>&1 && { echo "$c"; return; }
  done
  return 1
}
if [ ! -x "$(vpy)" ]; then
  B="$(base_py)" || { echo "✗ needs Python 3.10–3.12 (kokoro does not install on 3.13+). Install one, e.g. 'winget install Python.Python.3.12', and rerun."; exit 1; }
  $B -m venv "$V"
fi
PY="$(vpy)"
"$PY" -m pip --version >/dev/null 2>&1 || "$PY" -m ensurepip >/dev/null
"$PY" -m pip install -q kokoro faster-whisper soundfile numpy
(cd "$S/engine" && npm install --silent)
echo "ok: python at $PY, engine deps installed"
