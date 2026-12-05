# Fonte 021 — processo oficial da Oracle para converter SuiteScript 1.0 em 2.1

- **URL:** https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_160098641577.html
- **Acesso:** 2026-12-05 20:01 (America/Sao_Paulo)
- **Autor / site:** Oracle NetSuite Help Center. Páginas lidas: [conversão de script 1.0 para 2.1](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_160098641577.html), [transição para 2.1](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_0908090519.html), [mapa de APIs 1.0 → 2.x](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/chapter_4752722762.html), [APIs 1.0 sem mapeamento](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_160098633600.html), [diferenças 1.0 × 2.x](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_160098615298.html), [exemplos de conversão](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_160098646281.html) e o fluxo da [skill de upgrade](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_0818030029.html).
- **Tema:** ambos
- **Status:** parcial

## Resumo

O processo oficial: primeiro a estrutura (bloco JSDoc com `@NApiVersion 2.1` e `@NScriptType`, `define` com os módulos `N/`, objeto de retorno com os pontos de entrada), depois as chamadas, pelo mapa de APIs. O mapa não é 1:1, e um script 2.1 **não pode** chamar APIs 1.0. Algumas APIs não têm equivalente (data/hora via `N/format`, `nlapiEncrypt` via `N/crypto` + `N/encode`, yield/recovery deixa de existir, `setLineItemValues` vira `Sublist.setSublistValue`, subregistros funcionam diferente e são salvos com o registro pai, importação CSV via `N/task`). Depois: enviar o arquivo, atualizar o registro de script (versão da API passa a 2.1, o tipo de script tem de bater), preservar IDs de script e comportamento de deployment, validar e testar em sandbox. Serve ao Claude Code (skill de checklist) e ao app Claude (o mesmo checklist como referência num projeto, fonte 023).

## O que foi lido

- As páginas acima. Da página da skill de upgrade, o fluxo (inventário, análise, conversão, validação, teste funcional em sandbox) e o checklist de validação (nenhum `@NApiVersion 1.0/2.0/2.x` restante, nenhum `nlapi*`/`nlobj*`, checagens de sintaxe e de projeto, roda em sandbox, logs sem erro 2.1).

## Insights acionáveis

### Insight 1 — Checklist de conversão 1.0 → 2.1 (C2)

- **Ação:** siga a ordem estrutura → chamadas → APIs sem mapeamento → registro de script → validação → sandbox. Consulte o mapa oficial a cada `nlapi*`/`nlobj*`, nunca traduza de memória; registre o que não tem equivalente.
- **Quando importa:** qualquer conversão, com ou sem o plugin da fonte 020.
- **Tipo de artefato:** skill
- **Destino de instalação:** `usuario`
- **Seção de origem:** páginas de conversão, mapa de APIs, sem mapeamento e diferenças.
- **Conferido na doc oficial:** sim (Oracle Help Center). Não testado num script real nesta sessão.

## Artefatos gerados

- `claude/skills/converter-suitescript-21/SKILL.md` — destino: `usuario`.
- Espelho en-US: `en-us/claude/skills/convert-suitescript-21/SKILL.md` (`mirror-of: converter-suitescript-21`).

## Conflitos

- **2.0 × 2.1.** Um lado: o alvo deste repositório e da skill da Oracle é sempre 2.1, inclusive para quem está em 2.0/2.x. Outro lado: a própria Oracle avisa que, em scripts de servidor 2.0/2.x, trocar a anotação muda o runtime; peça para testar as preferências de execução 2.1 da conta em sandbox antes. A skill não pula esse passo.
- **Mapa 1:1 × realidade.** O mapa ajuda, mas a Oracle diz que não é 1:1 e que há APIs sem equivalente; conversão mecânica sem revisão é risco.
- **Validação × produção.** Conversão sem erro não autoriza mudar produção; o teste funcional em sandbox é obrigatório.
- **Fonte 020:** complementar (o plugin automatiza; esta fonte é o processo que o plugin segue e que vale sem ele).

## Pendências

- Não testado num script real. Falta converter um script 1.0 de exemplo seguindo a skill e conferir o resultado com o `validate` da fonte 020 e em sandbox.
