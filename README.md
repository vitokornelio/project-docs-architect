# Project Docs Architect

A Claude Code skill for self-regulating project documentation. Creates and maintains a knowledge map through `CLAUDE.md` files, so Claude doesn't waste tokens re-learning your project structure every session.

## The Problem

Every new Claude Code session starts from scratch. Claude re-scans your project, re-reads files, re-discovers patterns — burning tokens on work it already did. Previous context is lost.

## The Solution

`project-docs-architect` builds a persistent knowledge layer:

- **`CLAUDE.md` in project root** — architecture, directory map, conventions, dependencies
- **`CLAUDE.md` in subdirectories** — file registries with descriptions, exports, and dependencies
- **Mandatory update protocol** — documentation stays in sync with code changes

Claude reads `CLAUDE.md` first, gets the full picture instantly, and goes straight to productive work.

## What's Included

```
project-docs-architect/
├── skills/project-docs-architect/
│   └── SKILL.md              # The skill — 6 rules, 2 modes, templates
├── commands/
│   ├── init-project-docs.md  # /init-project-docs command
│   └── update-docs.md        # /update-docs command
├── examples/
│   └── global-claude-md.md   # Example global ~/.claude/CLAUDE.md
├── install.sh                # One-command installer
├── LICENSE
└── README.md
```

## Installation

```bash
git clone https://github.com/user/project-docs-architect.git
cd project-docs-architect
./install.sh
```

This copies the skill and commands to `~/.claude/`. That's it.

### Manual Installation

Copy files yourself:

```bash
# Skill
mkdir -p ~/.claude/skills/project-docs-architect
cp skills/project-docs-architect/SKILL.md ~/.claude/skills/project-docs-architect/

# Commands
cp commands/init-project-docs.md ~/.claude/commands/
cp commands/update-docs.md ~/.claude/commands/
```

## Usage

### Initialize a project

Open your project in Claude Code and run:

```
/init-project-docs
```

Claude will:
1. Scan project structure (3 levels deep)
2. Read all config, dependency, and schema files
3. Analyze every key file — what it does, exports, dependencies
4. Create root `CLAUDE.md` with full project map
5. Create `CLAUDE.md` in each meaningful subdirectory
6. Output a report

### Update documentation

After making changes to the project:

```
/update-docs
```

Claude will audit all `CLAUDE.md` files, compare registries with actual directory contents, and sync everything.

### Automatic workflow (recommended)

Add to your `~/.claude/CLAUDE.md` (see `examples/global-claude-md.md`):

```markdown
## Workflow: Superpowers Sequence
For any non-trivial task, always follow this sequence:
1. **project-docs-architect** (verify) — verify project docs exist, read CLAUDE.md
2. **brainstorming** — explore intent, requirements, and design
3. **writing-plans** — create a step-by-step implementation plan
4. **executing-plans** — execute the plan
5. **project-docs-architect** (update) — update all affected CLAUDE.md files
```

With this, documentation checks and updates happen automatically as part of every task.

## The Six Rules

The skill enforces six rules that prevent documentation from going stale:

1. **Documentation is part of the task** — code change is incomplete without a CLAUDE.md update
2. **Read before you write** — check the registry before creating/modifying files
3. **One file — one responsibility** — cross-reference the directory map
4. **Registry format** — strict format: `file.ts` — [description]. Exports: [...]. Dependencies: [...]
5. **Full set for new modules** — new module = all required layers (service + controller + test, etc.)
6. **Rule evolution** — if rules are blocking, propose changes instead of staying silent

## Token Economy

The skill includes Token Economy Rules that prevent wasteful exploration:

- **CLAUDE.md in context** is free — read it first
- **Targeted Read** by paths from CLAUDE.md — cheap and precise
- **Grep/Glob** for pinpoint search — when you know what you're looking for
- **Explore agents** — only when CLAUDE.md doesn't cover the area

This hierarchy saves significant tokens per session by eliminating redundant codebase scanning.

## How It Works

### Root CLAUDE.md structure

```markdown
# Project Name

## Architecture
## Key Commands
## Directory Responsibility Map
## Code Conventions
## Project Dependencies
## Mandatory Development Rules
## Documentation Update Protocol
## Recent Changes
## Known Issues
## Planned
```

### Subdirectory CLAUDE.md structure

```markdown
# Directory Name

## Purpose
## File Registry
## Rules for This Directory
## Connections to Other Modules
```

## Works With

- [Superpowers](https://github.com/nicobailon/claude-code-superpowers) — the skill integrates into the Superpowers workflow as steps 1 and 5
- Any Claude Code setup — the skill and commands work standalone too

## License

MIT
