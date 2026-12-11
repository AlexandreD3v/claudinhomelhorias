# Fonte 039 — Subagente revisor de conversão que aprende entre sessões (memory: project)

- **URL:** https://code.claude.com/docs/en/sub-agents
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** Documentação oficial de subagentes do Claude Code (campo memory)
- **Tema:** claude-code
- **Status:** parcial

## Resumo

O campo `memory` dá ao subagente um diretório persistente; `project` (recomendado pela doc) grava em `.claude/agent-memory/<nome>/` e pode ir para o git. O revisor de conversão lê a memória antes e anota padrões novos depois. A doc avisa: com memory ligado, o subagente ganha Read, Write e Edit, que valem fora do diretório de memória.

## O que foi lido

- [Subagentes › memória persistente](https://code.claude.com/docs/en/sub-agents): escopos `user`, `project`, `local`; primeiras 200 linhas ou 25 KB do `MEMORY.md`; Read/Write/Edit acrescentados; sem auto memory, sem efeito.

## Insights acionáveis

### Insight 1 — revisor que acumula padrões da base

- **Ação:** instalar o subagente e versionar `.claude/agent-memory/`
- **Quando importa:** conversões longas, em várias sessões
- **Tipo de artefato:** subagente
- **Destino de instalação:** usuario (agente); projeto (memória)
- **Seção de origem:** Sub-agents › Enable persistent memory
- **Conferido na doc oficial:** sim

## Artefatos gerados

- [`claude/agents/revisor-conversao-memoria.md`](../claude/agents/revisor-conversao-memoria.md) (usuario)

## Conflitos

- **Memória × somente leitura:** o revisor da 027 é só leitura; com `memory`, a doc acrescenta Write e Edit, que valem fora do diretório de memória. Tirar com `disallowedTools` cortaria também a escrita na memória. A instrução "só escreva na memória" é instrução, não garantia.
- **Auto memory desligada:** sem ela o campo não faz nada (fonte 013).
- **Memória × regra:** o subagente decide o que anotar; regra fixa vai para `rules/` ou hook (fonte 022).

## Pendências

Testar se o subagente respeita "só escreva na memória"; se não, usar o revisor da 027 e anotar à mão.
