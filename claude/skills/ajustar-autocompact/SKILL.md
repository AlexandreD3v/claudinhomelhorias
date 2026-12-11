---
name: ajustar-autocompact
description: >
  Guia da janela de auto-compactação: /autocompact, autoCompactWindow,
  --autocompact, variável de ambiente e autoCompactWindow de subagente, com
  o efeito em custo e atenção.
when_to_use: >
  Quando a sessão compacta cedo ou tarde demais, ou o usuário pergunta sobre
  /autocompact.
argument-hint: ""
metadata:
  destino: usuario
  fonte: "062"
  url: "https://code.claude.com/docs/en/model-config"
  acesso: "2026-12-11"
---

# ajustar-autocompact

Fontes: [Model config](https://code.claude.com/docs/en/model-config), [commands](https://code.claude.com/docs/en/commands), [sub-agents](https://code.claude.com/docs/en/sub-agents).

| Onde | Vale para | Exemplo |
| --- | --- | --- |
| `/autocompact` | modelo atual, sessão e próximas (salvo em `modelSettings`) | `/autocompact 500k`, `/autocompact auto` |
| `autoCompactWindow` no settings | todos os modelos | `"autoCompactWindow": 200000` |
| `--autocompact` | uma execução | `claude --autocompact 500k` |
| `CLAUDE_CODE_AUTO_COMPACT_WINDOW` | scripts e nuvem; vence os demais | `200000` |
| frontmatter do subagente | um subagente (v2.1.296+) | `autoCompactWindow: 150000` |

Formatos: número (`200000`), sufixo (`500k`, `1M`) ou 100–1000 em milhares. Mínimo 100K; o teto é a janela do modelo. Valor salvo por `/autocompact` vence `autoCompactWindow` no mesmo escopo.

Janela maior = mais detalhe, mais custo por turno e menos atenção a regras longas. Teste.
