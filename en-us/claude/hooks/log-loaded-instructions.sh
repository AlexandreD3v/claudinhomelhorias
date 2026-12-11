#!/bin/bash
# Install destination: project (./.claude/hooks/log-loaded-instructions.sh, with the
# log-loaded-instructions-block.json block merged into .claude/settings.json).
# Source 038. InstructionsLoaded: writes to .claude/loaded-instructions.log each
# CLAUDE.md or rule that entered context (time, reason, scope, file and the file
# that triggered it). Observe only: the docs say this event cannot block or change
# loading. Add the log to .gitignore.
command -v jq >/dev/null 2>&1 || exit 0
ROOT="${CLAUDE_PROJECT_DIR:-.}"
LOG="${INSTRUCTIONS_LOG:-$ROOT/.claude/loaded-instructions.log}"
mkdir -p "$(dirname "$LOG")"
jq -r --arg t "$(date '+%Y-%m-%d %H:%M:%S')" '[$t, (.load_reason // "?"), (.memory_type // "?"), (.file_path // "?"), (.trigger_file_path // "-")] | @tsv' >> "$LOG"
exit 0
