#!/bin/bash
# Destino de instalação: projeto (./.claude/hooks/bloquear-deploy-suitecloud.sh, com o
# bloco de bloco-bloquear-deploy-suitecloud.json mesclado em .claude/settings.json).
# Fonte 024. Padrão da fonte 011: lê o JSON de stdin com jq e sai 2 com o motivo
# no stderr. PreToolUse em Bash: bloqueia `suitecloud project:deploy` (exceto
# --dryrun), `file:upload` e `account:setup` / `account:setup:ci`. Quem faz deploy
# e configura conta é uma pessoa. Limite: casa só o texto do comando; um script
# que o agente escreve e roda (inclusive scripts do package.json) escapa.
# Fonte 066 (M7): se lib-registrar-bloqueio.sh estiver ao lado, cada bloqueio vira
# uma linha em .claude/medicao/bloqueios.tsv. Sem a biblioteca, nada muda.
LIB_BLOQUEIO="$(dirname "$0")/lib-registrar-bloqueio.sh"
# shellcheck source=/dev/null
[ -f "$LIB_BLOQUEIO" ] && . "$LIB_BLOQUEIO"
command -v registrar_bloqueio >/dev/null 2>&1 || registrar_bloqueio() { :; }
if ! command -v jq >/dev/null 2>&1; then
  echo "Blocked: este hook requer jq (instale jq e tente de novo)." >&2
  registrar_bloqueio "bloquear-deploy-suitecloud" "jq ausente"
  exit 2
fi
CMD=$(jq -r '.tool_input.command // empty')
[ -z "$CMD" ] && exit 0
if printf '%s' "$CMD" | grep -Eq '(file:upload|account:setup)'; then
  echo "Blocked: upload de arquivo e configuração de conta SuiteCloud são feitos por uma pessoa, não pelo agente." >&2
  registrar_bloqueio "bloquear-deploy-suitecloud" "upload/setup: $CMD"
  exit 2
fi
if printf '%s' "$CMD" | grep -Eq 'project:deploy' && ! printf '%s' "$CMD" | grep -Eq -- '--dryrun'; then
  echo "Blocked: deploy SuiteCloud é feito por uma pessoa. Para conferir sem aplicar, use project:deploy --dryrun." >&2
  registrar_bloqueio "bloquear-deploy-suitecloud" "deploy: $CMD"
  exit 2
fi
exit 0
