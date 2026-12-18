# Changelog

## Unreleased

### Fixed
- Windows: the venv interpreter is found at `Scripts/python.exe` when `bin/python` is absent (`spaced-repetition`, `video-lesson` scripts). [ADR 004](docs/adr/004-windows-support.md)
- `sr.py` re-executes with `subprocess` instead of `os.execv`, which split paths containing spaces on Windows. [ADR 004](docs/adr/004-windows-support.md)
- `scripts/install.sh` works without `rsync` (falls back to `tar`).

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
