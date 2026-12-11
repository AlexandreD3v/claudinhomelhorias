# Fonte 045 — Esqueletos SuiteScript 2.1 por tipo de script, com tags e entry points válidos

- **URL:** https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/chapter_4387172495.html
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** Oracle NetSuite Help Center (Script Types, tags JSDoc, validação de entry point)
- **Tema:** claude-code
- **Status:** parcial

## Resumo

As páginas da Oracle listam os tipos de script, as tags JSDoc obrigatórias e a validação de entry point no upload. A skill traz esqueletos mínimos escritos aqui (não copiados da Oracle) de User Event, Scheduled, Map/Reduce e RESTlet, e aponta para as páginas nos demais tipos.

## O que foi lido

- [Script Types](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/chapter_4387172495.html).
- [Tags JSDoc](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/bridgehead_4387808822.html): `@NApiVersion`, `@NScriptType` obrigatórias.
- [Validação de entry point](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_4527904430.html): o upload exige ao menos um entry point válido.

## Insights acionáveis

### Insight 1 — partir de um esqueleto válido

- **Ação:** usar a skill ao criar ou converter um script
- **Quando importa:** todo script novo ou convertido
- **Tipo de artefato:** skill
- **Destino de instalação:** usuario
- **Seção de origem:** Oracle (três páginas)
- **Conferido na doc oficial:** sim; os esqueletos foram escritos aqui e não executados

## Artefatos gerados

- [`claude/skills/modelos-suitescript-21/SKILL.md`](../claude/skills/modelos-suitescript-21/SKILL.md) (usuario)

## Conflitos

- **Skill × lint:** o `eslint-plugin-suitescript` (fonte 029) também valida entry points; escolha um como referência e, em divergência, vale a doc da Oracle.

## Pendências

Fazer upload dos esqueletos num sandbox para confirmar que passam na validação.
