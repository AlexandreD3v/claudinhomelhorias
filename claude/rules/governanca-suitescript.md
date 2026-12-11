---
paths:
  - "**/FileCabinet/SuiteScripts/**/*.js"
  - "**/FileCabinet/SuiteScripts/**/*.ts"
---

<!--
Destino de instalação: projeto
  Valores: projeto = .claude/rules/  |  usuario = ~/.claude/rules/
  O único campo de frontmatter que o Claude Code lê numa regra é `paths`. Ajuste os globs ao layout do seu projeto SDF.
Fonte: 026 — https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_N3351480.html ; https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_157072844224.html ; https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_4460387617.html — acesso 2026-12-11 (America/Sao_Paulo)
-->

# Governança SuiteScript

- Antes de escrever, diga o tipo de script e o limite de unidades dele; custeie com a tabela oficial, não de memória (skill `revisar-governanca-suitescript`).
- Sem `record.load` + `save` dentro de laço; para poucos campos, `record.submitFields`.
- Volume grande ou desconhecido vai para Map/Reduce. 2.1 não tem yield/recovery point.
- Processamento longo confere `getRemainingUsage()` antes do limite.
- Log level ERROR/EMERGENCY em produção; filtre o contexto de execução em User Event.
