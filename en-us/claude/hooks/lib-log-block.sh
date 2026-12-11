#!/bin/bash
# Install destination: project (./.claude/hooks/lib-log-block.sh, next to the blocking
# hooks). Source 066 (M7). Library loaded with "." by the hooks protect-files (011),
# block-nlapi-in-21 (022), block-suitecloud-deploy (024) and protect-compiled-js (032).
# Not run on its own. Appends one TSV line (time, hook, reason) to
# .claude/measurement/blocks.tsv. Never writes to stdout or changes the hook's exit
# code. Add .claude/measurement/ to .gitignore.
log_block() {
  local log="${BLOCKS_LOG:-${CLAUDE_PROJECT_DIR:-.}/.claude/measurement/blocks.tsv}"
  mkdir -p "$(dirname "$log")" 2>/dev/null || return 0
  printf '%s\t%s\t%s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$1" "$(printf '%s' "$2" | tr '\t\n' '  ' | cut -c1-300)" >> "$log" 2>/dev/null
  return 0
}
