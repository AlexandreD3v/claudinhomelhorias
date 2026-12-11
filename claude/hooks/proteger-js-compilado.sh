#!/bin/bash
# Destino de instalação: projeto (./.claude/hooks/proteger-js-compilado.sh, com o
# bloco de bloco-proteger-js-compilado.json mesclado em .claude/settings.json).
# Fonte 032. Padrão da fonte 011. PreToolUse em Write|Edit: num projeto
# TypeScript (há tsconfig.json na raiz), bloqueia edição de .js dentro de
# FileCabinet/SuiteScripts/, que é saída do compilador. Edite o .ts de origem.
# Ajuste a pasta com a variável PASTA_COMPILADA. Requer jq.
if ! command -v jq >/dev/null 2>&1; then
  echo "Blocked: este hook requer jq (instale jq e tente de novo)." >&2
  exit 2
fi
FILE=$(jq -r '.tool_input.file_path // empty')
ROOT="${CLAUDE_PROJECT_DIR:-.}"
[ -f "$ROOT/tsconfig.json" ] || exit 0
PASTA="${PASTA_COMPILADA:-FileCabinet/SuiteScripts/}"
case "$FILE" in
  *"$PASTA"*.js)
    echo "Blocked: $FILE é JavaScript compilado a partir de TypeScript. Edite o .ts de origem e recompile (npx tsc)." >&2
    exit 2 ;;
esac
exit 0
