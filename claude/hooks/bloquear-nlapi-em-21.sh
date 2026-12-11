#!/bin/bash
# Destino de instalação: projeto (./.claude/hooks/bloquear-nlapi-em-21.sh, com o
# bloco de bloco-bloquear-nlapi-em-21.json mesclado em .claude/settings.json).
# Fonte 022 (C3). Padrão da fonte 011: lê o JSON de stdin com jq e sai 2
# (bloqueia) com o motivo no stderr. Hook PreToolUse para Write|Edit em
# arquivos .js/.ts: bloqueia quando o arquivo resultante declara
# "@NApiVersion 2.1" e ainda tem chamada de SuiteScript 1.0 (nlapi*/nlobj*).
# A Oracle diz que um script 2.1 não pode chamar APIs 1.0. Deixa passar o
# arquivo 1.0 intocado (sem anotação 2.1), o 2.1 limpo e qualquer outro tipo
# de arquivo. Para Edit, o resultado é aproximado: arquivo atual sem o
# old_string, mais o new_string. Requer jq.
# Fonte 066 (M7): se lib-registrar-bloqueio.sh estiver ao lado, cada bloqueio vira
# uma linha em .claude/medicao/bloqueios.tsv. Sem a biblioteca, nada muda.
LIB_BLOQUEIO="$(dirname "$0")/lib-registrar-bloqueio.sh"
# shellcheck source=/dev/null
[ -f "$LIB_BLOQUEIO" ] && . "$LIB_BLOQUEIO"
command -v registrar_bloqueio >/dev/null 2>&1 || registrar_bloqueio() { :; }

if ! command -v jq >/dev/null 2>&1; then
  echo "Blocked: este hook requer jq (instale jq e tente de novo)." >&2
  registrar_bloqueio "bloquear-nlapi-em-21" "jq ausente"
  exit 2
fi

INPUT=$(cat)
TOOL=$(printf '%s' "$INPUT" | jq -r '.tool_name // empty')
FILE_PATH=$(printf '%s' "$INPUT" | jq -r '.tool_input.file_path // empty')

case "$FILE_PATH" in
  *.js|*.ts) ;;
  *) exit 0 ;;
esac

case "$TOOL" in
  Write)
    RESULT=$(printf '%s' "$INPUT" | jq -r '.tool_input.content // empty')
    ;;
  Edit)
    OLD=$(printf '%s' "$INPUT" | jq -r '.tool_input.old_string // empty')
    NEW=$(printf '%s' "$INPUT" | jq -r '.tool_input.new_string // empty')
    CURRENT=""
    [ -f "$FILE_PATH" ] && CURRENT=$(cat "$FILE_PATH")
    if [ -n "$OLD" ]; then
      CURRENT="${CURRENT//"$OLD"/}"
    fi
    RESULT="$CURRENT"$'\n'"$NEW"
    ;;
  *) exit 0 ;;
esac

if ! printf '%s' "$RESULT" | grep -qE '@NApiVersion[[:space:]]+2\.1([^0-9]|$)'; then
  exit 0
fi

ACHADOS=$(printf '%s' "$RESULT" | grep -oE '\bnl(api|obj)[A-Z][A-Za-z0-9_]*' | sort -u | head -5 | tr '\n' ' ')
if [ -n "$ACHADOS" ]; then
  echo "Blocked: $FILE_PATH declara @NApiVersion 2.1 mas ainda usa SuiteScript 1.0: ${ACHADOS}. Um script 2.1 não pode chamar APIs 1.0. Converta essas chamadas para módulos N/ (mapa oficial 1.0 -> 2.1, ou a skill netsuite-suitescript-upgrade) e troque a anotação para 2.1 por último." >&2
  registrar_bloqueio "bloquear-nlapi-em-21" "$FILE_PATH: $ACHADOS"
  exit 2
fi
exit 0
