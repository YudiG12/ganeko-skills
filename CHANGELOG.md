# Changelog

## Unreleased

### Fixed
- Windows (Git Bash) support for `video-lesson`, `arch-maps` and `scripts/install.sh`: venv in `Scripts/` or `bin/`, `python` when `python3` is the Store stub, a junction instead of `ln -s` for `node_modules`, Chrome found on Windows paths, UTF-8 file I/O, `\r` stripped from Python output, `tar` when `rsync` is missing.
- `video-lesson` setup picks a Python 3.10–3.12 (Kokoro does not install on 3.13+); faster-whisper runs on CPU by default (`VIDEO_LESSON_WHISPER_DEVICE` to change).

### Changed
- README is a catalog: skills grouped by job, a README per skill, banner and HLD generated from one `CATALOG` list.

### Added
- `spaced-repetition` skill (beta): Anki-style review with active recall, scheduled by FSRS.
- `quiz` skill (beta): Socratic quiz on a PR, code, a doc or a concept.
- `arch-maps` skill (beta): LLD, flow maps, HLD and banner from a script, rendered and checked.
- `lesson` and `video-lesson` skills (beta). [ADR 001](docs/adr/001-atomic-skills.md), [ADR 002](docs/adr/002-beta-folder.md)
- `--tts` narrator flag with local Kokoro as default, faster-whisper alignment. [ADR 003](docs/adr/003-open-source-by-default.md)
- Theater page (`video.html`) built by `scripts/page.py`.
- `scripts/install.sh`, README images, AGENTS.md.
- `lesson --dark`: optional dark theme; light stays the default.
