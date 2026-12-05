#!/bin/bash
# Install destination: project (./.claude/hooks/block-bash-large-read.sh, with the
# block-bash-large-read-block.json block merged into .claude/settings.json).
# Source 019. PreToolUse hook for Bash: exits 2 (blocks) when the command is
# cat/less/more (or tail from a line to the end, e.g. tail -n +1) on a large
# file. Allows windowed head and tail (head -N, tail -n 20, bare head/tail =
# 10 lines), pipes, stdout redirection, small files, and the cheap-reader,
# leitor-barato, boilerplate-writer and gerador-boilerplate subagents
# (official agent_type field). Requires jq. Threshold: OFFLOAD_IO_MIN_LINES or
# DESVIAR_IO_MIN_LINHAS (default 350).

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

COMMAND=$(printf '%s' "$INPUT" | jq -r '.tool_input.command // empty')
[ -z "$COMMAND" ] && exit 0

# Pipe: already a filtered read (cat file | grep ...)
printf '%s' "$COMMAND" | grep -qE '\|' && exit 0

# Stdout redirected to a file (does not load contents into context).
# A lone "2>" is not treated as stdout redirection (cat file 2>/dev/null
# still prints the whole file).
printf '%s' "$COMMAND" | grep -qE '(^|[^0-9])>>?[[:space:]]*[^[:space:]>&]' && exit 0

# Simple words: quotes are not interpreted (documented limitation).
# shellcheck disable=SC2086
set -- $COMMAND

while [ $# -gt 0 ]; do
  case "$1" in
    *=*) shift ;;
    *) break ;;
  esac
done
[ $# -eq 0 ] && exit 0

CMD="$1"
CMD="${CMD##*/}"
shift

case "$CMD" in
  cat|head|tail|less|more) ;;
  *) exit 0 ;;
esac

# head and windowed tail (default: 10 lines) do not read the whole file.
# tail -n +N / tail +N reads from line N to the end — that can be the whole file.
TAIL_TO_END=0
FILES=()

consume_val() {
  case "$1" in
    +*) [ "$CMD" = tail ] && TAIL_TO_END=1 ;;
  esac
}

while [ $# -gt 0 ]; do
  ARG="$1"
  case "$ARG" in
    --lines=+*|--bytes=+*)
      [ "$CMD" = tail ] && TAIL_TO_END=1
      shift
      continue
      ;;
    --lines=*|--bytes=*)
      VAL="${ARG#*=}"
      consume_val "$VAL"
      shift
      continue
      ;;
    -n|--lines|-c|--bytes)
      if [ $# -ge 2 ]; then
        consume_val "$2"
        shift 2
        continue
      fi
      shift
      continue
      ;;
    -n+*|-n[+0-9]*)
      VAL="${ARG#-n}"
      consume_val "$VAL"
      shift
      continue
      ;;
    +[0-9]*)
      if [ "$CMD" = tail ]; then
        TAIL_TO_END=1
        shift
        continue
      fi
      FILES+=("$ARG")
      shift
      continue
      ;;
    -*)
      case "$ARG" in
        -n[+]*)
          VAL="${ARG#-n}"
          consume_val "$VAL"
          ;;
      esac
      shift
      continue
      ;;
    *)
      FILES+=("$ARG")
      shift
      continue
      ;;
  esac
done

if [ "$CMD" = head ]; then
  exit 0
fi
if [ "$CMD" = tail ] && [ "$TAIL_TO_END" -eq 0 ]; then
  exit 0
fi

LARGE=()
for F in "${FILES[@]+"${FILES[@]}"}"; do
  F=$(printf '%s' "$F" | tr -d '"' | tr -d "'")
  [ -z "$F" ] && continue
  [ ! -f "$F" ] && continue
  LINES=$(wc -l < "$F" 2>/dev/null | tr -d ' ' || echo "0")
  case "$LINES" in ''|*[!0-9]*) LINES=0 ;; esac
  if [ "$LINES" -gt "$MIN_LINES" ]; then
    LARGE+=("$F ($LINES lines)")
  fi
done

if [ ${#LARGE[@]} -eq 0 ]; then
  exit 0
fi

LIST=$(IFS=', '; echo "${LARGE[*]}")
echo "Blocked: full read of a large file: ${LIST} (threshold: ${MIN_LINES}). Do not use cat/less/more (or tail -n +1) on this file. Use the cheap-reader subagent (skill /offload-heavy-io). For a slice, use windowed head/tail or the Read tool with offset and limit." >&2
exit 2
