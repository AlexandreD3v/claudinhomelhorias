#!/bin/bash
# Install destination: project (./.claude/hooks/run-suitescript-eslint.sh, with the
# run-suitescript-eslint-block.json block merged into .claude/settings.json).
# Source 029. PostToolUse on Write|Edit: runs the project's own ESLint
# (node_modules/.bin/eslint) on the .js/.ts file just written. If lint fails, it
# exits 2 and stderr goes to Claude to fix (the write already happened; PostToolUse
# does not undo it). Without ESLint installed in the project, it does nothing.
# Requires jq.
if ! command -v jq >/dev/null 2>&1; then
  echo "Warning: run-suitescript-eslint requires jq." >&2
  exit 0
fi
FILE=$(jq -r '.tool_input.file_path // empty')
case "$FILE" in *.js|*.ts) ;; *) exit 0 ;; esac
[ -f "$FILE" ] || exit 0
ESLINT="${CLAUDE_PROJECT_DIR:-.}/node_modules/.bin/eslint"
[ -x "$ESLINT" ] || exit 0
OUT=$("$ESLINT" --no-warn-ignored "$FILE" 2>&1)
if [ $? -ne 0 ]; then
  printf 'ESLint found problems in %s; fix them before moving on:\n%s\n' "$FILE" "$OUT" | head -c 8000 >&2
  exit 2
fi
exit 0
