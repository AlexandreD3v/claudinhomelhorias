---
name: medir-melhoria
description: >
  Guia para medir se uma melhoria do pacote claudinhomelhorias funciona:
  escolhe a métrica por grupo de fontes, usa sinais rápidos (/usage,
  /context, logs dos hooks) e, quando vale, o benchmark A/B do kit 066,
  e registra o veredito na seção Medição da fonte.
when_to_use: >
  Quando o usuário pergunta se uma skill, hook, regra ou instrução está
  ajudando, quer comparar com e sem uma melhoria, ou vai fechar uma fonte
  como publicada.
argument-hint: "[fonte ou grupo]"
metadata:
  destino: usuario
  fonte: "066"
  url: "https://code.claude.com/docs/en/monitoring-usage"
  acesso: "2026-12-11"
---

# medir-melhoria

Kit: `medicao/` do repositório claudinhomelhorias (README com o método). Nada aqui roda sozinho: proponha e peça confirmação antes de qualquer execução que gaste cota.

## 1. Hipótese e métrica

Pergunte qual fonte ou grupo, e escreva a hipótese numa frase ("com X, o nlapi residual cai"). Métrica principal por grupo:

| Grupo (fontes) | Métrica principal | De onde vem |
| --- | --- | --- |
| Guardas (011, 022, 024, 032) | bloqueios × violações que escaparam | `.claude/medicao/bloqueios.tsv` (M7) e avaliador (M3) |
| Instruções e memória (013, 036, 037, 038, 052) | aderência às regras-canário; retenção após compactação | avaliador (M3); `eventos.jsonl` (M5); log da 038 |
| Custo e contexto (001, 002, 004, 007, 008, 019, 062, 064) | custo e tokens por tarefa; % de contexto; compactações | JSON do `claude -p`; foto da status line (M6); OTel (M8) |
| Qualidade SuiteScript (021, 026–031, 040, 042–045) | nlapi residual; testes; ESLint | avaliador (M3) |
| Revisão (017, 027, 035, 053) | Recall e Noise | `/eval-builder` (M14) |
| App (003, 014, 023, 041, 044) | rubrica + avaliador | guia do app (M12) |
| Só guia ou ideia (028, 030, 043, 063) | — | registrar `não mensurável` |

## 2. Sinal rápido (sem benchmark)

`/usage` (custo da sessão e cache), `/context`, `/skill-doctor` (custo e uso por skill), e os logs locais (M5, M6, M7, 038). Bom para ver se algo carregou e quanto pesa; não prova efeito.

## 3. Benchmark A/B (quando a decisão importa)

1. Monte um braço: pasta com o `.claude/` ou o `CLAUDE.md` da melhoria (exemplo: `corpus/bracos/A2-canarios/`).
2. Piloto: `medicao/rodar-benchmark.sh -c medicao/corpus -a <bracos> -o <saida> -n 3`. Antes, diga ao usuário: cada execução é uma sessão (gasta cota); `--bare` usa API paga; use `CLAUDE_CONFIG_DIR` limpo.
3. Relatório: `python3 medicao/relatorio.py <saida>/resultados.csv --baseline A0 --primary <métrica>`.
4. Se o piloto for estável, rode com N ≥ 5.

## 4. Registrar

Preencha `templates/medicao.md` em `medicao/resultados/`, a seção "Medição" da nota da fonte e a coluna `Medição` do índice (`ajuda`, `neutro`, `piora`, `inconclusivo` ou `não mensurável`). Não escreva `publicado` sem push, teste e medição.

## Cuidados

Custo do Claude Code é estimativa a preço de tabela. `/insights` e `/eval-builder` gastam cota. Com N pequeno, relate mediana e vitórias por script; nada de p-valor.
