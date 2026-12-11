# Fonte 063 — Empacotar o pacote do repositório como plugin e marketplace (esqueleto, não aplicado)

- **URL:** https://code.claude.com/docs/en/plugins/create-marketplace
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** Documentação oficial do Claude Code (create marketplace, plugin components, marketplace reference)
- **Tema:** claude-code
- **Status:** parcial

## Resumo

A doc de plugins mostra como um repositório vira marketplace (`.claude-plugin/marketplace.json`) e o que um plugin pode trazer (skills, agentes, hooks, MCP, LSP, estilos de saída e outros). Isso trocaria o `cp` manual do `USO.md` por `/plugin install`. O esqueleto fica em `claude/opcional/`, inativo, porque regras com `paths`, trechos de CLAUDE.md e fragmentos de settings ficam fora do plugin.

## O que foi lido

- [Create a marketplace](https://code.claude.com/docs/en/plugins/create-marketplace): campos obrigatórios, `source` relativo, `claude plugin validate`.
- [Plugin components](https://code.claude.com/docs/en/plugins/components): pastas padrão, `plugin.json`, `hooks/hooks.json`, `${CLAUDE_PLUGIN_ROOT}`, namespace das skills.
- [Marketplace reference](https://code.claude.com/docs/en/plugins/marketplace-reference): campos da entrada, `version`.

## Insights acionáveis

### Insight 1 — instalar o pacote com /plugin

- **Ação:** decidir a estrutura antes de ativar; usar o esqueleto como ponto de partida
- **Quando importa:** quando o pacote estabilizar
- **Tipo de artefato:** guia + esqueleto de manifestos
- **Destino de instalação:** repo
- **Seção de origem:** Plugins (três páginas)
- **Conferido na doc oficial:** sim; o esqueleto não foi validado com `claude plugin validate`

## Artefatos gerados

- [`claude/opcional/plugin-esqueleto/`](../claude/opcional/plugin-esqueleto/README.md) (repo; README, `plugin.exemplo.json`, `marketplace.exemplo.json`; inativo)

## Conflitos

- **Plugin × instalação manual:** o plugin dá versão e atualização, mas não leva regras `paths`, trechos de CLAUDE.md nem settings; a instalação manual continua necessária para eles.
- **Namespace:** skills de plugin viram `/plugin:skill`, o que muda os nomes documentados.
- **pt + en juntos:** um plugin com os dois idiomas repete as descrições; um plugin por idioma evita isso.

## Pendências

Decidir com Alexandre se o repositório vira marketplace; validar com `claude plugin validate` antes.
