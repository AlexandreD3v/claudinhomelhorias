#!/bin/bash
# Destino de instalação: projeto (./.claude/hooks/rodar-eslint-suitescript.sh, com o
# bloco de bloco-rodar-eslint-suitescript.json mesclado em .claude/settings.json).
# Fonte 029. PostToolUse em Write|Edit: roda o ESLint do próprio projeto
# (node_modules/.bin/eslint) no arquivo .js/.ts recém-gravado. Se o lint falhar,
# sai 2 e o stderr vai para o Claude corrigir (a gravação já aconteceu; PostToolUse
# não desfaz). Sem ESLint instalado no projeto, não faz nada. Requer jq.
if ! command -v jq >/dev/null 2>&1; then
  echo "Aviso: rodar-eslint-suitescript requer jq." >&2
  exit 0
fi
FILE=$(jq -r '.tool_input.file_path // empty')
case "$FILE" in *.js|*.ts) ;; *) exit 0 ;; esac
[ -f "$FILE" ] || exit 0
ESLINT="${CLAUDE_PROJECT_DIR:-.}/node_modules/.bin/eslint"
[ -x "$ESLINT" ] || exit 0
OUT=$("$ESLINT" --no-warn-ignored "$FILE" 2>&1)
if [ $? -ne 0 ]; then
  printf 'ESLint encontrou problemas em %s; corrija antes de seguir:\n%s\n' "$FILE" "$OUT" | head -c 8000 >&2
  exit 2
fi
exit 0
