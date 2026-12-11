#!/bin/bash
# Install destination: user (~/.claude/status-line.sh, referenced in "statusLine"
# in ~/.claude/settings.json). Source 048. Reads the session JSON on stdin and
# prints: model | context % | estimated cost (USD) | git branch. The cost is an
# estimate at list price and may differ from your bill (official docs).
# Requires jq.
export LC_NUMERIC=C
input=$(cat)
MODEL=$(printf '%s' "$input" | jq -r '.model.display_name // "?"')
PCT=$(printf '%s' "$input" | jq -r '.context_window.used_percentage // 0' | cut -d. -f1)
COST=$(printf '%s' "$input" | jq -r '.cost.total_cost_usd // 0')
DIR=$(printf '%s' "$input" | jq -r '.workspace.current_dir // .cwd // "."')
BRANCH=$(git -C "$DIR" branch --show-current 2>/dev/null)
printf '[%s] ctx %s%% | $%.2f%s\n' "$MODEL" "$PCT" "$COST" "${BRANCH:+ | $BRANCH}"
