# Fonte 026 — Governança (usage units) de SuiteScript: custear antes de escrever

- **URL:** https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_N3351480.html
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** Oracle NetSuite Help Center (limites, custo por API, desempenho) + Amit Kothari (análise comunitária)
- **Tema:** claude-code
- **Status:** parcial

## Resumo

As três páginas oficiais da Oracle dão o limite de unidades por tipo de script, o custo de cada método e as práticas de desempenho. O artigo do Amit Kothari mostra que o Claude escreve código que passa no teste pequeno e estoura a governança com volume, e recomenda pedir governança desde a primeira mensagem. Viram uma skill de checklist e uma regra curta com `paths`.

## O que foi lido

- [Limites](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_N3351480.html): agendado 10.000 unidades; User Event, Suitelet, client e mass update 1.000; Map/Reduce por invocação de etapa.
- [Custo por API](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_157072844224.html): o custo varia por categoria de registro (ex.: `record.save`/`delete` em transação 20; `email.send` 20).
- [Desempenho](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_4460387617.html): usar 2.1 em todos os scripts; tempos-alvo; log level; executar como admin só se preciso; filtrar contexto; evitar vários saves no afterSubmit.
- [Amit Kothari](https://amitkoth.com/claude-netsuite-suitescript/) (comunitário): armadilha de governança, `submitFields`, Map/Reduce.

## Insights acionáveis

### Insight 1 — custear antes de escrever

- **Ação:** usar a skill na conversão e instalar a regra no projeto
- **Quando importa:** todo script com laço sobre registros, agendado ou volume desconhecido
- **Tipo de artefato:** skill + regra
- **Destino de instalação:** usuario (skill); projeto (regra)
- **Seção de origem:** Oracle: Governance and Limits, API Governance, Performance
- **Conferido na doc oficial:** sim, as três páginas; os números ficam nas tabelas, a skill manda consultá-las

## Artefatos gerados

- [`claude/skills/revisar-governanca-suitescript/SKILL.md`](../claude/skills/revisar-governanca-suitescript/SKILL.md) (usuario)
- [`claude/rules/governanca-suitescript.md`](../claude/rules/governanca-suitescript.md) (projeto)

## Conflitos

- **Números fixos × tabela:** o artigo comunitário cita valores; a Oracle muda o custo por categoria de registro. A skill manda abrir a tabela em vez de repetir números.
- **2.0/2.x × 2.1:** a página de desempenho manda atualizar tudo para 2.1; scripts 2.0 legados podem ter motivo para ficar (ver fonte 021).

## Pendências

Testar a skill numa conversão real e comparar a estimativa com o consumo medido no sandbox.
