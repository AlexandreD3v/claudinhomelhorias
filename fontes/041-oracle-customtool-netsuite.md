# Fonte 041 — Ferramentas próprias de leitura para o conector NetSuite com CustomTool e toolset

- **URL:** https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_162020236.html
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** Oracle NetSuite Help Center (Custom Tool: fluxo e tipo de script)
- **Tema:** ambos
- **Status:** parcial

## Resumo

Em vez de liberar as ferramentas padrão do conector, que escrevem, a Oracle permite criar ferramentas próprias com scripts `CustomTool` empacotados num objeto SDF `toolset` exposto ao conector. O guia resume o fluxo e as restrições e aponta para as páginas; nenhum código da Oracle foi copiado.

## O que foi lido

- [Fluxo de criação](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_162020236.html): `toolset`, `custtoolset`, `exposetoaiconnector="T"`, objeto `tool` descontinuado.
- [Tipo de script](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_1185045525.html): `@NScriptType CustomTool`, entry points assíncronos, módulos não suportados, sem edição no File Cabinet após deploy.

## Insights acionáveis

### Insight 1 — expor só leitura ao Claude

- **Ação:** criar ferramentas de leitura num `toolset` no sandbox
- **Quando importa:** quando o conector da 023 é usado para consultar
- **Tipo de artefato:** guia do app
- **Destino de instalação:** app-claude (guia); projeto (código SDF)
- **Seção de origem:** Oracle (duas páginas)
- **Conferido na doc oficial:** sim

## Artefatos gerados

- [`claude-app/guias/ferramentas-customtool-netsuite.md`](../claude-app/guias/ferramentas-customtool-netsuite.md) (app-claude)

## Conflitos

- **Ferramentas padrão × próprias:** as padrão já vêm prontas e escrevem; as próprias exigem SDF e deploy, mas limitam o Claude à leitura.
- **`tool` × `toolset`:** material mais antigo usa o objeto `tool`; a Oracle diz que ele não aceita deploy desde setembro de 2026.

## Pendências

Criar uma ferramenta de leitura num sandbox e conferir como aparece no app e no Claude Code.
