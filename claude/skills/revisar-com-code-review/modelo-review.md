<!--
Destino de instalação: projeto (./REVIEW.md na raiz, commitado na branch padrão do origin)
Fonte: 053 — https://code.claude.com/docs/en/code-review-local — acesso 2026-12-11 (America/Sao_Paulo). Não testado.
Exige Claude Code v2.1.333+; o /code-review lê o REVIEW.md da branch padrão do origin no último fetch.
-->

# Regras de revisão

- Correção antes de estilo: aponte bug de lógica, caso de borda e erro silencioso primeiro.
- SuiteScript: arquivo com `@NApiVersion 2.1` não pode ter `nlapi*`/`nlobj*`; `record.load` + `save` em laço é bug de governança.
- Toda mudança de comportamento precisa de teste ou de um passo de teste no sandbox descrito no PR.
- Não comente formatação que o lint já cobre.
