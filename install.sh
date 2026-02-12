#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="$HOME/.claude"

echo "Installing project-docs-architect skill..."

# Skill
mkdir -p "$CLAUDE_DIR/skills/project-docs-architect"
cp "$SCRIPT_DIR/skills/project-docs-architect/SKILL.md" \
   "$CLAUDE_DIR/skills/project-docs-architect/SKILL.md"
echo "  Installed skill: ~/.claude/skills/project-docs-architect/SKILL.md"

# Commands
mkdir -p "$CLAUDE_DIR/commands"
cp "$SCRIPT_DIR/commands/init-project-docs.md" "$CLAUDE_DIR/commands/init-project-docs.md"
cp "$SCRIPT_DIR/commands/update-docs.md" "$CLAUDE_DIR/commands/update-docs.md"
echo "  Installed command: ~/.claude/commands/init-project-docs.md"
echo "  Installed command: ~/.claude/commands/update-docs.md"

echo ""
echo "Done! Available commands:"
echo "  /init-project-docs  — initialize docs in a project"
echo "  /update-docs        — audit and sync existing docs"
echo ""
echo "Optional: add the workflow to your ~/.claude/CLAUDE.md"
echo "  See examples/global-claude-md.md for the recommended config."
