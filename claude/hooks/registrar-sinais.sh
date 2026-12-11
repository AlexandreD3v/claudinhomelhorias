#!/bin/bash
# Destino de instalação: projeto (./.claude/hooks/registrar-sinais.sh, com o bloco de
# bloco-registrar-sinais.json mesclado em .claude/settings.json). Fonte 066 (M5).
# Só observa: acrescenta uma linha JSON em .claude/medicao/eventos.jsonl para
# SessionStart (source), PreCompact (trigger), Stop, PostToolUseFailure (tool_name) e
# SessionEnd (reason). Não escreve no stdout (no SessionStart o stdout viraria
# contexto) e sempre sai 0. Requer jq; sem jq, não faz nada. Adicione .claude/medicao/
# ao .gitignore.
command -v jq >/dev/null 2>&1 || exit 0
ROOT="${CLAUDE_PROJECT_DIR:-.}"
LOG="${SINAIS_LOG:-$ROOT/.claude/medicao/eventos.jsonl}"
mkdir -p "$(dirname "$LOG")" 2>/dev/null || exit 0
jq -c --arg ts "$(date '+%Y-%m-%dT%H:%M:%S%z')" \
  '{ts: $ts, evento: (.hook_event_name // "?"), session_id, trigger, source, motivo: .reason, tool_name} | with_entries(select(.value != null))' \
  >> "$LOG" 2>/dev/null
exit 0
