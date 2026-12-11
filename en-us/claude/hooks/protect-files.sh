#!/bin/bash
# Install destination: project (./.claude/hooks/protect-files.sh, with the
# block from protect-files-block.json merged into .claude/settings.json).
# Source 011. Adapted from the official "Block edits to protected files"
# example (https://code.claude.com/docs/en/hooks-guide, accessed 2026-12-02).
# PreToolUse hook for Edit|Write: exits with code 2 (blocks) when the path
# matches a protected pattern; stderr goes back to Claude as the reason.
# Requires jq. Does not cover shell commands: combine with permissions.deny
# and the sandbox (source 012).
# Source 066 (M7): if lib-log-block.sh sits next to this file, each block becomes a
# line in .claude/measurement/blocks.tsv. Without the library, nothing changes.
LIB_BLOCK="$(dirname "$0")/lib-log-block.sh"
# shellcheck source=/dev/null
[ -f "$LIB_BLOCK" ] && . "$LIB_BLOCK"
command -v log_block >/dev/null 2>&1 || log_block() { :; }

INPUT=$(cat)
FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // empty')

# Normalize Windows backslash separators so the patterns below match
FILE_PATH="${FILE_PATH//\\//}"

# Adjust the list to your project
PROTECTED_PATTERNS=(".env" "package-lock.json" ".git/")

for pattern in "${PROTECTED_PATTERNS[@]}"; do
  if [[ "$FILE_PATH" == *"$pattern"* ]]; then
    echo "Blocked: $FILE_PATH matches protected pattern '$pattern'" >&2
    log_block "protect-files" "$FILE_PATH ($pattern)"
    exit 2
  fi
done

exit 0
