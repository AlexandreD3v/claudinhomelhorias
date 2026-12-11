#!/bin/bash
# Destino de instalação: usuario (~/.claude/linha-status-medicao.sh, referenciado por
# statusLine no ~/.claude/settings.json). Fonte 066 (M6), sobre a 048.
# Grava o último JSON da status line de cada sessão em
# ~/.claude/medicao/ultimo-<session_id>.json (custo, duração, % de contexto, linhas,
# prompt_cache) e depois desenha a linha com a status line da 048, se existir.
# O arquivo é sobrescrito a cada atualização: ao fim da sessão, fica a foto final.
# Requer jq para gravar; sem jq, só desenha.
INPUT=$(cat)
DIR="${MEDICAO_DIR:-$HOME/.claude/medicao}"
if command -v jq >/dev/null 2>&1; then
  SID=$(printf '%s' "$INPUT" | jq -r '.session_id // empty' 2>/dev/null)
  SID="${SID//[^A-Za-z0-9_-]/_}"
  if [ -n "$SID" ] && mkdir -p "$DIR" 2>/dev/null; then
    TMP="$DIR/.ultimo-$SID.$$"
    printf '%s\n' "$INPUT" > "$TMP" 2>/dev/null && mv -f "$TMP" "$DIR/ultimo-$SID.json" 2>/dev/null
  fi
fi
BASE="${LINHA_STATUS_BASE:-$HOME/.claude/linha-status.sh}"
if [ -x "$BASE" ]; then
  printf '%s' "$INPUT" | "$BASE"
else
  printf '%s' "$INPUT" | jq -r '"ctx \((.context_window.used_percentage // 0) | floor)% | US$ \((.cost.total_cost_usd // 0) * 100 | round / 100)"' 2>/dev/null || echo "ctx ?"
fi
