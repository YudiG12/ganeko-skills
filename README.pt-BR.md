<p align="center"><a href="https://www.youtube.com/@yudiganeko"><img src="docs/assets/banner.png" alt="ganeko-skills: atomic Claude Code skills I actually use. A project by Yudi Ganeko" width="100%"></a></p>

<p align="center"><img alt="Claude Code" src="https://img.shields.io/badge/Claude_Code-skills-D97757?style=flat-square&labelColor=1B2632&logo=claude&logoColor=white"> <img alt="Skills" src="https://img.shields.io/badge/skills-5-2F8A5B?style=flat-square&labelColor=1B2632"> <img alt="Status beta" src="https://img.shields.io/badge/status-beta-B87A12?style=flat-square&labelColor=1B2632"> <a href="LICENSE"><img alt="MIT license" src="https://img.shields.io/badge/license-MIT-8A6A3F?style=flat-square&labelColor=1B2632"></a></p>

<p align="center"><a href="README.md">English</a></p>

**Skills atômicas do Claude Code que eu uso de verdade.** Cada uma faz um trabalho só, então você instala só o que precisa, encaixa no seu fluxo e muda do seu jeito. Open source por padrão; serviço pago é opção, nunca obrigação.

<p align="center"><img src="docs/assets/hld-light.png" alt="You type /skill in Claude Code; each skill does one job: lesson, video-lesson, quiz and spaced-repetition to learn, arch-maps to document" width="720"></p>

> Tudo aqui está em **beta**: eu uso todo dia e ainda muda toda semana. Nomes e arquivos podem mudar.

## Skills

| Skill | Trabalho | Teste |
|---|---|---|
| **Aprender** | | |
| [`lesson`](skills/beta/lesson) | Uma aula visual em HTML sobre um conceito, do problema real até o nome técnico. | `/lesson o que é um eval` |
| [`video-lesson`](skills/beta/video-lesson) | Um vídeo narrado e animado de ~4 min de qualquer conceito ou origem, mais uma página com capítulos. | `/video-lesson o-que-e-um-eval` |
| [`quiz`](skills/beta/quiz) | Um quiz socrático sobre um PR, código, um doc ou um conceito: uma pergunta com nota por vez. | `/quiz 12` |
| [`spaced-repetition`](skills/beta/spaced-repetition) | Revisão no estilo do Anki com active recall: perguntas novas sobre o que você aprendeu, agendadas pelo FSRS. | `/spaced-repetition add idempotência` |
| **Documentar** | | |
| [`arch-maps`](skills/beta/arch-maps) | Mapas de arquitetura gerados por script (LLD, mapas de fluxo, HLD, banner do README), renderizados e conferidos. | `/arch-maps` |

A pasta de cada skill tem o próprio README com uso, opções e um exemplo.

## Instalar

```sh
git clone https://github.com/YudiG12/ganeko-skills && cd ganeko-skills
scripts/install.sh                 # todas as skills
scripts/install.sh quiz arch-maps  # ou só as que você quer
```

Ou peça pro seu agente de IA:

```txt
Clone https://github.com/YudiG12/ganeko-skills and install the skills for me, following its AGENTS.md.
```

Os requisitos são por skill e estão no README dela; a maioria só precisa do Claude Code.

## Arquitetura

| Questão | Como | Decisão |
|---|---|---|
| Um trabalho por skill | Skills se combinam por arquivos (o `lesson.html` é uma entrada da `video-lesson`), nunca pelos passos uma da outra | [ADR 001](docs/adr/001-atomic-skills.md) |
| Maturidade | Toda skill começa em `skills/beta/` e sai quando os passos param de mudar | [ADR 002](docs/adr/002-beta-folder.md) |
| Dependências | Open source e local por padrão; serviço pago é sempre uma flag | [ADR 003](docs/adr/003-open-source-by-default.md) |
| Skill nova | Uma pasta com `SKILL.md`, um `README.md` e uma linha em `docs/assets/build.py` | [Contributing](CONTRIBUTING.md) |

```
skills/beta/<nome>/   SKILL.md · README.md · arquivos que a skill aponta
scripts/install.sh    copia as skills pra ~/.claude/skills
docs/                 ADRs, imagens do README (docs/render.sh)
```

## Links

[ADRs](docs/adr) · [Changelog](CHANGELOG.md) · [Contributing](CONTRIBUTING.md) · [AGENTS.md](AGENTS.md) · Licença MIT.
