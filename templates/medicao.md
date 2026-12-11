# Medição — fonte NNN (modelo)

<!-- Fonte 066 (M11). Copie para medicao/resultados/AAAA-MM-DD-NNN-slug.md. -->

- **Fonte(s) / grupo:**
- **Data e hora:** AAAA-MM-DD HH:MM (America/Sao_Paulo)
- **Hipótese:** (uma frase: com X, a métrica Y melhora)
- **Métrica principal:** (ex.: `nlapi_residual`, `adherence`, `cost_usd`, Recall)
- **Braços:** A0 = … ; tratamento = … (pasta sobreposta, flags)
- **Linha de base usada:** `--bare` (API paga) | `--safe-mode` | cópia sem `.claude/` + `CLAUDE_CONFIG_DIR` limpo | incógnito (app)
- **Modelo e versão:** `--model …`; `claude --version` = …
- **N:** scripts × repetições = …
- **Custo da medição:** (US$ estimado ou % do plano)

## Resultado

Cole a tabela do `relatorio.py` (ou Recall/Noise do `/eval-builder`, ou a rubrica do app). Link para o CSV bruto.

## Veredito

`ajuda` | `neutro` | `piora` | `inconclusivo` | `não mensurável` — uma frase de justificativa. O veredito sugerido pelo relatório é só ponto de partida.

## Ameaças à validade

(versão mudou no meio? cache? memória ligada? corpus pequeno?)
