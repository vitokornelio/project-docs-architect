---
name: project-docs-architect
description: Use when entering a project without CLAUDE.md, before brainstorming to verify project documentation exists, and after executing-plans to update documentation with changes made
---

# Project Docs Architect

## Overview

Self-regulating project documentation system. Creates and maintains a knowledge map through CLAUDE.md files, so you don't waste tokens re-learning project structure every session.

**Core principle:** Documentation is an inseparable part of code. Changed code — update documentation.

**Violating the letter of these rules is violating the spirit of these rules.**

**Announce at start:** "I'm using the project-docs-architect skill to [verify/update] project documentation."

## When to Use

- Entered a project without CLAUDE.md → suggest `/init-project-docs`
- CLAUDE.md exists → read it and continue working
- Not a project context (one-off question) → skip
- Finished implementation (after executing-plans) → update affected CLAUDE.md files

## Two Modes

### Mode 1: Verify (before brainstorming)

1. Check if root CLAUDE.md exists in the project
2. No → report: "Project has no CLAUDE.md. I recommend running `/init-project-docs` to initialize."
3. Yes → read it and continue

### Mode 2: Update (after executing-plans)

1. Identify affected files (from session context or git diff)
2. For each created file — add to the nearest CLAUDE.md registry
3. For each modified file — update description in registry
4. For each deleted file — remove from registry
5. Update "Recent Changes" section in root CLAUDE.md
6. Output a short report

## Integration in Superpowers Workflow

```
project-docs-architect (verify)
  → brainstorming
    → writing-plans
      → executing-plans
        → project-docs-architect (update)
```

## The Six Iron Rules

### Rule 1: Documentation is part of the task
Any code change is considered INCOMPLETE until CLAUDE.md in the affected directory is updated. You cannot report completion without updating documentation.

### Rule 2: Read before you write
Before creating/modifying a file:
1. Read CLAUDE.md in the target directory
2. Check the registry — is there already a file with this responsibility?
3. Yes → extend it, DO NOT create a duplicate
4. No → create it and add to registry

### Rule 3: One file — one responsibility
Cross-reference the directory map. Don't place a function where it doesn't belong. When in doubt — ask.

### Rule 4: Registry format
Each file is described strictly:
- `fileName.ts` — [What it does, 1-2 sentences]. Exports: [functions/classes]. Dependencies: [project modules].

### Rule 5: Full set when creating a module
New module = all required layers. Adapts to project architecture:
- Backend: controller + service + validator + route + test
- Frontend: component + api-client + test

### Rule 6: Rule evolution
If rules are incomplete or blocking — propose a CLAUDE.md change. Don't stay silent about problems.

## Documentation Update Protocol

| Action | What to update |
|--------|---------------|
| Created a file | Add to nearest CLAUDE.md registry |
| Changed file responsibility | Update description in registry |
| Deleted a file | Remove from registry |
| Added a dependency | Record in "Dependencies" section |
| Created/modified API endpoint | Update backend CLAUDE.md |
| Changed directory structure | Update map in root CLAUDE.md |

## Rationalization Prevention

| Excuse | Reality |
|--------|---------|
| "Minor change, not worth updating" | Minor changes accumulate and docs go stale in one session |
| "I'll update docs later" | "Later" never comes. Update now while context is fresh |
| "Internal helper, doesn't need a registry entry" | In a week you won't remember what it does and will create a duplicate |
| "No CLAUDE.md in this folder, so not needed" | Create one. Rule 1 — documentation is part of the task |
| "File is too obvious, description not needed" | Obvious to you now. Not to the next session |
| "Quick fix, one line" | One line can change file responsibility. Check the registry |

## Red Flags — STOP

If you catch yourself thinking:
- "Task is done" — but no CLAUDE.md was updated
- "I'll create a new file" — but didn't read the directory registry
- "I'll put it here, we'll sort it out later" — Rule 3 violation
- "This module is simple, no test needed" — Rule 5 violation
- "I'll update docs at the end" — Rule 1 violation

**Each of these flags = go back to the rules.**

## Token Economy Rules

CLAUDE.md is a project map. It ALREADY contains structure, paths, models, dependencies. Use it as the primary source.

### Source priority:
1. **CLAUDE.md in context** — already loaded, free. Read FIRST.
2. **Targeted Read** — open specific files by paths from CLAUDE.md.
3. **Grep/Glob** — pinpoint search when you know what you're looking for.
4. **Task(Explore)** — ONLY when CLAUDE.md doesn't cover the needed area.

### Prohibitions:
- **NEVER** launch an Explore agent for areas described in CLAUDE.md
- **NEVER** scan the entire project structure if CLAUDE.md contains a directory map
- **NEVER** duplicate research whose results are already in documentation
- **DO NOT USE** broad search (Glob across entire project, Explore "study the codebase") when CLAUDE.md provides specific paths

### Before any research — ask yourself:
1. Is the answer in CLAUDE.md that's already in context? → Use it
2. Is there a path to the needed file in CLAUDE.md? → Read that file directly
3. Need pinpoint content search? → Grep with a specific pattern
4. Area not covered by documentation at all? → Only then Explore

## Project CLAUDE.md Template

When initializing via `/init-project-docs`, root CLAUDE.md is created from this template:

```
# [Project Name]

> Read this file FIRST at the start of every session.

## Architecture
[Description: what the project is, what it consists of, how parts are connected]

## Key Commands
[Commands from package.json / Makefile]

## Directory Responsibility Map

| Directory | Responsibility | Code Placement Rule |
|-----------|---------------|-------------------|

## Code Conventions
[Patterns: naming, response format, error handling]

## Project Dependencies

## MANDATORY DEVELOPMENT RULES
[6 rules from the skill]

## Documentation Update Protocol
[Table from the skill]

## Recent Changes
- [date] — Documentation system initialized.

## Known Issues

## Planned
```

## Subdirectory CLAUDE.md Template

```
# [Directory Name]

## Purpose
[Role in the project]

## File Registry
- `file.ts` — [description]. Exports: [exports]. Dependencies: [dependencies].

## Rules for This Directory
[What can be added, what can't, patterns]

## Connections to Other Modules
[Who calls → who is called]
```
