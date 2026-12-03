---
name: encontrar-bugs-de-logica
description: >
  Caça bugs de lógica no Claude Code com as duas técnicas simples do artigo
  de pesquisa da Anthropic: revisão agêntica (fonte + compilar/rodar entradas
  de teste, achado com PoC) e prova informal de correção em linguagem natural.
  Use ao revisar invariantes, type safety, checagens de confiança ou fluxo
  que pode estar certo no papel e errado na execução. Não substitui fuzzing
  especializado como primeiro passo.
when_to_use: >
  O usuário quer revisar o código em busca de bugs de lógica (não só crashes
  ou memória), pedir uma prova informal de uma invariante, ou pergunta se
  deve começar por fuzzing ou execução simbólica com LLM.
argument-hint: ""
metadata:
  destino: usuario
  fonte: "017"
  url: "https://www.anthropic.com/research/finding-logic-bugs"
  acesso: "2026-12-03"
---

# encontrar-bugs-de-logica

**Destino de instalação:** `usuario` (`~/.claude/skills/encontrar-bugs-de-logica/`).

Skill deste repositório (fonte 017), baseada no artigo [Finding logic bugs without general-purpose bug oracles](https://www.anthropic.com/research/finding-logic-bugs) (Anthropic, 2 de dezembro de 2026). Não há comando nativo do Claude Code com este nome: você descreve a tarefa na sessão.

## O que é um bug de lógica (no sentido do artigo)

É um comportamento em conflito com as regras implícitas de como o programa deveria funcionar (invariantes). Em geral **não** causa crash nem acesso inválido à memória, então sanitizers e oráculos genéricos não bastam. O “errado” depende do contexto do programa.

## Por onde começar

O artigo compara quatro abordagens e recomenda **começar pelo simples**, no próprio código, antes de tooling especializado:

1. **Revisão agêntica no Claude Code** (harness padrão).
2. **Prova informal de correção** em linguagem natural.

No conjunto de 21 bugs históricos, a revisão agêntica redescobriu 11 sem dicas; oráculos de LLM para fuzzing e execução simbólica, zero no mesmo cenário cego. Quando as técnicas complexas “acertaram” com invariantes dadas, foi o LLM achando o bug na revisão da fonte, não o fuzzer ou o solver. Não comece por esses pipelines.

Os números são do experimento do artigo (modelos e alvos específicos), não uma garantia no seu repositório.

## Revisão agêntica

No Claude Code, com o repositório aberto:

- Peça para identificar **bugs de lógica** (violações de invariantes), não só problemas de memória ou crashes.
- Deixe o agente com acesso à fonte e capacidade de **compilar e rodar entradas de teste**.
- Peça que cada achado venha com uma **entrada concreta** que dispare o comportamento incorreto (PoC), para você poder conferir.

Se você já conhece invariantes ou propriedades que o código deveria cumprir, informe-as na tarefa. No experimento, com a invariante dada, testar a hipótese foi a parte fácil (20–21 dos 21); o difícil é o modelo formar a hipótese só a partir do código. Modelos mais capazes foram melhores nisso; o próprio artigo diz que mesmo os recentes ainda se beneficiam de ajuda humana para gerar invariantes úteis.

## Prova informal de correção

Peça uma prova em linguagem natural — teoremas, definições, pressupostos, lemas — de uma invariante ou propriedade do alvo. Exemplo do artigo: “provar que o Rust seguro é type-safe”.

A prova **não** precisa ser formalmente correta nem livre de erro. É uma ferramenta para o agente expor bugs. Cada afirmação da qual a prova depende e que não dá para descarregar só com o código deve virar uma **entrada concreta** (PoC) para conferência.

No artigo, essa técnica teve desempenho semelhante à revisão agêntica e foi a usada nos achados do compilador Rust e do verificador eBPF.

## Limites

- Achados pedem **conferência humana** (reproduzir o PoC, ver se a invariante de fato vale).
- Isto não é um sanitizer nem um oráculo automático.
- O artigo não publica um prompt canônico; não invente um “comando oficial”.
- Não use esta skill para montar exploração de software de terceiros; o artigo recomenda o fluxo a **defensores, no próprio código**.
