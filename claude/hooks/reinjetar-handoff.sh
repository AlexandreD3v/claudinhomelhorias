#!/bin/bash
# Destino de instalação: projeto (./.claude/hooks/reinjetar-handoff.sh, com o bloco
# de bloco-memoria-de-sessao.json mesclado em .claude/settings.json).
# Fonte 036. SessionStart (matcher "resume|compact"): devolve o começo do
# HANDOFF.md do projeto como additionalContext, para o Claude retomar o estado
# depois de /resume ou de uma compactação. A doc limita additionalContext a
# 10.000 caracteres; aqui o corte é 9.000. Arquivo: variável HANDOFF_ARQUIVO
# (padrão: HANDOFF.md na raiz). SessionStart não bloqueia. Requer jq.
command -v jq >/dev/null 2>&1 || exit 0
ROOT="${CLAUDE_PROJECT_DIR:-.}"
ARQ="${HANDOFF_ARQUIVO:-$ROOT/HANDOFF.md}"
[ -f "$ARQ" ] || exit 0
TXT=$(head -c 9000 "$ARQ")
jq -n --arg c "Estado salvo em $(basename "$ARQ") (releia antes de continuar):
$TXT" '{hookSpecificOutput:{hookEventName:"SessionStart",additionalContext:$c}}'
exit 0
