# Fonte 027 — Subagente revisor de governança SuiteScript (somente leitura)

- **URL:** https://code.claude.com/docs/en/sub-agents
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** Documentação oficial de subagentes do Claude Code + Florencia Meilán (PM da Oracle NetSuite, post no LinkedIn)
- **Tema:** claude-code
- **Status:** parcial

## Resumo

A doc de subagentes recomenda uma tarefa por subagente, com ferramentas restritas e contexto isolado. Florencia Meilán, PM da Oracle NetSuite, relatou usar subagentes revisores no fluxo de SuiteScript. Aqui vira o subagente `revisor-governanca`, só com `Read, Grep, Glob`, que devolve uma tabela de riscos de unidades sem tocar no código.

## O que foi lido

- [Subagentes](https://code.claude.com/docs/en/sub-agents): campos `tools`, `model`; contexto isolado; a `description` decide a delegação.
- [Post de Florencia Meilán](https://www.linkedin.com/posts/florencia-meil%C3%A1n-65b74512_claudecode-ai-netsuitedev-activity-7424098385919401984-Bk4E) (2 fev 2026; lido por busca, página do LinkedIn): subagentes para revisão e um arquivo de lições.

## Insights acionáveis

### Insight 1 — revisor separado do autor

- **Ação:** delegar ao `revisor-governanca` depois de cada conversão
- **Quando importa:** scripts com laço, agendados ou Map/Reduce
- **Tipo de artefato:** subagente
- **Destino de instalação:** usuario
- **Seção de origem:** Sub-agents
- **Conferido na doc oficial:** sim, formato e campos; a prática vem do post

## Artefatos gerados

- [`claude/agents/revisor-governanca.md`](../claude/agents/revisor-governanca.md) (usuario)

## Conflitos

- **Revisão por modelo × teste com volume:** o Amit Kothari (fonte 026) mostra que governança só aparece com volume real. O subagente é triagem; o teste no sandbox decide.
- **Complementa a 018:** revisar sem confiar no auto-relato do autor; aqui o revisor nem pode editar.

## Pendências

Testar o subagente em uma conversão real e ajustar `model` se a revisão sair rasa.
