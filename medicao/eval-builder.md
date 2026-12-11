# Eval do `/code-review` com `/eval-builder` (fonte 066, M14)

**Destino de instalação:** `projeto` — rode no repositório real de conversão (não neste). O conjunto de teste que o comando cria fica em `.claude/code-review/eval/` e pode ser versionado. Fonte oficial: [Eval builder](https://code.claude.com/docs/en/eval-builder). Complementa a fonte 053 (skill `revisar-com-code-review` e `modelo-review.md`). Status: parcial, não testado.

## O que mede

Quantos bugs antigos do seu histórico o `/code-review` pega (**Recall**, ex.: `3 of 4 findings caught`) e quantos comentários ele faz em PR saudável (**Noise**). Mede a **revisão**, não a conversão: use para o grupo "revisão" (fontes 017, 027, 035, 053) e para afinar o `REVIEW.md`.

## Requisitos (da doc)

- Beta público; Claude Code v2.1.346 ou mais novo.
- **Assinatura Claude** — não funciona com API key (`ANTHROPIC_API_KEY`).
- **Telemetria ligada:** `DISABLE_TELEMETRY`, `CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC` e outras opções desligam o comando.
- Clone completo de um repositório cujo histórico tenha correções de bug ou reverts.
- Para evals de code review, um modelo de sessão diferente do Claude Opus 5 (a doc cita Claude Opus 5.5).
- **Gasta cota:** montar o conjunto e rodar o eval contam no uso; antes de cada rodada o Claude mostra o número de revisões e o limite de custo, e o total pode passar desse limite. Por padrão, cada PR é revisado três vezes.

## Passos para a conversão SuiteScript

1. No repositório de conversão, `/eval-builder`. Diga onde ficam os incidentes ou deixe usar só o histórico do Git.
2. Bons candidatos: PRs de conversão que depois precisaram de correção (chamada `nlapi*` esquecida, `@NScriptType` errado, laço que estourou governança, busca sem paginação).
3. Confira cada PR e a descrição do bug; salve em `.claude/code-review/eval/`.
4. Rode o eval **sem** `REVIEW.md` (linha de base) e anote Recall e Noise.
5. Acrescente ao `REVIEW.md` regras para os bugs perdidos (ponto de partida: `modelo-review.md` da fonte 053) e rode de novo.
6. Registre os dois resultados com o modelo [`templates/medicao.md`](../templates/medicao.md) em `medicao/resultados/` e preencha a seção "Medição" das fontes 053 (e 035, se usar a Action).

## Limites

Poucos PRs com bug dão números instáveis; repita a rodada. Não vale para organizações com HIPAA ligado (na assinatura).
