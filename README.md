<p align="center"><a href="https://www.youtube.com/@yudiganeko"><img src="docs/assets/banner.png" alt="ganeko-skills: atomic Claude Code skills I actually use. A project by Yudi Ganeko" width="100%"></a></p>

<p align="center"><img alt="Claude Code" src="https://img.shields.io/badge/Claude_Code-skills-D97757?style=flat-square&labelColor=1B2632&logo=claude&logoColor=white"> <img alt="Skills" src="https://img.shields.io/badge/skills-5-2F8A5B?style=flat-square&labelColor=1B2632"> <img alt="Status beta" src="https://img.shields.io/badge/status-beta-B87A12?style=flat-square&labelColor=1B2632"> <a href="LICENSE"><img alt="MIT license" src="https://img.shields.io/badge/license-MIT-8A6A3F?style=flat-square&labelColor=1B2632"></a></p>

<p align="center"><a href="README.pt-BR.md">Português</a></p>

**Atomic Claude Code skills I actually use.** Each one does one job, so you install only what you need, slot it into your workflow and change it. Open source by default; paid services are an option, never a requirement.

<p align="center"><img src="docs/assets/hld-light.png" alt="You type /skill in Claude Code; each skill does one job: lesson, video-lesson, quiz and spaced-repetition to learn, arch-maps to document" width="720"></p>

> Everything here is **beta**: I use it daily and it still changes every week. Names and files may move.

## Skills

| Skill | Job | Try |
|---|---|---|
| **Learn** | | |
| [`lesson`](skills/beta/lesson) | One visual HTML lesson on one concept, from the real problem to the technical name. | `/lesson what is an eval` |
| [`video-lesson`](skills/beta/video-lesson) | A ~4 min narrated, animated video of any concept or source, plus a page with chapters. | `/video-lesson what-is-an-eval` |
| [`quiz`](skills/beta/quiz) | A Socratic quiz on a PR, code, a doc or a concept: one graded question at a time. | `/quiz 12` |
| [`spaced-repetition`](skills/beta/spaced-repetition) | Anki-style review with active recall: new questions on what you learned, scheduled by FSRS. | `/spaced-repetition add idempotency` |
| **Document** | | |
| [`arch-maps`](skills/beta/arch-maps) | Architecture maps from a script (LLD, flow maps, HLD, README banner), rendered and checked. | `/arch-maps` |

Each skill's folder has its own README with usage, options and an example.

## Install

```sh
git clone https://github.com/YudiG12/ganeko-skills && cd ganeko-skills
scripts/install.sh                 # every skill
scripts/install.sh quiz arch-maps  # or only the ones you want
```

Or ask your AI coding agent:

```txt
Clone https://github.com/YudiG12/ganeko-skills and install the skills for me, following its AGENTS.md.
```

Requirements are per skill and listed in its README; most need only Claude Code.

## Architecture

| Concern | How | Decision |
|---|---|---|
| One job per skill | Skills compose through files (`lesson.html` is one input of `video-lesson`), never through each other's steps | [ADR 001](docs/adr/001-atomic-skills.md) |
| Maturity | Every skill starts in `skills/beta/` and graduates when its steps stop changing | [ADR 002](docs/adr/002-beta-folder.md) |
| Dependencies | Open source and local by default; a paid service is always a flag | [ADR 003](docs/adr/003-open-source-by-default.md) |
| New skill | One folder with `SKILL.md`, a `README.md`, and one line in `docs/assets/build.py` | [Contributing](CONTRIBUTING.md) |

```
skills/beta/<name>/   SKILL.md · README.md · files the skill points to
scripts/install.sh    copies skills to ~/.claude/skills
docs/                 ADRs, README images (docs/render.sh)
```

## Links

[ADRs](docs/adr) · [Changelog](CHANGELOG.md) · [Contributing](CONTRIBUTING.md) · [AGENTS.md](AGENTS.md) · MIT license.
