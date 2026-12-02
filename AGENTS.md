# AGENTS.md

## Installing the skills for someone

```sh
scripts/install.sh            # every skill; or name them: scripts/install.sh quiz arch-maps
```

- Ask which skills they want if they didn't say; each skill's `README.md` lists what it needs.
- It copies each skill to `~/.claude/skills/<name>` and, for `video-lesson`, runs `scripts/setup.sh` (Python venv at `~/.cache/video-lesson/venv` with kokoro + faster-whisper, `npm install` in `engine/`).
- Check first, only for the skills being installed: `video-lesson` needs `python3 --version` (3.10+), `node --version` (18+), `ffmpeg -version`; `arch-maps` needs Python 3 and Google Chrome; `spaced-repetition` needs Python 3.10+. If one is missing, tell the person how to install it; don't install system packages yourself.
- ElevenLabs is optional. If they want it, they set `ELEVENLABS_API_KEY` in their own shell profile. **Never ask for the key in chat or write it to a file.**
- When it finishes, tell them to open Claude Code and try the line from the **Try** column of the README for each installed skill.

## Working on the skills

- Write and edit skills with the `writing-for-agents` principles: small `SKILL.md`, steps with completion criteria, reference pushed to `STYLE.md` or other files behind a pointer.
- Decisions are ADRs in `docs/adr/`.
- A new skill: `skills/beta/<name>/` with `SKILL.md` and `README.md`, a row in the Skills table of both READMEs, a line in `CATALOG` in `docs/assets/build.py`, the skills badge count, and a CHANGELOG entry.
- Test a change by running the skill end to end on a real concept; for `video-lesson`, `scripts/review.sh` must exit 0.
- README images: edit `docs/assets/build.py`, run `docs/render.sh`, open every PNG before committing.
