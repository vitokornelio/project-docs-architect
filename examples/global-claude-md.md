# Global Instructions

## Workflow: Superpowers Sequence
For any non-trivial task, always follow this sequence of superpowers skills:
1. **project-docs-architect** (verify) — verify project docs exist, read CLAUDE.md
2. **brainstorming** — explore intent, requirements, and design before anything else
3. **writing-plans** — create a step-by-step implementation plan
4. **executing-plans** — offer to execute the plan
5. **project-docs-architect** (update) — update all affected CLAUDE.md files

Do NOT skip steps. Do NOT jump straight to code.

## Token Economy Rules (CRITICAL)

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

### Step 1 Logic (verify):
- No CLAUDE.md in project → suggest `/init-project-docs`, do not proceed without initialization
- CLAUDE.md exists → read it and continue
- Not a project context (one-off question, chat) → skip silently

### Step 5 Logic (update):
- Files were changed → update affected CLAUDE.md files
- No file changes (research/brainstorming only) → skip
- Plan created but not implemented → skip
