#!/bin/bash
# Install destination: project (./.claude/hooks/log-signals.sh, with the block from
# log-signals-block.json merged into .claude/settings.json). Source 066 (M5).
# Observe only: appends one JSON line to .claude/measurement/events.jsonl for
# SessionStart (source), PreCompact (trigger), Stop, PostToolUseFailure (tool_name) and
# SessionEnd (reason). Writes nothing to stdout (on SessionStart stdout would become
# context) and always exits 0. Requires jq; without jq it does nothing. Add
# .claude/measurement/ to .gitignore.
command -v jq >/dev/null 2>&1 || exit 0
ROOT="${CLAUDE_PROJECT_DIR:-.}"
LOG="${SIGNALS_LOG:-$ROOT/.claude/measurement/events.jsonl}"
mkdir -p "$(dirname "$LOG")" 2>/dev/null || exit 0
jq -c --arg ts "$(date '+%Y-%m-%dT%H:%M:%S%z')" \
  '{ts: $ts, event: (.hook_event_name // "?"), session_id, trigger, source, reason: .reason, tool_name} | with_entries(select(.value != null))' \
  >> "$LOG" 2>/dev/null
exit 0
