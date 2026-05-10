# Chisel Architecture

Chisel is a set of three Claude Code skills that chain together. Each skill is a self-contained markdown file that instructs Claude how to behave when invoked.

## File structure

```
chisel/
├── README.md
├── LICENSE
├── .gitignore
├── install.sh                 # Symlinks skills into ~/.claude/skills/
├── docs/
│   ├── AGENTS.md              # The 5 agent personas
│   └── ARCHITECTURE.md        # This file
├── skills/
│   ├── chisel-spec/
│   │   └── SKILL.md           # /chisel-spec implementation
│   ├── chisel-prd/
│   │   └── SKILL.md           # /chisel-prd implementation
│   └── chisel-stories/
│       └── SKILL.md           # /chisel-stories implementation
└── examples/
    └── (example outputs)
```

## How a skill works

When the user types `/chisel-spec "my idea"`, Claude Code:

1. Loads the SKILL.md file as instructions
2. Replaces the input arguments where indicated
3. Executes the instructions step by step
4. Uses the Task tool to spawn real subagents (for party mode)
5. Writes output files to `docs/` in the current working directory

## Why subagents (not roleplay)

A common failure mode of multi-agent prompting is having ONE LLM roleplay multiple personas. The result converges to consensus quickly because all personas share the same context window and "voice".

Chisel uses the **Task tool** to spawn real, independent subagents. Each agent gets:
- A focused prompt for their role
- Only the necessary context (the idea + previous round summary)
- Independent reasoning

This produces real disagreement, blind spot detection, and richer output.

## The output convention

All Chisel skills write to `docs/` in the current working directory:

- `/chisel-spec` → `docs/PROJECT.md`
- `/chisel-prd` → `docs/PRD.md`
- `/chisel-stories` → `docs/epics/E*.md` and `docs/stories/E*-S*.md`

Each subsequent skill reads the previous outputs as input. So the workflow is:

```
docs/PROJECT.md ──┐
                  ├──► docs/PRD.md ──┐
                                     ├──► docs/epics/, docs/stories/
                  ─────────────────► (also re-read for context)
```

## Customization

The agent personas are embedded in `chisel-spec/SKILL.md`. To customize:

1. Edit the `## AGENTS` section in `skills/chisel-spec/SKILL.md`
2. Re-run `./install.sh` (not strictly needed since it's a symlink, but doesn't hurt)
3. Test on a fresh idea

You can also add new agents (e.g., a security-focused agent for security-sensitive projects) by adding them to the AGENTS section and updating the selection logic.

## Why Rodin is always present

Most AI planning tools are bienveillant by default — they validate your ideas, propose solutions, and rarely push back hard. This produces plausible-sounding plans for bad ideas.

Rodin counterbalances that. By being a permanent participant in every party mode session, Rodin ensures that:

1. Every assumption is challenged
2. Failure modes are surfaced before they bite
3. The user gets honest feedback instead of cheerleading

This is the single most important design decision in Chisel.
