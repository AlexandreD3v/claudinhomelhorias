#!/bin/bash
# Destino de instalação: projeto (./.claude/hooks/proteger-arquivos.sh, com o
# bloco de bloco-proteger-arquivos.json mesclado em .claude/settings.json).
# Fonte 011. Adaptado do exemplo oficial "Block edits to protected files"
# (https://code.claude.com/docs/en/hooks-guide, acesso 2026-12-02).
# Hook PreToolUse para Edit|Write: sai com código 2 (bloqueia) quando o caminho
# casa com um padrão protegido; o stderr volta ao Claude como motivo.
# Requer jq. Não cobre comandos de shell: combine com permissions.deny e o
# sandbox (fonte 012).
# Fonte 066 (M7): se lib-registrar-bloqueio.sh estiver ao lado, cada bloqueio vira
# uma linha em .claude/medicao/bloqueios.tsv. Sem a biblioteca, nada muda.
LIB_BLOQUEIO="$(dirname "$0")/lib-registrar-bloqueio.sh"
# shellcheck source=/dev/null
[ -f "$LIB_BLOQUEIO" ] && . "$LIB_BLOQUEIO"
command -v registrar_bloqueio >/dev/null 2>&1 || registrar_bloqueio() { :; }

INPUT=$(cat)
FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // empty')

# Normaliza separadores do Windows para os padrões abaixo casarem
FILE_PATH="${FILE_PATH//\\//}"

# Ajuste a lista ao seu projeto
PROTECTED_PATTERNS=(".env" "package-lock.json" ".git/")

for pattern in "${PROTECTED_PATTERNS[@]}"; do
  if [[ "$FILE_PATH" == *"$pattern"* ]]; then
    echo "Blocked: $FILE_PATH matches protected pattern '$pattern'" >&2
    registrar_bloqueio "proteger-arquivos" "$FILE_PATH ($pattern)"
    exit 2
  fi
done

exit 0
