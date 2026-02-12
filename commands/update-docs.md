---
description: "Audit and sync project documentation — verify registries match actual files"
---

Invoke the project-docs-architect skill in update mode.

Conduct documentation audit:

1. Find all CLAUDE.md files in the project.
2. For each CLAUDE.md: compare file registry with actual directory contents.
3. Add missing files to registries, remove deleted ones, update changed descriptions.
4. Verify root CLAUDE.md — are directory map and dependencies current?
5. Update "Recent Changes" section in root CLAUDE.md.
6. Output report: what was updated, added, removed.

Do NOT modify code. Documentation only.
