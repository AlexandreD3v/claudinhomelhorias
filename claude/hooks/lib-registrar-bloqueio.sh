#!/bin/bash
# Destino de instalação: projeto (./.claude/hooks/lib-registrar-bloqueio.sh, ao lado dos
# hooks que bloqueiam). Fonte 066 (M7). Biblioteca carregada com "." pelos hooks
# proteger-arquivos (011), bloquear-nlapi-em-21 (022), bloquear-deploy-suitecloud (024)
# e proteger-js-compilado (032). Não é executada sozinha. Acrescenta uma linha TSV
# (hora, hook, motivo) em .claude/medicao/bloqueios.tsv. Nunca escreve no stdout nem
# muda o código de saída do hook. Adicione .claude/medicao/ ao .gitignore.
registrar_bloqueio() {
  local log="${BLOQUEIOS_LOG:-${CLAUDE_PROJECT_DIR:-.}/.claude/medicao/bloqueios.tsv}"
  mkdir -p "$(dirname "$log")" 2>/dev/null || return 0
  printf '%s\t%s\t%s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$1" "$(printf '%s' "$2" | tr '\t\n' '  ' | cut -c1-300)" >> "$log" 2>/dev/null
  return 0
}
