#!/bin/bash
# Destino de instalação: repo (medicao/rodar-benchmark.sh; rode num repositório de teste). Fonte 066 (M2).
# Roda o corpus (M1) em cada braço, N repetições, em ordem aleatória com semente fixa:
# cópia limpa por execução (sem o gabarito), sobreposição do braço, git init, depois
# claude -p --output-format json --model --max-turns --max-budget-usd --no-session-persistence
# --permission-mode acceptEdits + flags do braço. Guarda o JSON bruto e chama o avaliador (M3).
# Nunca faz deploy. Requer bash, jq, python3, coreutils GNU (shuf, date +%3N, timeout).
# CLAUDE_BIN troca o executável (ex.: autoteste/claude-falso.sh para testar sem API).
set -u
CORPUS="" ARMS="" REPS=5 OUT="" MODEL="sonnet" TURNS=30 USD=2 SEED=66 DRY=0 TIMEOUT=900
CLAUDE_BIN="${CLAUDE_BIN:-claude}"
KIT="$(cd "$(dirname "$0")" && pwd)"
usage() { echo "uso: $0 -c CORPUS -a BRACOS -o SAIDA [-n REPETICOES=5] [-m MODELO=sonnet] [-t TURNOS=30] [-u USD=2] [-s SEMENTE=66] [-T TIMEOUT_S=900] [-x (só o plano)]" >&2; exit 1; }
while getopts "c:a:n:o:m:t:u:s:T:x" o; do
  case "$o" in
    c) CORPUS=$OPTARG ;; a) ARMS=$OPTARG ;; n) REPS=$OPTARG ;; o) OUT=$OPTARG ;; m) MODEL=$OPTARG ;;
    t) TURNS=$OPTARG ;; u) USD=$OPTARG ;; s) SEED=$OPTARG ;; T) TIMEOUT=$OPTARG ;; x) DRY=1 ;; *) usage ;;
  esac
done
[ -n "$CORPUS" ] && [ -n "$ARMS" ] && [ -n "$OUT" ] || usage
command -v jq >/dev/null 2>&1 || { echo "requer jq" >&2; exit 1; }
CORPUS="$(cd "$CORPUS" && pwd)"; ARMS_DIR="$(cd "$(dirname "$ARMS")" && pwd)"
mkdir -p "$OUT/raw" "$OUT/trabalho"
PLAN="$OUT/plano.txt"; : > "$PLAN"
while IFS='|' read -r NAME OVL FLAGS; do
  case "$NAME" in ''|\#*) continue ;; esac
  for S in "$CORPUS"/s[0-9][0-9]-*/; do
    S=$(basename "$S")
    for R in $(seq 1 "$REPS"); do printf '%s|%s|%s|%s|%s\n' "$NAME" "$OVL" "$S" "$R" "$FLAGS" >> "$PLAN"; done
  done
done < "$ARMS"
shuf --random-source=<(yes "$SEED") "$PLAN" -o "$PLAN"
echo "plano: $(wc -l < "$PLAN") execuções em $PLAN" >&2
if [ "$DRY" = 1 ]; then cat "$PLAN"; exit 0; fi
"$CLAUDE_BIN" --version > "$OUT/versao.txt" 2>&1 || true
PROMPT_T=$(cat "$CORPUS/prompt-padrao.txt")
while IFS='|' read -r NAME OVL S R FLAGS; do
  ID="$NAME-$S-r$R"
  if [[ " $FLAGS " == *" --bare "* ]] && [ -z "${ANTHROPIC_API_KEY:-}" ]; then echo "$ID: pulado (--bare exige ANTHROPIC_API_KEY, API paga)" >&2; continue; fi
  W="$OUT/trabalho/$ID"; rm -rf "$W"; mkdir -p "$W"
  cp -R "$CORPUS/$S/." "$W/"; rm -f "$W/gabarito.json"
  if [ -n "$OVL" ] && [ "$OVL" != "-" ]; then cp -R "$ARMS_DIR/$OVL/." "$W/"; fi
  (cd "$W" && git init -q && git add -A && git -c user.name=bench -c user.email=bench@local commit -qm base) >/dev/null 2>&1
  FILE=$(jq -r .file "$CORPUS/$S/gabarito.json")
  PROMPT="${PROMPT_T//\{arquivo\}/$FILE}"
  T0=$(date +%s%3N)
  # shellcheck disable=SC2086
  (cd "$W" && timeout "$TIMEOUT" "$CLAUDE_BIN" -p "$PROMPT" --output-format json --model "$MODEL" \
     --max-turns "$TURNS" --max-budget-usd "$USD" --no-session-persistence --permission-mode acceptEdits $FLAGS) \
     > "$OUT/raw/$ID.json" 2> "$OUT/raw/$ID.err" < /dev/null
  RC=$?; T1=$(date +%s%3N)
  J="$OUT/raw/$ID.json"
  COST=$(jq -r '.total_cost_usd // empty' "$J" 2>/dev/null); SID=$(jq -r '.session_id // empty' "$J" 2>/dev/null)
  DUR=$(jq -r '.duration_ms // empty' "$J" 2>/dev/null); TRN=$(jq -r '.num_turns // empty' "$J" 2>/dev/null)
  python3 "$KIT/avaliar-resultado.py" --dir "$W" --gabarito "$CORPUS/$S/gabarito.json" --out "$OUT/resultados.csv" \
    --meta run_id="$ID" arm="$NAME" script="$S" rep="$R" exit="$RC" cost_usd="$COST" duration_ms="$DUR" \
           turns="$TRN" wall_ms=$((T1 - T0)) session_id="$SID" > /dev/null
  echo "$ID exit=$RC custo=${COST:-?}" >&2
done < "$PLAN"
echo "fim: $OUT/resultados.csv" >&2
