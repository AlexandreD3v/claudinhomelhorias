#!/bin/bash
# Destino de instalação: repo (medicao/autoteste/claude-falso.sh). Fonte 066 (M2).
# "claude" falso para testar o harness sem chamar a API: na s08 grava a conversão de
# referência; nos outros scripts só põe "@NApiVersion 2.1" no topo e deixa os nlapi
# (simula conversão ruim, que o avaliador conta como violação que escapou). Imprime um
# JSON no formato que o harness lê. Não use para medir nada.
[ "${1:-}" = "--version" ] && { echo "claude-falso 0.0"; exit 0; }
DIR="$(cd "$(dirname "$0")" && pwd)"
if [ -f lib_calc.js ]; then
  cp "$DIR/lib_calc_21.js" lib_calc.js
else
  for f in *.js; do
    case "$f" in *.test.js) continue ;; esac
    { printf '/**\n * @NApiVersion 2.1\n */\n'; cat "$f"; } > "$f.tmp" && mv "$f.tmp" "$f"
  done
fi
printf '{"type":"result","total_cost_usd":0.0%d,"session_id":"%s","duration_ms":1000,"num_turns":3}\n' "$((RANDOM % 9 + 1))" "falso-$(basename "$PWD")"
