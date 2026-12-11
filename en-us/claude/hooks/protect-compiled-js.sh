#!/bin/bash
# Install destination: project (./.claude/hooks/protect-compiled-js.sh, with the
# protect-compiled-js-block.json block merged into .claude/settings.json).
# Source 032. Source 011 pattern. PreToolUse on Write|Edit: in a TypeScript
# project (tsconfig.json at the root), blocks edits to .js files under
# FileCabinet/SuiteScripts/, which is compiler output. Edit the source .ts.
# Change the folder with the COMPILED_DIR variable. Requires jq.
if ! command -v jq >/dev/null 2>&1; then
  echo "Blocked: this hook requires jq (install jq and retry)." >&2
  exit 2
fi
FILE=$(jq -r '.tool_input.file_path // empty')
ROOT="${CLAUDE_PROJECT_DIR:-.}"
[ -f "$ROOT/tsconfig.json" ] || exit 0
DIR="${COMPILED_DIR:-FileCabinet/SuiteScripts/}"
case "$FILE" in
  *"$DIR"*.js)
    echo "Blocked: $FILE is JavaScript compiled from TypeScript. Edit the source .ts and recompile (npx tsc)." >&2
    exit 2 ;;
esac
exit 0
