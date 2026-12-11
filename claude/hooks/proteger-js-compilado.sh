#!/bin/bash
# Destino de instalação: projeto (./.claude/hooks/proteger-js-compilado.sh, com o
# bloco de bloco-proteger-js-compilado.json mesclado em .claude/settings.json).
# Fonte 032. Padrão da fonte 011. PreToolUse em Write|Edit: num projeto
# TypeScript (há tsconfig.json na raiz), bloqueia edição de .js dentro de
# FileCabinet/SuiteScripts/, que é saída do compilador. Edite o .ts de origem.
# Ajuste a pasta com a variável PASTA_COMPILADA. Requer jq.
# Fonte 066 (M7): se lib-registrar-bloqueio.sh estiver ao lado, cada bloqueio vira
# uma linha em .claude/medicao/bloqueios.tsv. Sem a biblioteca, nada muda.
LIB_BLOQUEIO="$(dirname "$0")/lib-registrar-bloqueio.sh"
# shellcheck source=/dev/null
[ -f "$LIB_BLOQUEIO" ] && . "$LIB_BLOQUEIO"
command -v registrar_bloqueio >/dev/null 2>&1 || registrar_bloqueio() { :; }
if ! command -v jq >/dev/null 2>&1; then
  echo "Blocked: este hook requer jq (instale jq e tente de novo)." >&2
  registrar_bloqueio "proteger-js-compilado" "jq ausente"
  exit 2
fi
FILE=$(jq -r '.tool_input.file_path // empty')
ROOT="${CLAUDE_PROJECT_DIR:-.}"
[ -f "$ROOT/tsconfig.json" ] || exit 0
PASTA="${PASTA_COMPILADA:-FileCabinet/SuiteScripts/}"
case "$FILE" in
  *"$PASTA"*.js)
    echo "Blocked: $FILE é JavaScript compilado a partir de TypeScript. Edite o .ts de origem e recompile (npx tsc)." >&2
    registrar_bloqueio "proteger-js-compilado" "$FILE"
    exit 2 ;;
esac
exit 0
