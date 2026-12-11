---
name: medir-custo-de-skills
description: >
  Guia para medir o custo de contexto e o uso das skills (/skill-doctor),
  relatório de uso (/insights) e estatísticas (/stats), para decidir o que
  desligar.
when_to_use: >
  Quando o usuário tem muitas skills instaladas, quer saber o que pesa no
  contexto, ou pergunta por /skill-doctor ou /insights.
argument-hint: ""
metadata:
  destino: usuario
  fonte: "061"
  url: "https://code.claude.com/docs/en/commands"
  acesso: "2026-12-11"
---

# medir-custo-de-skills

Fonte: [tabela de comandos](https://code.claude.com/docs/en/commands) (**leitura parcial**).

| Comando | Mostra | Requisito |
| --- | --- | --- |
| `/skill-doctor` | custo em contexto e frequência de uso de cada skill | v2.1.252+ e busca de feature flags |
| `/insights` | relatório HTML das sessões recentes nesta máquina | não existe em sessões na nuvem |
| `/stats` | aba Stats do `/usage` | — |

Plugin `session-report` (marketplace oficial): só a descrição foi lida; o README deu 404. Não recomende instalar sem ler.

## Como decidir

1. Rode `/skill-doctor` com o pacote completo.
2. Skill cara e pouco usada: desligue ou troque por `disable-model-invocation: true`.
3. Repita depois de instalar fontes novas.
