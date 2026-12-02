#!/bin/bash
# Install destination: project (./.claude/hooks/protect-files.sh, with the
# block from protect-files-block.json merged into .claude/settings.json).
# Source 011. Adapted from the official "Block edits to protected files"
# example (https://code.claude.com/docs/en/hooks-guide, accessed 2026-12-02).
# PreToolUse hook for Edit|Write: exits with code 2 (blocks) when the path
# matches a protected pattern; stderr goes back to Claude as the reason.
# Requires jq. Does not cover shell commands: combine with permissions.deny
# and the sandbox (source 012).

INPUT=$(cat)
FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // empty')

# Normalize Windows backslash separators so the patterns below match
FILE_PATH="${FILE_PATH//\\//}"

# Adjust the list to your project
PROTECTED_PATTERNS=(".env" "package-lock.json" ".git/")

for pattern in "${PROTECTED_PATTERNS[@]}"; do
  if [[ "$FILE_PATH" == *"$pattern"* ]]; then
    echo "Blocked: $FILE_PATH matches protected pattern '$pattern'" >&2
    exit 2
  fi
done

exit 0
