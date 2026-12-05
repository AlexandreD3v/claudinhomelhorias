#!/bin/bash
# Destino de instalação: projeto (./.claude/hooks/bloquear-leitura-grande.sh, com o
# bloco de bloco-bloquear-leitura-grande.json mesclado em .claude/settings.json).
# Fonte 019. Hook PreToolUse para Read: sai com código 2 (bloqueia) quando o
# Claude tenta ler um arquivo grande por inteiro. Deixa passar leitura com
# offset/limit, arquivo pequeno, e leituras dos subagentes leitor-barato,
# cheap-reader, gerador-boilerplate e boilerplate-writer (campo oficial
# agent_type). Requer jq. Limiar: DESVIAR_IO_MIN_LINHAS ou OFFLOAD_IO_MIN_LINES
# (padrão 350).

MIN_LINHAS="${DESVIAR_IO_MIN_LINHAS:-${OFFLOAD_IO_MIN_LINES:-350}}"
case "$MIN_LINHAS" in ''|*[!0-9]*) MIN_LINHAS=350 ;; esac

if ! command -v jq >/dev/null 2>&1; then
  echo "Blocked: este hook requer jq (instale jq e tente de novo)." >&2
  exit 2
fi

INPUT=$(cat)
AGENT_TYPE=$(printf '%s' "$INPUT" | jq -r '.agent_type // empty')
case "$AGENT_TYPE" in
  leitor-barato|cheap-reader|gerador-boilerplate|boilerplate-writer)
    exit 0
    ;;
esac

FILE_PATH=$(printf '%s' "$INPUT" | jq -r '.tool_input.file_path // empty')
OFFSET=$(printf '%s' "$INPUT" | jq -r '.tool_input.offset // empty')
LIMIT=$(printf '%s' "$INPUT" | jq -r '.tool_input.limit // empty')

# Leitura pontual: o Claude já sabe o trecho que precisa
if [ -n "$OFFSET" ] || [ -n "$LIMIT" ]; then
  exit 0
fi

if [ -z "$FILE_PATH" ] || [ ! -f "$FILE_PATH" ]; then
  exit 0
fi

LINHAS=$(wc -l < "$FILE_PATH" 2>/dev/null | tr -d ' ' || echo "0")
case "$LINHAS" in ''|*[!0-9]*) LINHAS=0 ;; esac

if [ "$LINHAS" -le "$MIN_LINHAS" ]; then
  exit 0
fi

echo "Blocked: o arquivo $FILE_PATH tem ${LINHAS} linhas (limiar: ${MIN_LINHAS}). Não leia o arquivo inteiro nesta conversa. Use o subagente leitor-barato (skill /desviar-io-pesado) para perguntar ou resumir. Se precisar do texto exato para editar, releia só o trecho com offset e limit." >&2
exit 2
