---
description: "Initialize project documentation system — full scan, CLAUDE.md creation, registry setup"
---

Invoke the project-docs-architect skill in initialization mode.

Execute all 5 stages sequentially:

## Stage 1: Data Collection

1. Scan project structure (3 levels deep, ignore node_modules, .git, dist, build, __pycache__, .next)
2. Read dependency files: package.json / requirements.txt / pyproject.toml / go.mod / Cargo.toml
3. Read infrastructure: docker-compose.yml, Dockerfile, .env.example
4. Read build config: tsconfig.json, vite.config, next.config, webpack.config
5. Read DB schema: prisma/schema.prisma, migrations, models
6. Determine: languages, frameworks, DB, ORM, build system, test framework
7. For each key directory — open every file, document:
   - What it does (1-2 sentences)
   - What functions/classes/types it exports
   - Internal dependencies (project imports, not node_modules)
8. Identify patterns: naming conventions, error handling, API response format, routing

## Stage 2: Root CLAUDE.md

Create `CLAUDE.md` in project root using the template from project-docs-architect skill.
Fill with REAL data from Stage 1. No placeholders. No [brackets].
Include all 6 mandatory rules and the update protocol.

## Stage 3: Subdirectory CLAUDE.md

For each directory with >1 logic file, create CLAUDE.md using the subdirectory template.
Fill with REAL data: file registry with descriptions, exports, dependencies.
Do NOT create for empty directories or directories with only config files.

## Stage 4: Local Commands

Create `.claude/commands/update-docs.md` in the project with project-specific update-docs command.

## Stage 5: Report

Output:
1. Tree of all created CLAUDE.md files
2. Statistics: files analyzed, directories documented
3. Discovered issues: inconsistencies, dead code, pattern violations
4. Created commands list
