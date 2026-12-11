#!/bin/bash
# Install destination: project (./.claude/hooks/reinject-handoff.sh, with the
# session-memory-block.json block merged into .claude/settings.json).
# Source 036. SessionStart (matcher "resume|compact"): returns the start of the
# project's HANDOFF.md as additionalContext, so Claude picks the state back up
# after /resume or a compaction. The docs cap additionalContext at 10,000
# characters; this cuts at 9,000. File: HANDOFF_FILE variable (default:
# HANDOFF.md at the root). SessionStart does not block. Requires jq.
command -v jq >/dev/null 2>&1 || exit 0
ROOT="${CLAUDE_PROJECT_DIR:-.}"
FILE="${HANDOFF_FILE:-$ROOT/HANDOFF.md}"
[ -f "$FILE" ] || exit 0
TXT=$(head -c 9000 "$FILE")
jq -n --arg c "State saved in $(basename "$FILE") (reread before continuing):
$TXT" '{hookSpecificOutput:{hookEventName:"SessionStart",additionalContext:$c}}'
exit 0
