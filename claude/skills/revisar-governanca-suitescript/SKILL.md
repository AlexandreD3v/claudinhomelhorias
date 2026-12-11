---
name: revisar-governanca-suitescript
description: >
  Checklist de governança (usage units) para SuiteScript 2.1: limite por
  tipo de script, custo por método pela tabela oficial, laços com load/save,
  Map/Reduce, tempos-alvo.
when_to_use: >
  Ao escrever, converter ou revisar SuiteScript 2.1, ou quando o pedido
  envolve volume, laço sobre registros ou agendamento.
argument-hint: "[arquivo]"
metadata:
  destino: usuario
  fonte: "026"
  url: "https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_N3351480.html"
  acesso: "2026-12-11"
---

# revisar-governanca-suitescript

Custeie antes de escrever. Use ao gerar, converter ou revisar SuiteScript 2.1. **Não cite unidades de memória:** consulte as tabelas oficiais da Oracle, que mudam por tipo de registro.

## Tabelas oficiais (abrir antes de afirmar números)

- Limites por tipo de script: [SuiteScript Governance and Limits](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_N3351480.html).
- Custo por método: [API Governance](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_157072844224.html) (o custo de `record.load`/`save`/`delete` muda entre registro de transação, de entidade e customizado).
- Boas práticas: [SuiteScript Performance](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_4460387617.html).

## Checklist

1. Diga o tipo de script e o limite de unidades dele (tabela de limites) antes de escrever o código.
2. Procure `record.load` + `save` dentro de laço. Para mudar poucos campos de corpo, prefira `record.submitFields` (custo próprio na tabela de API).
3. Volume grande ou desconhecido: Map/Reduce. SuiteScript 2.1 não tem `yield`/recovery point no agendado; não tente reproduzir o padrão 1.0.
4. Buscas: uma consulta combinada em vez de uma por registro (ver regra `consultas-suitescript`, fonte 040).
5. Em processamento longo, confira `runtime.getCurrentScript().getRemainingUsage()` e pare ou reagende antes do limite.
6. Tempos-alvo da Oracle: User Event abaixo de 5 s, Suitelet/Portlet abaixo de 10 s, agendado abaixo de 5 min.
7. Log level ERROR/EMERGENCY em produção; "executar como Administrador" só quando necessário; filtre o contexto de execução no User Event.
8. No `afterSubmit`, evite salvar o mesmo registro várias vezes; no `beforeSubmit`, não faça load/submit do registro atual.

## Saída

Uma tabela `trecho | operação | unidades (fonte: tabela X) | risco | correção`, e o total estimado por execução com a ressalva de que só teste com volume real no sandbox confirma.
