#!/bin/bash
# Install destination: project (./.claude/hooks/block-nlapi-in-21.sh, with the
# block-nlapi-in-21-block.json block merged into .claude/settings.json).
# Source 022 (C3). Source 011 pattern: reads stdin JSON with jq and exits 2
# (blocks) with the reason on stderr. PreToolUse hook for Write|Edit on
# .js/.ts files: blocks when the resulting file declares "@NApiVersion 2.1"
# and still has a SuiteScript 1.0 call (nlapi*/nlobj*). Oracle says a 2.1
# script cannot call 1.0 APIs. Lets an untouched 1.0 file (no 2.1
# annotation), a clean 2.1 file and any other file type through. For Edit,
# the result is approximated: current file without old_string, plus
# new_string. Requires jq.
# Source 066 (M7): if lib-log-block.sh sits next to this file, each block becomes a
# line in .claude/measurement/blocks.tsv. Without the library, nothing changes.
LIB_BLOCK="$(dirname "$0")/lib-log-block.sh"
# shellcheck source=/dev/null
[ -f "$LIB_BLOCK" ] && . "$LIB_BLOCK"
command -v log_block >/dev/null 2>&1 || log_block() { :; }

if ! command -v jq >/dev/null 2>&1; then
  echo "Blocked: this hook requires jq (install jq and retry)." >&2
  log_block "block-nlapi-in-21" "jq missing"
  exit 2
fi

INPUT=$(cat)
TOOL=$(printf '%s' "$INPUT" | jq -r '.tool_name // empty')
FILE_PATH=$(printf '%s' "$INPUT" | jq -r '.tool_input.file_path // empty')

case "$FILE_PATH" in
  *.js|*.ts) ;;
  *) exit 0 ;;
esac

case "$TOOL" in
  Write)
    RESULT=$(printf '%s' "$INPUT" | jq -r '.tool_input.content // empty')
    ;;
  Edit)
    OLD=$(printf '%s' "$INPUT" | jq -r '.tool_input.old_string // empty')
    NEW=$(printf '%s' "$INPUT" | jq -r '.tool_input.new_string // empty')
    CURRENT=""
    [ -f "$FILE_PATH" ] && CURRENT=$(cat "$FILE_PATH")
    if [ -n "$OLD" ]; then
      CURRENT="${CURRENT//"$OLD"/}"
    fi
    RESULT="$CURRENT"$'\n'"$NEW"
    ;;
  *) exit 0 ;;
esac

if ! printf '%s' "$RESULT" | grep -qE '@NApiVersion[[:space:]]+2\.1([^0-9]|$)'; then
  exit 0
fi

FOUND=$(printf '%s' "$RESULT" | grep -oE '\bnl(api|obj)[A-Z][A-Za-z0-9_]*' | sort -u | head -5 | tr '\n' ' ')
if [ -n "$FOUND" ]; then
  echo "Blocked: $FILE_PATH declares @NApiVersion 2.1 but still uses SuiteScript 1.0: ${FOUND}. A 2.1 script cannot call 1.0 APIs. Convert those calls to N/ modules (official 1.0 -> 2.1 map, or the netsuite-suitescript-upgrade skill) and switch the annotation to 2.1 last." >&2
  log_block "block-nlapi-in-21" "$FILE_PATH: $FOUND"
  exit 2
fi
exit 0
