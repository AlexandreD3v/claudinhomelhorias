#!/bin/bash
# Install destination: project (./.claude/hooks/block-large-read.sh, with the
# block-large-read-block.json block merged into .claude/settings.json).
# Source 019. PreToolUse hook for Read: exits 2 (blocks) when Claude tries to
# read a large file in full. Allows reads with offset/limit, small files, and
# reads by the cheap-reader, leitor-barato, boilerplate-writer and
# gerador-boilerplate subagents (official agent_type field). Requires jq.
# Threshold: OFFLOAD_IO_MIN_LINES or DESVIAR_IO_MIN_LINHAS (default 350).

MIN_LINES="${OFFLOAD_IO_MIN_LINES:-${DESVIAR_IO_MIN_LINHAS:-350}}"
case "$MIN_LINES" in ''|*[!0-9]*) MIN_LINES=350 ;; esac

if ! command -v jq >/dev/null 2>&1; then
  echo "Blocked: this hook requires jq (install jq and retry)." >&2
  exit 2
fi

INPUT=$(cat)
AGENT_TYPE=$(printf '%s' "$INPUT" | jq -r '.agent_type // empty')
case "$AGENT_TYPE" in
  cheap-reader|leitor-barato|boilerplate-writer|gerador-boilerplate)
    exit 0
    ;;
esac

FILE_PATH=$(printf '%s' "$INPUT" | jq -r '.tool_input.file_path // empty')
OFFSET=$(printf '%s' "$INPUT" | jq -r '.tool_input.offset // empty')
LIMIT=$(printf '%s' "$INPUT" | jq -r '.tool_input.limit // empty')

# Targeted read: Claude already knows the slice it needs
if [ -n "$OFFSET" ] || [ -n "$LIMIT" ]; then
  exit 0
fi

if [ -z "$FILE_PATH" ] || [ ! -f "$FILE_PATH" ]; then
  exit 0
fi

LINES=$(wc -l < "$FILE_PATH" 2>/dev/null | tr -d ' ' || echo "0")
case "$LINES" in ''|*[!0-9]*) LINES=0 ;; esac

if [ "$LINES" -le "$MIN_LINES" ]; then
  exit 0
fi

echo "Blocked: $FILE_PATH is ${LINES} lines (threshold: ${MIN_LINES}). Do not read the whole file in this conversation. Use the cheap-reader subagent (skill /offload-heavy-io) to ask or summarize. If you need exact text for editing, re-read only the slice with offset and limit." >&2
exit 2
