# Fonte 028 — Subagente de inventário de SuiteScripts antes da conversão (só ideia)

- **URL:** https://code.claude.com/docs/en/sub-agents
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** Documentação oficial de subagentes + pacote npm comunitário fairbooks-suitescript-inventory (só como ideia)
- **Tema:** claude-code
- **Status:** parcial

## Resumo

Antes de converter em lote, vale uma tabela com versão, tipo e chamadas 1.0 de cada arquivo. O pacote npm `fairbooks-suitescript-inventory` 0.2.0 faz algo assim, mas o repositório dele deu 404 e o autor é desconhecido: **não recomendo instalar**. Fica só a ideia, implementada como subagente barato (`haiku`, só leitura).

## O que foi lido

- [Subagentes](https://code.claude.com/docs/en/sub-agents).
- Metadados do pacote em [https://registry.npmjs.org/fairbooks-suitescript-inventory](https://registry.npmjs.org/fairbooks-suitescript-inventory) (0.2.0, MIT). O repositório GitHub indicado deu 404; npmjs.com deu 403.

## Insights acionáveis

### Insight 1 — inventário antes de converter

- **Ação:** rodar o subagente e colar a tabela no HANDOFF.md
- **Quando importa:** conversão de vários scripts
- **Tipo de artefato:** subagente
- **Destino de instalação:** usuario
- **Seção de origem:** Sub-agents
- **Conferido na doc oficial:** sim, formato; o pacote não foi lido nem auditado

## Artefatos gerados

- [`claude/agents/inventariar-suitescripts.md`](../claude/agents/inventariar-suitescripts.md) (usuario; só ideia)

## Conflitos

- **Pacote pronto × subagente próprio:** o pacote promete o inventário, mas é 0.x, sem repositório acessível. O subagente usa só Grep/Glob e não depende de código de terceiro.

## Pendências

Testar num projeto real. Se o repositório do pacote voltar, avaliar o código antes de qualquer uso.
