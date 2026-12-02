# sourced by render.sh / review.sh: builds an isolated engine copy for one lesson in $E
S="$(cd "$(dirname "$0")/.." && pwd)"; L="$(cd "$1" && pwd)"; slug="$(basename "$L")"
V="${VIDEO_LESSON_VENV:-$HOME/.cache/video-lesson/venv}"
if [ -x "$V/Scripts/python.exe" ]; then PY="$V/Scripts/python.exe"; else PY="$V/bin/python"; fi
case "$(uname -s)" in MINGW*|MSYS*|CYGWIN*) WIN=1;; *) WIN=0;; esac
E="${TMPDIR:-/tmp}/video-lesson-$slug"
# on Windows node_modules is a junction: drop the link itself before rm -rf so its target is never touched
[ $WIN = 1 ] && [ -d "$E/node_modules" ] && MSYS_NO_PATHCONV=1 cmd /c rmdir "$(cygpath -w "$E/node_modules")" >/dev/null 2>&1
rm -rf "$E"; mkdir -p "$E"
cp -R "$S/engine/src" "$S/engine/public" "$S/engine/package.json" "$S/engine/tsconfig.json" "$E/"
# Git Bash's ln -s copies the folder unless Developer Mode is on; a junction needs no special rights
if [ $WIN = 1 ]; then MSYS_NO_PATHCONV=1 cmd /c mklink /J "$(cygpath -w "$E/node_modules")" "$(cygpath -w "$S/engine/node_modules")" >/dev/null
else ln -s "$S/engine/node_modules" "$E/node_modules"; fi
mkdir -p "$E/src/eps"
cp "$L/scenes.tsx" "$E/src/eps/current.tsx"; cp "$L/anchors.json" "$E/src/eps/current.anchors.json"; cp "$L/words.json" "$E/src/eps/current.words.json"
cp "$L/audio.mp3" "$E/public/current.mp3"
cd "$E"
# a free port: Remotion's default 3000 is often taken by a dev server, which makes it load the wrong page
PORT="$("$PY" -I -c 'import socket; s=socket.socket(); s.bind(("",0)); print(s.getsockname()[1])' | tr -d '\r')"
