# Fonte 014 — Projetos no app Claude com memória isolada

- **URL:** https://support.claude.com/en/articles/14116274-organize-your-tasks-with-projects-in-claude-cowork
- **Acesso:** 2026-12-02 14:17 (America/Sao_Paulo)
- **Autor / site:** Help Center do Claude (Anthropic), artigo “Organize your tasks with projects in Claude Cowork” (“Updated yesterday” na coleta), mais a doc de Cowork [Organize work with projects](https://claude.com/docs/cowork/guide/projects) e o artigo [chat search and memory](https://support.claude.com/en/articles/11817273-use-claude-s-chat-search-and-memory-to-build-on-previous-context). Sem autor individual.
- **Tema:** claude-app
- **Status:** parcial

## Resumo

Cada projeto tem instruções, contexto e memória próprios; o que o Claude aprende num projeto não vai para outros. Por padrão o projeto usa também a memória da conta; para isolar, desligue **Use account memory** em Memory, na página do projeto. As duas páginas oficiais divergem sobre onde o projeto mora: o Help Center diz que projetos novos do Cowork vão para a conta e que os de pasta local são movidos para a conta (arquivos ficam no computador); a doc de Cowork ainda diz que o projeto vive só no computador, sem sync nem compartilhamento.

## O que foi lido

- Help Center “Organize your tasks with projects in Claude Cowork” (disponibilidade, criar, o que inclui, memória, compartilhar, arquivar, projetos locais movidos para a conta, limites).
- Doc de Cowork “Organize work with projects” (o que o projeto guarda, Cowork vs claude.ai, arquivar).
- Help Center “Use Claude's chat search and memory” (“Project memory”, toggle de memória por chat).

## Insights acionáveis

### Insight 1 — Projeto com “Use account memory” desligado

- **Ação:** crie o projeto (Start from scratch, Import from project ou Use an existing folder), escreva as instruções e, se quiser isolamento, desligue **Use account memory**. Antes de contar com sync, confira na sua versão qual comportamento vale.
- **Quando importa:** áreas de trabalho que não devem se misturar (clientes, trabalho e pessoal).
- **Tipo de artefato:** guia
- **Destino de instalação:** app-claude
- **Seção de origem:** “Memory in projects”, “Local projects moved to your Claude account”; doc de Cowork “Cowork projects and claude.ai projects”
- **Conferido na doc oficial:** sim (com conflito entre as páginas)

## Artefatos gerados

- `claude-app/guias/projetos-com-memoria-isolada.md` — destino: `app-claude`.
- Espelho en-US: `en-us/claude-app/guides/projects-isolated-memory.md`.

## Conflitos entre fontes

- **Help Center contra doc de Cowork (sincronização).** Help Center: projetos funcionam igual no Cowork e no Claude; os novos do Cowork são salvos na conta; os de pasta local são movidos para a conta (nome, descrição, instruções e cópia da memória sobem; pastas e arquivos ficam); compartilhamento em Team/Enterprise. Doc de Cowork: “Projects live on your computer. They aren't synced to the cloud or shared with other people”; projeto de Cowork e projeto do claude.ai são coisas distintas, ligáveis sem fundir. Os dois lados ficam no guia. Leitura provável (não oficial): o Help Center, mais recente, descreve a experiência unificada em rollout; a doc de Cowork descreve o comportamento anterior. Recomendação: conferir na sua versão do app.
- **Memória do projeto no próprio artigo de memória.** A seção atual diz que o projeto usa a memória da conta junto (até desligar o toggle); um trecho do layout antigo de Settings, no mesmo artigo, descreve a memória de cada projeto como separada dos chats fora de projetos. O guia segue a seção atual e o artigo de projetos.
- **Memória e Cowork local.** O artigo de memória diz que sessões de Cowork que rodam localmente não usam memória; a doc de Cowork descreve um store de memória por projeto. Registrado sem resolver.
- **Fonte 013.** A auto memory do Claude Code é outro recurso.

## Pendências

- **Teste no app ainda não feito.** Ver “Como testar” no guia.
