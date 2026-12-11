# Kit de medição (fonte 066)

**Destino de instalação:** `repo`. Esta pasta não é lida pelo Claude Code: copie o corpus e os scripts para um repositório de teste. Fonte: [`fontes/066-kit-medicao.md`](../fontes/066-kit-medicao.md). Status: parcial (nada rodou contra o Claude Code real). Espelho en-US: [`en-us/measurement/`](../en-us/measurement/README.md).

## Método em 6 passos

1. **Corpus fixo** (M1): mesmos scripts SuiteScript 1.0, mesmo prompt.
2. **Braços:** A0 sem melhorias (`--bare` com API key paga, ou `--safe-mode` com a assinatura), um grupo de melhorias por vez, e tudo ligado.
3. **Execução** (M2): `claude -p` com modelo, `--max-turns` e `--max-budget-usd` fixos; ordem aleatória; piloto com 3 repetições antes de fixar o N (≥ 5).
4. **Avaliação** (M3) nos arquivos finais: `nlapi` residual, `@NApiVersion 2.1`, `@NScriptType`, regras-canário, testes.
5. **Sinais** (M5–M8): compactações, bloqueios, custo, contexto.
6. **Relatório e registro** (M4, M11, M13): mediana e faixa por braço, vitórias por script; veredito na nota da fonte e na coluna `Medição`.

Sem p-valor com N pequeno. Custo é estimativa a preço de tabela.

## Artefatos

| # | O que é | Caminho |
| --- | --- | --- |
| M1 | corpus de 8 scripts SuiteScript 1.0 com gabarito | `medicao/corpus/` |
| M2 | harness A/B (`rodar-benchmark.sh`) | `medicao/rodar-benchmark.sh` |
| M3 | avaliador objetivo (`avaliar-resultado.py`) | `medicao/avaliar-resultado.py` |
| M4 | relatório (`relatorio.py`) | `medicao/relatorio.py` |
| M5 | hook de sinais (`registrar-sinais.sh`) | `claude/hooks/registrar-sinais.sh` |
| M6 | status line com snapshot | `claude/statusline/linha-status-medicao.sh` |
| M7 | log de bloqueios (biblioteca + hooks 011/022/024/032) | `claude/hooks/lib-registrar-bloqueio.sh` |
| M8 | receita de OTel local (inativa) | `claude/settings/telemetria-local.exemplo.json, medicao/otel/` |
| M9 | coletor de transcritos (só conferência) | `medicao/coletar-transcritos.py` |
| M10 | skill `medir-melhoria` | `claude/skills/medir-melhoria/` |
| M11 | modelo de medição e pasta de resultados | `templates/medicao.md, medicao/resultados/` |
| M12 | guia de medição no app Claude | `claude-app/guias/medir-melhorias-no-app.md` |
| M13 | coluna `Medição` no índice e critério no PROCESSO | `fontes/INDICE.md, PROCESSO.md` |
| M14 | eval do `/code-review` com `/eval-builder` | `medicao/eval-builder.md` |
