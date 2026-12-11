---
name: usar-batch
description: >
  Guia da skill embutida /batch: quando a mudança cabe em unidades
  independentes, como revisar o plano e o custo de rodar em paralelo com
  worktrees.
when_to_use: >
  Quando o usuário quer aplicar a mesma mudança em muitos arquivos ou
  módulos independentes de uma vez.
argument-hint: ""
metadata:
  destino: usuario
  fonte: "058"
  url: "https://code.claude.com/docs/en/commands"
  acesso: "2026-12-11"
---

# usar-batch

Fontes: [tabela de comandos](https://code.claude.com/docs/en/commands) e [worktrees](https://code.claude.com/docs/en/worktrees).

## O que faz

`/batch <instrução>` pesquisa a base, divide em **5 a 30 unidades independentes** e mostra o plano. Aprovado, lança um subagente em segundo plano por unidade, cada um numa worktree isolada; cada um implementa, roda testes e abre PR ou relata. Exige repositório git (ou hook `WorktreeCreate`); fora de git, v2.1.281+.

## Antes de aprovar o plano

1. As unidades são independentes? Arquivos que compartilham biblioteca ou estado não são.
2. Cada unidade tem como provar que funcionou (teste)?
3. O custo de N agentes em paralelo cabe na cota?

Exemplo: `/batch converta para SuiteScript 2.1 cada script de src/legado/, um por unidade, com teste Jest`.
