---
name: onde-persistir-instrucoes
description: >
  Decide onde guardar uma instrução para o Claude Code seguir: CLAUDE.md,
  regra com paths em .claude/rules/, skill, hook (garantia), estilo de
  saída, auto memory ou HANDOFF.md, pela doc oficial (instrução não é
  garantia). Use quando o Claude esquece ou ignora uma regra, ou ao
  organizar instruções de um projeto, como conversão de SuiteScript 2.1.
when_to_use: >
  O usuário reclama que o Claude não segue uma instrução, quer persistir um
  processo entre sessões, ou pergunta se algo vai no CLAUDE.md, numa regra,
  numa skill ou num hook.
argument-hint: "[instrução a persistir]"
metadata:
  destino: usuario
  fonte: "022"
  url: "https://code.claude.com/docs/en/best-practices"
  acesso: "2026-12-05"
---

# onde-persistir-instrucoes

Regra da doc oficial: CLAUDE.md, regras, skills e estilo de saída são **contexto** (o Claude tende a seguir). Só o **hook** é garantia. Se você continua reforçando uma linha do CLAUDE.md, ela pertence a um hook.

## Decisão

| A instrução… | Vai para | Exemplo em SuiteScript 2.1 |
| --- | --- | --- |
| não pode falhar e dá para checar por texto ou comando | **hook** (`PreToolUse`/`PostToolUse`, saída 2 bloqueia; `onFailure: "block"`) | nenhum `nlapi*` num arquivo `@NApiVersion 2.1` (hook `bloquear-nlapi-em-21`) |
| vale só para certos arquivos | **regra** em `.claude/rules/` com `paths` (carrega quando o Claude mexe num arquivo que combina) | convenções 2.1 nos `.js` de `FileCabinet/SuiteScripts/` (`regras-suitescript-21.md`) |
| vale para o projeto todo, curta | **CLAUDE.md** (abaixo de ~200 linhas) | alvo 2.1, ordem do processo, onde está o mapa |
| é um procedimento usado às vezes | **skill** (só a descrição fica no contexto até ser usada) | `converter-suitescript-21`, `usar-plugin-suitecloud` |
| é o formato das respostas | **estilo de saída** (com `keep-coding-instructions: true` para não perder as instruções de código) | relatório de conversão (`relatorio-conversao-ss21`) |
| é estado de uma tarefa em andamento | **HANDOFF.md** (fonte 005) | scripts já convertidos, pendências |
| é algo que o Claude descobriu sozinho | **auto memory** (o Claude decide; carregam as primeiras 200 linhas / 25 KB) | não confie nela para regra obrigatória |

## Cuidados

- `@arquivo` dentro do CLAUDE.md carrega junto na abertura: não poupa contexto (fonte 004). Para carregar só quando preciso, use regra com `paths` ou skill.
- Hook só pega o que dá para checar mecanicamente; não sabe se a lógica convertida está certa. Combine com revisão e teste em sandbox.
- Conflito entre instruções: o Claude pode escolher qualquer uma. Deixe uma só fonte por regra e aponte para ela.
- Confira o que carregou com `/memory` e `/context`; os hooks com `/hooks`.

Fonte: 022 (doc oficial: best practices, memory, hooks, output styles). Não testado no Claude Code.
