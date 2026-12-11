#!/bin/bash
# Install destination: user (~/.claude/status-line-measure.sh, referenced by
# statusLine in ~/.claude/settings.json). Source 066 (M6), on top of 048.
# Saves each session's latest status line JSON to
# ~/.claude/measurement/last-<session_id>.json (cost, duration, context %, lines,
# prompt_cache) and then draws the line with the 048 status line, if present.
# The file is overwritten on each update: at session end, the final snapshot stays.
# Needs jq to save; without jq it only draws.
INPUT=$(cat)
DIR="${MEASURE_DIR:-$HOME/.claude/measurement}"
if command -v jq >/dev/null 2>&1; then
  SID=$(printf '%s' "$INPUT" | jq -r '.session_id // empty' 2>/dev/null)
  SID="${SID//[^A-Za-z0-9_-]/_}"
  if [ -n "$SID" ] && mkdir -p "$DIR" 2>/dev/null; then
    TMP="$DIR/.last-$SID.$$"
    printf '%s\n' "$INPUT" > "$TMP" 2>/dev/null && mv -f "$TMP" "$DIR/last-$SID.json" 2>/dev/null
  fi
fi
BASE="${STATUS_LINE_BASE:-$HOME/.claude/status-line.sh}"
if [ -x "$BASE" ]; then
  printf '%s' "$INPUT" | "$BASE"
else
  printf '%s' "$INPUT" | jq -r '"ctx \((.context_window.used_percentage // 0) | floor)% | $\((.cost.total_cost_usd // 0) * 100 | round / 100)"' 2>/dev/null || echo "ctx ?"
fi
