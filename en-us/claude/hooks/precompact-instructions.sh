#!/bin/bash
# Install destination: project (./.claude/hooks/precompact-instructions.sh, with the
# session-memory-block.json block merged into .claude/settings.json).
# Source 036. PreCompact: stdout becomes instructions for the compaction summary
# (official docs; 10,000-character cap). Uses .claude/compact-instructions.md if
# it exists; otherwise prints default instructions. Exits 0 (does not block).
ROOT="${CLAUDE_PROJECT_DIR:-.}"
FILE="$ROOT/.claude/compact-instructions.md"
if [ -f "$FILE" ]; then head -c 9000 "$FILE"; exit 0; fi
cat << 'TXT'
When summarizing, keep: the task goal; changed files and each one's state; decisions made and why; project rules that were broken and fixed; tests and verification commands and their results; open items in order. Drop long tool outputs that were already summarized.
TXT
exit 0
