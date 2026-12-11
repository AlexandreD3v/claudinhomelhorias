---
name: modernizar-com-prova
description: >
  Guia do plugin oficial code-modernization aplicado à conversão SuiteScript
  1.0 para 2.1: brief aprovado, verificação com prova executável, legado
  intocado.
when_to_use: >
  Quando o usuário quer converter um módulo grande com etapas, aprovação e
  prova de equivalência, ou pergunta pelo plugin code-modernization.
argument-hint: ""
metadata:
  destino: usuario
  fonte: "042"
  url: "https://github.com/anthropics/claude-plugins-official/tree/main/plugins/code-modernization"
  acesso: "2026-12-11"
---

# modernizar-com-prova

Guia de uso do plugin oficial [`code-modernization`](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/code-modernization) aplicado à conversão SuiteScript 1.0 → 2.1. O plugin não é copiado aqui.

## Instalar

`/plugin install code-modernization@claude-plugins-official` e rode `/code-modernization:modernize`.

## Fluxo (README do plugin)

`modernize-preflight` → `assess` → `map` → `extract-rules` → `review` → `brief` (**você aprova**) → `uplift`/`transform`/`reimagine` → `verify` (prova de equivalência) → `harden`. Os artefatos vão para `analysis/<nome>/`; "nada edita o código legado".

## Como usar na conversão

1. Comece com **um módulo-piloto** (o README avisa que alguns passos disparam muitos agentes).
2. No `brief`, exija o alvo 2.1 e cite a skill `netsuite-suitescript-upgrade` da Oracle (fonte 020) para o mapa de APIs; o plugin é genérico e não conhece `nlapi*` → `N/*`.
3. No `verify`, a "prova" precisa ser executável: testes Jest com os stubs oficiais (fonte 031) ou execução no sandbox.
4. Revise o `analysis/` antes de aceitar a transformação.

## Limites

- Custo: muitos agentes em base grande.
- Não substitui teste em sandbox.
