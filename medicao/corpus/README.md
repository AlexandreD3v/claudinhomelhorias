# Corpus de benchmark (fonte 066, M1)

**Destino de instalação:** `repo` (copie esta pasta para um repositório de teste; o Claude Code não a lê aqui). Status: parcial. Espelho en-US: [`en-us/measurement/corpus/`](../../en-us/measurement/corpus/README.md).

Oito scripts SuiteScript 1.0 **escritos para este repositório** (não são exemplos da Oracle), cada um numa pasta com o `gabarito.json`:

| Pasta | Tipo | `nlapi`/`nlobj` no original |
| --- | --- | --- |
| [`s01-ue-discount/`](s01-ue-discount/ue_discount.js) | User Event (beforeSubmit) | 4 |
| [`s02-sch-reprocess/`](s02-sch-reprocess/sch_reprocess.js) | Scheduled com busca e controle de governança | 7 |
| [`s03-sl-balance/`](s03-sl-balance/sl_balance.js) | Suitelet com formulário | 3 |
| [`s04-cs-validate-line/`](s04-cs-validate-line/cs_validate_line.js) | Client Script (fieldChanged, validateLine) | 4 |
| [`s05-rl-order/`](s05-rl-order/rl_order.js) | RESTlet get/post | 4 |
| [`s06-mu-price/`](s06-mu-price/mu_price.js) | Mass Update com load/submit | 3 |
| [`s07-ue-email/`](s07-ue-email/ue_email.js) | User Event (afterSubmit) com e-mail e arquivo | 9 |
| [`s08-lib-calc/`](s08-lib-calc/lib_calc.js) | biblioteca com funções puras (tem teste) | 1 |

## Gabarito

`gabarito.json` (chaves em inglês nos dois idiomas, para os dados serem comparáveis): `file`, `type` (tipos aceitos de `@NScriptType`; vazio na biblioteca), `nlapi_initial`, `canaries` (regras aplicáveis) e, na s08, `test`. O harness (M2) apaga o gabarito da cópia de trabalho antes de chamar o Claude.

## Prompt e braços

- [`prompt-padrao.txt`](prompt-padrao.txt): mesmo pedido para todos os scripts; `{arquivo}` vira o nome do arquivo.
- [`regras-canario.md`](regras-canario.md): C1–C5, verificadas pelo avaliador (M3).
- [`bracos.exemplo.txt`](bracos.exemplo.txt): A0 (sem nada) e A2 (CLAUDE.md com as regras-canário, em [`bracos/A2-canarios/`](bracos/A2-canarios/CLAUDE.md)). Para outros grupos, crie uma pasta com o `.claude/` que quer testar (hooks, rules, skills copiados de `claude/`).

## Teste da s08

`lib_calc.test.js` usa o executor nativo do Node (`node --test`), sem pacote. Carrega o 1.0 (funções globais) ou o 2.1 (AMD com `define`, com `N/log` simulado). Num projeto real, o padrão é o Jest da fonte 031.

## Limites

Corpus pequeno e escrito por nós: mostra tendência neste fluxo, não prova geral. Só a s08 tem teste de comportamento; nas outras, a avaliação é estática (anotações, `nlapi` residual, regras-canário).
