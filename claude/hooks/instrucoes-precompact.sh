#!/bin/bash
# Destino de instalação: projeto (./.claude/hooks/instrucoes-precompact.sh, com o
# bloco de bloco-memoria-de-sessao.json mesclado em .claude/settings.json).
# Fonte 036. PreCompact: o stdout vira instruções para o resumo da compactação
# (doc oficial; limite de 10.000 caracteres). Usa .claude/instrucoes-compactacao.md
# se existir; senão, imprime instruções padrão. Sai 0 (não bloqueia a compactação).
ROOT="${CLAUDE_PROJECT_DIR:-.}"
ARQ="$ROOT/.claude/instrucoes-compactacao.md"
if [ -f "$ARQ" ]; then head -c 9000 "$ARQ"; exit 0; fi
cat << 'TXT'
Ao resumir, preserve: o objetivo da tarefa; arquivos alterados e o estado de cada um; decisões tomadas e o motivo; regras do projeto que foram violadas e corrigidas; testes e comandos de verificação e seus resultados; pendências em ordem. Descarte saídas longas de ferramentas já resumidas.
TXT
exit 0
