#!/usr/bin/env bash
# One-time setup: Python env for narration + alignment, Node deps for the Remotion engine. Needs python3.10+, node 18+, ffmpeg.
set -e
S="$(cd "$(dirname "$0")/.." && pwd)"; V="${VIDEO_LESSON_VENV:-$HOME/.cache/video-lesson/venv}"
[ -f "$V/pyvenv.cfg" ] || python3 -m venv "$V"
PY="$V/bin/python"; [ -x "$PY" ] || PY="$V/Scripts/python.exe"   # Windows venvs use Scripts/
"$PY" -m pip --version >/dev/null 2>&1 || "$PY" -m ensurepip >/dev/null
"$PY" -m pip install -q kokoro faster-whisper soundfile numpy
(cd "$S/engine" && npm install --silent)
echo "ok: python at $PY, engine deps installed"
