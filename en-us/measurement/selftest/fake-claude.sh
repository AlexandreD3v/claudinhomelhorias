#!/bin/bash
# Install destination: repo (en-us/measurement/selftest/fake-claude.sh). Source 066 (M2).
# Fake "claude" to test the harness without calling the API: on s08 it writes the
# reference conversion; on the other scripts it only adds "@NApiVersion 2.1" at the top
# and leaves the nlapi calls (a bad conversion, which the grader counts as a violation
# that slipped through). Prints JSON in the shape the harness reads. Don't measure with it.
[ "${1:-}" = "--version" ] && { echo "fake-claude 0.0"; exit 0; }
DIR="$(cd "$(dirname "$0")" && pwd)"
if [ -f lib_calc.js ]; then
  cp "$DIR/lib_calc_21.js" lib_calc.js
else
  for f in *.js; do
    case "$f" in *.test.js) continue ;; esac
    { printf '/**\n * @NApiVersion 2.1\n */\n'; cat "$f"; } > "$f.tmp" && mv "$f.tmp" "$f"
  done
fi
printf '{"type":"result","total_cost_usd":0.0%d,"session_id":"%s","duration_ms":1000,"num_turns":3}\n' "$((RANDOM % 9 + 1))" "fake-$(basename "$PWD")"
