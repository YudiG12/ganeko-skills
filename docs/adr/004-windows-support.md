# ADR 004: Windows support for the scripts

| Status | Date | Deciders |
|---|---|---|
| Proposed | 2026-12-17 | Contributor (PR) |

## Context
The skills were written on macOS/Linux and assume POSIX: the Python venv lives at `bin/python`, `install.sh` needs `rsync`, and the re-exec in `sr.py` uses `os.execv`. On Windows (Git Bash, user profile `C:\Users\<name>` with a space and an accent) three things broke:

1. **venv layout.** Windows venvs put the interpreter in `Scripts/python.exe`. `setup.sh`, `stage.sh`, `voice.sh`, `sr.py` and `test_sr.py` all hard-coded `bin/python`, so `sr.py` tried to install `fsrs` into a path that does not exist and the 9 tests failed.
2. **`os.execv` with spaces.** On Windows `execv` builds the command line without quoting. `sr.py` re-executes itself with the venv interpreter; with `C:\Users\Dã Yaweh\...` the program path is split at the space and Python tries to open `C:\Users\Dã` as a script.
3. **No `rsync`.** Git Bash does not ship it, so `install.sh` stops before copying anything.

Not fixed here (see Consequences): the video narrator's dependency, and rendering on Windows.

## Decision
- **Interpreter path by OS.** Use `bin/python` when it exists, otherwise `Scripts/python.exe`. The POSIX path is tried first, so macOS and Linux behave as before.
- **`sr.py` re-executes with `subprocess.run`** and exits with the child's return code. `subprocess` quotes arguments on every platform.
- **`install.sh` falls back to `tar`** when `rsync` is missing. `tar` ships with Git Bash. Both branches exclude `node_modules` and overwrite in place, as `rsync -a` did.
- **`setup.sh` checks `pyvenv.cfg`** to decide whether the venv exists, not the interpreter path, so it does not recreate a valid venv on Windows.

## Alternatives considered
| Option | Why not |
|---|---|
| Require WSL | Changes the install story for every Windows user and adds a Linux layer to skills that run on the Windows side too |
| Keep `os.execv` on POSIX and use `subprocess` only on Windows | Two code paths for the same behaviour; `subprocess` is equivalent here (stdin, stdout and exit code are inherited) |
| Install `rsync` on Windows | A system package the installer should not require |

## Consequences
- On macOS and Linux, `sr.py` now runs as a child process instead of replacing itself. One extra process per call; the behaviour is the same. **Not tested on POSIX in this change** (only on Windows, 9/9 tests passing).
- **Known limit, not fixed:** `kokoro` 0.7.x, which `tts/kokoro.py` uses, declares `Requires-Python <3.13`. On Python 3.13 the resolver cannot install it and `setup.sh` leaves an older kokoro whose `KPipeline` has no `repo_id` argument, so narration fails. Windows users with Python 3.13 need Python 3.12 for the video lesson. `setup.sh` should pin `kokoro` and check the interpreter version; that is a follow-up.
- **Not verified on Windows:** `stage.sh` (its `ln -s` for `node_modules` needs symlink rights on Windows), `review.sh` and `render.sh` (Remotion + Chrome). The narration step blocked the end-to-end run.
