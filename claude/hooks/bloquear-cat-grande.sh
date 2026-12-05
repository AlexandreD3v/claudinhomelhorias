#!/bin/bash
# Destino de instalação: projeto (./.claude/hooks/bloquear-cat-grande.sh, com o
# bloco de bloco-bloquear-cat-grande.json mesclado em .claude/settings.json).
# Fonte 019. Hook PreToolUse para Bash: sai com código 2 (bloqueia) quando o
# comando é cat/less/more (ou tail a partir de uma linha até o fim, ex. tail -n +1)
# sobre arquivo grande. Deixa passar head e tail com janela (head -N, tail -n 20,
# head/tail sem flags = 10 linhas), pipes, redirecionamento de stdout, arquivo
# pequeno, e os subagentes leitor-barato, cheap-reader, gerador-boilerplate e
# boilerplate-writer (campo oficial agent_type). Requer jq. Limiar:
# DESVIAR_IO_MIN_LINHAS ou OFFLOAD_IO_MIN_LINES (padrão 350).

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

COMMAND=$(printf '%s' "$INPUT" | jq -r '.tool_input.command // empty')
[ -z "$COMMAND" ] && exit 0

# Pipe: leitura já filtrada (cat arquivo | grep ...)
printf '%s' "$COMMAND" | grep -qE '\|' && exit 0

# Redirecionamento de stdout para arquivo (não carrega o conteúdo no contexto).
# Não trata "2>" sozinho como redirecionamento de stdout (cat arq 2>/dev/null
# ainda imprime o arquivo inteiro).
printf '%s' "$COMMAND" | grep -qE '(^|[^0-9])>>?[[:space:]]*[^[:space:]>&]' && exit 0

# Palavras simples: aspas não são interpretadas (limitação documentada).
# shellcheck disable=SC2086
set -- $COMMAND

# Pula atribuições de ambiente no começo (FOO=bar cat ...)
while [ $# -gt 0 ]; do
  case "$1" in
    *=*) shift ;;
    *) break ;;
  esac
done
[ $# -eq 0 ] && exit 0

CMD="$1"
CMD="${CMD##*/}"
shift

case "$CMD" in
  cat|head|tail|less|more) ;;
  *) exit 0 ;;
esac

# head e tail com janela (padrão: 10 linhas) não leem o arquivo inteiro.
# tail -n +N / tail +N lê da linha N até o fim — isso pode ser o arquivo todo.
TAIL_ATE_O_FIM=0
FILES=()

consume_val() {
  # $1 é o valor de -n/--lines/-c/--bytes
  case "$1" in
    +*) [ "$CMD" = tail ] && TAIL_ATE_O_FIM=1 ;;
  esac
}

while [ $# -gt 0 ]; do
  ARG="$1"
  case "$ARG" in
    --lines=+*|--bytes=+*)
      [ "$CMD" = tail ] && TAIL_ATE_O_FIM=1
      shift
      continue
      ;;
    --lines=*|--bytes=*)
      VAL="${ARG#*=}"
      consume_val "$VAL"
      shift
      continue
      ;;
    -n|--lines|-c|--bytes)
      if [ $# -ge 2 ]; then
        consume_val "$2"
        shift 2
        continue
      fi
      shift
      continue
      ;;
    -n+*|-n[+0-9]*)
      # tail -n+1 ou tail -n+10
      VAL="${ARG#-n}"
      consume_val "$VAL"
      shift
      continue
      ;;
    +[0-9]*)
      if [ "$CMD" = tail ]; then
        TAIL_ATE_O_FIM=1
        shift
        continue
      fi
      FILES+=("$ARG")
      shift
      continue
      ;;
    -*)
      # Flags compactas: -n20, -100, --number, -v, etc.
      case "$ARG" in
        -n[+]* )
          VAL="${ARG#-n}"
          consume_val "$VAL"
          ;;
      esac
      shift
      continue
      ;;
    *)
      FILES+=("$ARG")
      shift
      continue
      ;;
  esac
done

# head (sempre janela) e tail com janela: deixar passar
if [ "$CMD" = head ]; then
  exit 0
fi
if [ "$CMD" = tail ] && [ "$TAIL_ATE_O_FIM" -eq 0 ]; then
  exit 0
fi

# cat, less, more, ou tail da linha N até o fim: checar tamanho
LARGE=()
for F in "${FILES[@]+"${FILES[@]}"}"; do
  F=$(printf '%s' "$F" | tr -d '"' | tr -d "'")
  [ -z "$F" ] && continue
  [ ! -f "$F" ] && continue
  LINHAS=$(wc -l < "$F" 2>/dev/null | tr -d ' ' || echo "0")
  case "$LINHAS" in ''|*[!0-9]*) LINHAS=0 ;; esac
  if [ "$LINHAS" -gt "$MIN_LINHAS" ]; then
    LARGE+=("$F ($LINHAS linhas)")
  fi
done

if [ ${#LARGE[@]} -eq 0 ]; then
  exit 0
fi

LISTA=$(IFS=', '; echo "${LARGE[*]}")
echo "Blocked: leitura completa de arquivo grande: ${LISTA} (limiar: ${MIN_LINHAS}). Não use cat/less/more (nem tail -n +1) neste arquivo. Use o subagente leitor-barato (skill /desviar-io-pesado). Para um trecho, use head/tail com janela ou a ferramenta Read com offset e limit." >&2
exit 2
