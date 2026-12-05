<!--
Destino de instalação: projeto (./CLAUDE.md na raiz do projeto NetSuite/SDF)
Fonte: 022 — https://code.claude.com/docs/en/best-practices — acesso 2026-12-05 (America/Sao_Paulo)
Conteúdo do processo: fonte 021 (Oracle Help Center). Não testado no Claude Code.
Quando usar: um repositório onde você converte SuiteScript para 2.1. Cole o bloco abaixo no CLAUDE.md. Ele é curto de propósito
(a doc pede CLAUDE.md abaixo de ~200 linhas) e aponta para a regra e o hook em vez de repetir. Comentários HTML de bloco como
este são removidos antes de o conteúdo chegar ao Claude.
-->

## Conversão SuiteScript

- Alvo sempre SuiteScript 2.1. Nunca deixe `nlapi*`/`nlobj*` num arquivo 2.1.
- Ordem: estrutura (JSDoc, `define`, retorno) → chamadas pelo mapa oficial → APIs sem mapeamento → registro de script → validação → teste em sandbox.
- Mapa oficial 1.0 → 2.x: https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/chapter_4752722762.html (não é 1:1).
- Convenções por arquivo: `.claude/rules/regras-suitescript-21.md`. Bloqueio de 1.0 em 2.1: hook `bloquear-nlapi-em-21`.
- Não invente IDs de registro ou campo; confira no sandbox ou na skill de referência da Oracle.
- Nunca altere produção; só sandbox. Conversão sem erro não é teste funcional.
- Progresso do lote em `HANDOFF.md` (scripts convertidos, pendentes, riscos).
