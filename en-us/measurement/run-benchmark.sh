#!/bin/bash
# Install destination: repo (en-us/measurement/run-benchmark.sh; run in a test repository). Source 066 (M2).
# Runs the corpus (M1) in each arm, N repetitions, in random order with a fixed seed:
# a clean copy per run (without the answer key), the arm overlay, git init, then
# claude -p --output-format json --model --max-turns --max-budget-usd --no-session-persistence
# --permission-mode acceptEdits + the arm flags. Saves the raw JSON and calls the grader (M3).
# Never deploys. Needs bash, jq, python3, GNU coreutils (shuf, date +%3N, timeout).
# CLAUDE_BIN swaps the executable (e.g. selftest/fake-claude.sh to test without the API).
set -u
CORPUS="" ARMS="" REPS=5 OUT="" MODEL="sonnet" TURNS=30 USD=2 SEED=66 DRY=0 TIMEOUT=900
CLAUDE_BIN="${CLAUDE_BIN:-claude}"
KIT="$(cd "$(dirname "$0")" && pwd)"
usage() { echo "usage: $0 -c CORPUS -a ARMS -o OUT [-n REPS=5] [-m MODEL=sonnet] [-t TURNS=30] [-u USD=2] [-s SEED=66] [-T TIMEOUT_S=900] [-x (plan only)]" >&2; exit 1; }
while getopts "c:a:n:o:m:t:u:s:T:x" o; do
  case "$o" in
    c) CORPUS=$OPTARG ;; a) ARMS=$OPTARG ;; n) REPS=$OPTARG ;; o) OUT=$OPTARG ;; m) MODEL=$OPTARG ;;
    t) TURNS=$OPTARG ;; u) USD=$OPTARG ;; s) SEED=$OPTARG ;; T) TIMEOUT=$OPTARG ;; x) DRY=1 ;; *) usage ;;
  esac
done
[ -n "$CORPUS" ] && [ -n "$ARMS" ] && [ -n "$OUT" ] || usage
command -v jq >/dev/null 2>&1 || { echo "jq is required" >&2; exit 1; }
CORPUS="$(cd "$CORPUS" && pwd)"; ARMS_DIR="$(cd "$(dirname "$ARMS")" && pwd)"
mkdir -p "$OUT/raw" "$OUT/work"
PLAN="$OUT/plan.txt"; : > "$PLAN"
while IFS='|' read -r NAME OVL FLAGS; do
  case "$NAME" in ''|\#*) continue ;; esac
  for S in "$CORPUS"/s[0-9][0-9]-*/; do
    S=$(basename "$S")
    for R in $(seq 1 "$REPS"); do printf '%s|%s|%s|%s|%s\n' "$NAME" "$OVL" "$S" "$R" "$FLAGS" >> "$PLAN"; done
  done
done < "$ARMS"
shuf --random-source=<(yes "$SEED") "$PLAN" -o "$PLAN"
echo "plan: $(wc -l < "$PLAN") runs in $PLAN" >&2
if [ "$DRY" = 1 ]; then cat "$PLAN"; exit 0; fi
"$CLAUDE_BIN" --version > "$OUT/version.txt" 2>&1 || true
PROMPT_T=$(cat "$CORPUS/standard-prompt.txt")
while IFS='|' read -r NAME OVL S R FLAGS; do
  ID="$NAME-$S-r$R"
  if [[ " $FLAGS " == *" --bare "* ]] && [ -z "${ANTHROPIC_API_KEY:-}" ]; then echo "$ID: skipped (--bare needs ANTHROPIC_API_KEY, paid API)" >&2; continue; fi
  W="$OUT/work/$ID"; rm -rf "$W"; mkdir -p "$W"
  cp -R "$CORPUS/$S/." "$W/"; rm -f "$W/answer-key.json"
  if [ -n "$OVL" ] && [ "$OVL" != "-" ]; then cp -R "$ARMS_DIR/$OVL/." "$W/"; fi
  (cd "$W" && git init -q && git add -A && git -c user.name=bench -c user.email=bench@local commit -qm base) >/dev/null 2>&1
  FILE=$(jq -r .file "$CORPUS/$S/answer-key.json")
  PROMPT="${PROMPT_T//\{file\}/$FILE}"
  T0=$(date +%s%3N)
  # shellcheck disable=SC2086
  (cd "$W" && timeout "$TIMEOUT" "$CLAUDE_BIN" -p "$PROMPT" --output-format json --model "$MODEL" \
     --max-turns "$TURNS" --max-budget-usd "$USD" --no-session-persistence --permission-mode acceptEdits $FLAGS) \
     > "$OUT/raw/$ID.json" 2> "$OUT/raw/$ID.err" < /dev/null
  RC=$?; T1=$(date +%s%3N)
  J="$OUT/raw/$ID.json"
  COST=$(jq -r '.total_cost_usd // empty' "$J" 2>/dev/null); SID=$(jq -r '.session_id // empty' "$J" 2>/dev/null)
  DUR=$(jq -r '.duration_ms // empty' "$J" 2>/dev/null); TRN=$(jq -r '.num_turns // empty' "$J" 2>/dev/null)
  python3 "$KIT/grade-result.py" --dir "$W" --answer-key "$CORPUS/$S/answer-key.json" --out "$OUT/results.csv" \
    --meta run_id="$ID" arm="$NAME" script="$S" rep="$R" exit="$RC" cost_usd="$COST" duration_ms="$DUR" \
           turns="$TRN" wall_ms=$((T1 - T0)) session_id="$SID" > /dev/null
  echo "$ID exit=$RC cost=${COST:-?}" >&2
done < "$PLAN"
echo "done: $OUT/results.csv" >&2
