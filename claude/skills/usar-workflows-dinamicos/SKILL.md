---
name: usar-workflows-dinamicos
description: >
  Guia de dynamic workflows: quando usar, aprovação do plano, acompanhamento
  em /workflows, verificadores, salvar como comando e custo.
when_to_use: >
  Quando a tarefa é uma auditoria ou migração em lote grande e o usuário
  aceita o custo de muitos agentes.
argument-hint: ""
metadata:
  destino: usuario
  fonte: "057"
  url: "https://code.claude.com/docs/en/workflows"
  acesso: "2026-12-11"
---

# usar-workflows-dinamicos

Fonte: [Dynamic workflows](https://code.claude.com/docs/en/workflows).

- Disponível em planos pagos (e API, Bedrock, Agent Platform, Foundry). No Pro, ligue na linha Dynamic workflows do `/config`.
- O Claude escreve o script; você aprova o plano antes de rodar.
- Roda em segundo plano; `/workflows` abre o progresso (tecla `p` pausa, `s` salva o script como comando).
- Agentes verificadores conferem as conclusões; o que não deu para checar sai como **não verificado**.

## Antes de rodar

1. Pilote num subconjunto pequeno.
2. Defina orçamento; workflows grandes avisam.
3. Prefira `/batch` (fonte 058) quando as unidades são independentes e cada uma precisa de worktree e PR.
