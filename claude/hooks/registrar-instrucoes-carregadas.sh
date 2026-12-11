#!/bin/bash
# Destino de instalação: projeto (./.claude/hooks/registrar-instrucoes-carregadas.sh,
# com o bloco de bloco-registrar-instrucoes-carregadas.json mesclado em
# .claude/settings.json). Fonte 038. InstructionsLoaded: anota em
# .claude/instrucoes-carregadas.log cada CLAUDE.md ou regra que entrou no contexto
# (hora, motivo, escopo, arquivo e o arquivo que disparou). Só observa: a doc diz
# que esse evento não bloqueia nem altera a carga. Adicione o log ao .gitignore.
command -v jq >/dev/null 2>&1 || exit 0
ROOT="${CLAUDE_PROJECT_DIR:-.}"
LOG="${INSTRUCOES_LOG:-$ROOT/.claude/instrucoes-carregadas.log}"
mkdir -p "$(dirname "$LOG")"
jq -r --arg t "$(date '+%Y-%m-%d %H:%M:%S')" '[$t, (.load_reason // "?"), (.memory_type // "?"), (.file_path // "?"), (.trigger_file_path // "-")] | @tsv' >> "$LOG"
exit 0
