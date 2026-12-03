# Fonte 017 — Encontrar bugs de lógica sem oráculos gerais

- **URL:** https://www.anthropic.com/research/finding-logic-bugs
- **Acesso:** 2026-12-03 20:47 (America/Sao_Paulo)
- **Autor / site:** Artigo de pesquisa da Anthropic (“Finding logic bugs without general-purpose bug oracles”, 2 de dezembro de 2026). Frontier Red Team: Marius Fleischer, Alex Matrosov, Nicholas Carlini, Milad Nasr.
- **Tema:** claude-code
- **Status:** parcial

## Resumo

Bugs de lógica violam invariantes implícitas do programa e, em geral, não disparam os oráculos clássicos (crash, acesso inválido à memória). A pesquisa testa formas de usar LLMs para achá-los, num conjunto de 21 bugs históricos (SQLite, zstd, brotli, image-png) e depois em 0-days. O resultado principal é acionável no Claude Code: técnicas simples — revisão agêntica no harness padrão (Claude Code) e “provas” informais de correção em linguagem natural — superaram oráculos de LLM para fuzzing e execução simbólica. Na revisão agêntica, o Claude redescobriu 11 dos 21 bugs sem dicas; as técnicas complexas, zero no mesmo cenário “cego”. A recomendação dos autores: aplicar primeiro essas duas técnicas simples no próprio código, antes de investir em tooling especializado.

## O que foi lido

- O artigo completo em https://www.anthropic.com/research/finding-logic-bugs (introdução, métodos, as quatro técnicas, resultados, 0-days em Caliptra, macOS, compilador Rust e eBPF, conclusão e apêndice).

## Insights acionáveis

### Insight 1 — Revisão agêntica no Claude Code, com código e testes

- **Ação:** aponte o Claude Code ao repositório com a tarefa de identificar bugs de lógica (violações de invariantes, não só crashes ou segurança de memória). Dê acesso à fonte e a possibilidade de compilar e rodar entradas de teste. Peça que um achado venha com uma entrada concreta que dispare o comportamento incorreto (PoC). Se você já conhece invariantes ou propriedades que o código deveria cumprir, informe-as: no experimento “informado”, testar a hipótese foi a parte fácil (20–21 dos 21 bugs); o difícil, no cenário cego, é o modelo formar a hipótese só a partir do código. Modelos mais capazes foram melhores nisso; mesmo os recentes ainda se beneficiam de ajuda humana para gerar invariantes úteis.
- **Quando importa:** revisar código em que o “errado” não é um crash, e sim quebrar uma regra do domínio (TOCTOU, checagem de confiança, type safety, verificador).
- **Tipo de artefato:** skill
- **Destino de instalação:** usuario
- **Seção de origem:** “Agentic code review”, “Results”, “Conclusion”
- **Conferido na doc oficial:** o artigo é pesquisa da Anthropic, não uma página de produto; a skill não inventa comando ou flag do Claude Code que o artigo não cite.

### Insight 2 — Prova informal de correção como ferramenta para surfacer bugs

- **Ação:** peça ao agente uma prova de correção em linguagem natural (teoremas, definições, pressupostos, lemas) de uma invariante ou propriedade do alvo — no artigo, por exemplo, “provar que o Rust seguro é type-safe”. A prova não precisa ser formalmente correta nem livre de erro: serve para o agente expor bugs. Cada afirmação da qual a prova depende e que não dá para descarregar só com o código vira uma entrada concreta (PoC). No artigo, essa técnica teve desempenho semelhante à revisão agêntica e foi a usada nos achados do compilador Rust e do verificador eBPF.
- **Quando importa:** quando há uma propriedade clara para “provar” (type safety, soundness de um verificador) ou quando a revisão livre não chega nas invariantes.
- **Tipo de artefato:** skill
- **Destino de instalação:** usuario
- **Seção de origem:** “Informal correctness proofs”; 0-days do Rust e do eBPF
- **Conferido no artigo:** sim

## O que não entra neste lote

- Receita de fuzzing com asserts gerados por LLM, ou de execução simbólica com harness gerado por LLM: no cenário cego, rediscidiram zero dos 21; quando “acertaram” no cenário informado, foi o LLM achando o bug na revisão da fonte e forçando o caminho, não o motor especializado. A skill menciona o resultado e não ensina esses pipelines.
- Passo a passo dos CVEs e 0-days (Caliptra, macOS, Rust, eBPF): a nota registra que as técnicas acharam bugs reais já reportados/corrigidos; a skill não reproduz exploração.
- Prompts literais: o artigo descreve as tarefas, não publica um prompt canônico. A skill não inventa um.

## Artefatos gerados

- `claude/skills/encontrar-bugs-de-logica/SKILL.md` — destino: `usuario` (`~/.claude/skills/encontrar-bugs-de-logica/`).
- Espelho en-US: `en-us/claude/skills/hunt-logic-bugs/SKILL.md` (destination: `user`; `mirror-of: encontrar-bugs-de-logica`).

## Conflitos entre fontes

- Nenhum com as fontes 001–016. É um fluxo de revisão no Claude Code, distinto de Research no app (016), de hooks/deny (011–012) e da auto memory (013).
- Os números (11/21, etc.) são do experimento do artigo, com modelos e alvos específicos; não são uma garantia no seu repositório. Achados pedem conferência humana.

## Pendências

- **Teste no Claude Code ainda não feito.** Para fechar: num repositório de teste com uma invariante conhecida, pedir a revisão agêntica (e, se couber, a prova informal) e ver se o Claude tenta compilar/rodar entradas e apresenta um PoC conferível. Fonte permanece `parcial`.
