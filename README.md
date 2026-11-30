<p align="center"><a href="https://www.youtube.com/@yudiganeko"><img src="docs/assets/banner.png" alt="ganeko-skills: atomic Claude Code skills I actually use. A project by Yudi Ganeko" width="100%"></a></p>

<p align="center"><img alt="Claude Code" src="https://img.shields.io/badge/Claude_Code-skills-D97757?style=flat-square&labelColor=1B2632&logo=claude&logoColor=white"> <img alt="Status beta" src="https://img.shields.io/badge/status-beta-B87A12?style=flat-square&labelColor=1B2632"> <img alt="Remotion" src="https://img.shields.io/badge/video-Remotion-5A4BD1?style=flat-square&labelColor=1B2632"> <img alt="Kokoro" src="https://img.shields.io/badge/voice-Kokoro_(local)-0E7C86?style=flat-square&labelColor=1B2632"> <a href="LICENSE"><img alt="MIT license" src="https://img.shields.io/badge/license-MIT-8A6A3F?style=flat-square&labelColor=1B2632"></a></p>

<p align="center"><a href="README.pt-BR.md">Português</a></p>

**Atomic Claude Code skills I actually use**: each one does one job, so you can slot it into your own workflow and change it. Open source by default; paid services are an option, never a requirement.

<p align="center"><img src="docs/assets/hld-light.png" alt="You run /lesson in Claude Code and get lesson.html; /video-lesson reads it, makes the voice and the animated scene, and outputs video.html" width="720"></p>

> Everything here is **beta**: I use it daily and it still changes every week. Names and files may move.

## Install

Needs Claude Code, Python 3.10+, Node 18+ and ffmpeg.

```sh
git clone https://github.com/YudiG12/ganeko-skills && cd ganeko-skills
scripts/install.sh            # or: scripts/install.sh lesson
```

Or ask your AI coding agent:

```txt
Clone https://github.com/YudiG12/ganeko-skills and install the skills for me, following its AGENTS.md.
```

## How to use

```txt
/lesson what is an eval
/lesson what is an eval --dark
/video-lesson what-is-an-eval
/video-lesson https://hamel.dev/blog/posts/evals/ --tts elevenlabs --voice <voice-id>
```

Everything lands in `./lessons/<slug>/`: `lesson.html`, then `video.mp4` and `video.html`.

| Skill | What it makes |
|---|---|
| [`lesson`](skills/beta/lesson) | One HTML lesson: a map up top, from the real problem to the technical name, terms, questions and primary sources. |
| [`quiz`](skills/beta/quiz) | A Socratic quiz on something that exists (a PR, code, a doc, a concept): one question at a time, graded on what, why, alternative and cost, with a model answer. |
| [`arch-maps`](skills/beta/arch-maps) | Architecture maps from a script (LLD, one map per flow, HLD, README banner), rendered to PNG and checked image by image. |
| [`video-lesson`](skills/beta/video-lesson) | A ~4 min narrated, animated video of any concept or source (a topic, a link, a PDF, or a `lesson.html`), plus a theater page with chapters and concept markers. |

Each skill ships a `STYLE.md` with my style as the default. Edit it and the output looks like yours.

## Example

Generated from `/lesson what is an eval` (in Portuguese), then `/video-lesson`. No manual edits.

<table><tr>
<td width="50%"><img src="docs/assets/example-lesson.png" alt="lesson.html: a map of the eval loop up top, the video embedded, then the scenario of a support-ticket classifier"></td>
<td width="50%"><img src="docs/assets/example-video.gif" alt="video-lesson: a 50-case dataset runs through the prompt and a grader, scoring 45/50"></td>
</tr><tr>
<td align="center"><code>lesson.html</code></td>
<td align="center"><code>video.mp4</code> (14 s of 4 min)</td>
</tr></table>

## Architecture

| Concern | How | Decision |
|---|---|---|
| One job per skill | `lesson` writes, `video-lesson` films any source; `lesson.html` is one possible input | [ADR 001](docs/adr/001-atomic-skills.md) |
| Maturity | Everything starts in `skills/beta/` | [ADR 002](docs/adr/002-beta-folder.md) |
| Voice | Local Kokoro by default; any narrator is one `tts/<name>.py` | [ADR 003](docs/adr/003-open-source-by-default.md) |
| Sync | faster-whisper word times, so animation follows any voice | [ADR 003](docs/adr/003-open-source-by-default.md) |

```
skills/beta/
  lesson/          SKILL.md · STYLE.md
  quiz/            SKILL.md · SOURCES.md
  arch-maps/       SKILL.md · LLD.md · README-IMAGES.md · templates/
  video-lesson/    SKILL.md · STYLE.md · engine/ (Remotion) · tts/ · scripts/ · template/ · example/
scripts/install.sh
```

## Links

[ADRs](docs/adr) · [Changelog](CHANGELOG.md) · [Contributing](CONTRIBUTING.md) · [AGENTS.md](AGENTS.md) · MIT license. `video-lesson` renders with [Remotion](https://www.remotion.dev/license), which is free for individuals and companies up to 3 people. Fonts: SIL OFL 1.1. Voice: [Kokoro-82M](https://huggingface.co/hexgrad/Kokoro-82M), Apache 2.0.
