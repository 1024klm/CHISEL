# Chisel

> Sculpt your raw idea into a sharp dev plan.
> Multi-agent + adversarial critique, in 3 commands.

Chisel is a minimalist Claude Code skills set inspired by [BMAD](https://github.com/bmad-code-org/BMAD-METHOD) but stripped down to the essentials and infused with **Rodin** — an embedded socratic critic that challenges every decision in real-time.

Built by a vibe coder, for vibe coders.

## Why Chisel?

BMAD is powerful but heavy: 400+ files, 12-step PRD wizards, multiple config files, dozens of workflows you'll never use. Chisel keeps only what produces 80% of the value:

| BMAD | Chisel |
|---|---|
| 32+ workflows | 3 commands |
| 12-step PRD | 1 conversation |
| Single-pass agents | Party mode + Rodin built-in |
| Bienveillant feedback | Adversarial by default |

## The 3 commands

```bash
/chisel-spec    # Party mode + Rodin challenges your idea, proposes architecture & stack
/chisel-prd     # Generates a focused PRD from PROJECT.md
/chisel-stories # Breaks PRD into epics and stories ready for Claude Code
```

## Workflow

```
Raw idea
    │
    ▼
/chisel-spec "I want to build X because Y"
    │
    │  Spawns relevant agents (PM, Architect, Analyst, UX, Rodin)
    │  → 2-3 rounds of debate with Rodin challenging everything
    │  → Synthesis
    ▼
docs/PROJECT.md   (vision, stack, architecture, risks, open decisions)
    │
    ▼
/chisel-prd
    │
    ▼
docs/PRD.md       (problem, solution, FRs, out of scope, success metrics)
    │
    ▼
/chisel-stories
    │
    ▼
docs/epics/       (one file per epic)
docs/stories/     (one file per story, ready for Claude Code)
```

## Installation

```bash
git clone https://github.com/1024klm/CHISEL.git
cd CHISEL
./install.sh
```

This symlinks the three skills into `~/.claude/skills/`. From any project, you can then invoke `/chisel-spec`, `/chisel-prd`, or `/chisel-stories`.

## The agents

Chisel uses 5 lean agent personas, embedded directly in the skills (no separate config files):

| Agent | Role | Style |
|---|---|---|
| **John** (PM) | Product strategy, user value, scope | Asks "why?" relentlessly |
| **Winston** (Architect) | Stack, system design, trade-offs | Pragmatic, what-could-vs-should |
| **Mary** (Analyst) | Market, competition, business model | Pattern hunter |
| **Sally** (UX) | User flow, interaction (only if UI-heavy) | Empathy-driven |
| **Rodin** (Critic) | Challenge everything, surface blind spots | Brutal but fair, always present |

**Rodin is non-negotiable.** Every party mode session has Rodin in it. That's the DNA.

## What Chisel is NOT

- ❌ A replacement for BMAD (use BMAD if you want full enterprise depth)
- ❌ A SaaS or paid product (it's a personal tool, MIT licensed)
- ❌ A code generator (it generates plans; Claude Code generates code)
- ❌ A team collaboration platform (it's solo-first)

## Status

🚧 v0.1 — Personal tool, ship-it-then-iterate stage. Expect rough edges.

## License

MIT — see [LICENSE](./LICENSE).
