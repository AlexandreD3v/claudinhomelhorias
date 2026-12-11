#!/bin/bash
# Install destination: project (./.claude/hooks/block-suitecloud-deploy.sh, with the
# block-suitecloud-deploy-block.json block merged into .claude/settings.json).
# Source 024. Source 011 pattern: reads stdin JSON with jq and exits 2 with the
# reason on stderr. PreToolUse on Bash: blocks `suitecloud project:deploy`
# (except --dryrun), `file:upload` and `account:setup` / `account:setup:ci`. A
# person deploys and sets up accounts. Limit: it only matches the command text;
# a script the agent writes and runs (package.json scripts included) slips through.
# Source 066 (M7): if lib-log-block.sh sits next to this file, each block becomes a
# line in .claude/measurement/blocks.tsv. Without the library, nothing changes.
LIB_BLOCK="$(dirname "$0")/lib-log-block.sh"
# shellcheck source=/dev/null
[ -f "$LIB_BLOCK" ] && . "$LIB_BLOCK"
command -v log_block >/dev/null 2>&1 || log_block() { :; }
if ! command -v jq >/dev/null 2>&1; then
  echo "Blocked: this hook requires jq (install jq and retry)." >&2
  log_block "block-suitecloud-deploy" "jq missing"
  exit 2
fi
CMD=$(jq -r '.tool_input.command // empty')
[ -z "$CMD" ] && exit 0
if printf '%s' "$CMD" | grep -Eq '(file:upload|account:setup)'; then
  echo "Blocked: SuiteCloud file upload and account setup are done by a person, not the agent." >&2
  log_block "block-suitecloud-deploy" "upload/setup: $CMD"
  exit 2
fi
if printf '%s' "$CMD" | grep -Eq 'project:deploy' && ! printf '%s' "$CMD" | grep -Eq -- '--dryrun'; then
  echo "Blocked: a person runs SuiteCloud deploys. To check without applying, use project:deploy --dryrun." >&2
  log_block "block-suitecloud-deploy" "deploy: $CMD"
  exit 2
fi
exit 0
