#!/bin/bash
# Destino de instalação: usuario (~/.claude/linha-status.sh, referenciado em
# "statusLine" no ~/.claude/settings.json). Fonte 048. Recebe o JSON da sessão no
# stdin e imprime: modelo | % do contexto | custo estimado (USD) | branch git.
# O custo é estimado a preço de tabela e pode diferir da fatura (doc oficial).
# Requer jq.
export LC_NUMERIC=C
input=$(cat)
MODELO=$(printf '%s' "$input" | jq -r '.model.display_name // "?"')
PCT=$(printf '%s' "$input" | jq -r '.context_window.used_percentage // 0' | cut -d. -f1)
CUSTO=$(printf '%s' "$input" | jq -r '.cost.total_cost_usd // 0')
DIR=$(printf '%s' "$input" | jq -r '.workspace.current_dir // .cwd // "."')
BRANCH=$(git -C "$DIR" branch --show-current 2>/dev/null)
printf '[%s] ctx %s%% | US$ %.2f%s\n' "$MODELO" "$PCT" "$CUSTO" "${BRANCH:+ | $BRANCH}"
