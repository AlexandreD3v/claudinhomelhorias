# Fonte 016 — Research no app Claude

- **URL:** https://support.claude.com/en/articles/11088861-use-research-on-claude
- **Acesso:** 2026-12-02 14:17 (America/Sao_Paulo)
- **Autor / site:** Help Center do Claude (Anthropic), “Use research on Claude” (datado de 30 de outubro de 2026). Sem autor individual.
- **Tema:** claude-app
- **Status:** parcial

## Resumo

Research faz várias buscas encadeadas e decide sozinho o próximo passo. Planos pagos, web, Desktop ou mobile; exige a busca web ligada; liga no “+” (indicador azul). Usa a web e os conectores ligados no chat, e usa as tools dos conectores sem pedir aprovação a cada vez. No mobile, só web, sem aviso de que pulou os conectores. Não usa MCP local do Desktop. Mesmos limites de uso, mas consome mais rápido.

## O que foi lido

- Help Center “Use research on Claude” (inteiro, com FAQ de modelo e limites).

## Insights acionáveis

### Insight 1 — Ligar Research só quando vale, e cuidar dos conectores

- **Ação:** ligue a busca web e o Research para perguntas abertas; desligue conectores que não quer usados sem aprovação; para usar conectores, comece na web ou no Desktop.
- **Quando importa:** pesquisa com várias fontes, ou com dados internos via conector.
- **Tipo de artefato:** guia
- **Destino de instalação:** app-claude
- **Seção de origem:** “Enable or disable research”, “Use research”, FAQ
- **Conferido na doc oficial:** sim

## Artefatos gerados

- `claude-app/guias/usar-research.md` — destino: `app-claude`.
- Espelho en-US: `en-us/claude-app/guides/use-research.md`.

## Conflitos entre fontes

- Nenhum oficial. A aprovação automática dos conectores é comportamento documentado, não conflito. A 006 trata de skills/Tasks/Elicitation via MCP, não do Research. A lista de dicas citava o incógnito como aceitando Research; o artigo de incógnito só diz que, na experiência nova, ali o Claude não cria arquivos nem roda código, então o guia não afirma nada sobre Research no incógnito.

## Pendências

- **Teste no app ainda não feito.** Ver “Como testar” no guia.
