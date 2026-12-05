---
paths:
  - "**/FileCabinet/SuiteScripts/**/*.js"
  - "**/FileCabinet/SuiteScripts/**/*.ts"
---

<!--
Destino de instalação: projeto
  Valores: projeto = .claude/rules/  |  usuario = ~/.claude/rules/
  O único campo de frontmatter que o Claude Code lê numa regra é `paths`. Ajuste os globs ao layout do seu projeto SDF.
Fonte: 022 — https://code.claude.com/docs/en/memory — acesso 2026-12-05 (America/Sao_Paulo)
Conteúdo: fonte 021 — https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_160098641577.html
Não testado no Claude Code.
-->

- Alvo é sempre SuiteScript 2.1: `@NApiVersion 2.1` e `@NScriptType` do mesmo tipo do script original. Não use 2.0 nem 2.x em código novo ou convertido.
- Script 2.1 não chama API 1.0: nenhum `nlapi*` nem `nlobj*`. Cada troca sai do mapa oficial 1.0 → 2.x, não de memória; o mapa não é 1:1.
- Módulos `N/` entram por `define`; os pontos de entrada saem no objeto de retorno. Parâmetros de API 2.x vão num objeto de opções.
- Subregistro é salvo com o registro pai. Data e hora passam por `N/format`.
- Não invente IDs de registro, campo ou sublista: confira na skill `netsuite-suitescript-records-reference` ou no sandbox.
- Preserve IDs de script, comportamento de deployment, módulos próprios e lógica.
- Script de servidor em 2.0/2.x: antes de trocar a anotação, teste as preferências de execução 2.1 da conta em sandbox.
- Ao converter, troque a anotação para 2.1 por último (o hook `bloquear-nlapi-em-21` bloqueia 2.1 com `nlapi*` restante).
