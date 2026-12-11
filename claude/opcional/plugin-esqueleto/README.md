# Esqueleto de plugin e marketplace (fonte 063)

**Destino de instalação:** `repo` (mudança no próprio repositório, **ainda não aplicada**). Nada aqui é lido pelo Claude Code: os arquivos estão fora de `.claude-plugin/` de propósito, para o repositório não virar um marketplace ativo antes de uma decisão.

Fontes: [Create a marketplace](https://code.claude.com/docs/en/plugins/create-marketplace), [Plugin components](https://code.claude.com/docs/en/plugins/components), [Marketplace reference](https://code.claude.com/docs/en/plugins/marketplace-reference). Status: parcial, não testado.

## O que seria

- `.claude-plugin/marketplace.json` na raiz do repositório ([`marketplace.exemplo.json`](marketplace.exemplo.json)): exige `name`, `owner` e `plugins` (cada um com `name` e `source`).
- `plugins/claudinho-suitescript/.claude-plugin/plugin.json` ([`plugin.exemplo.json`](plugin.exemplo.json)), mais `skills/`, `agents/`, `hooks/hooks.json` (comandos com `${CLAUDE_PLUGIN_ROOT}`) e `output-styles/` copiados de `claude/`.
- Quem usa: `/plugin marketplace add AlexandreD3v/claudinhomelhorias` e `/plugin install claudinho-suitescript@claudinhomelhorias`.
- Validar antes: `claude plugin validate <pasta>`.

## O que fica de fora do plugin

- **Regras `.claude/rules/` com `paths`:** a página de componentes lista skills, comandos, agentes, hooks, MCP, LSP, executáveis, estilos de saída e outros, mas não regras.
- **Trechos de CLAUDE.md** (`claude/snippets/`): continuam colados à mão.
- **Fragmentos de settings** (`deny`, `statusLine`, `autoCompactWindow`…): continuam mesclados à mão.

## Efeitos colaterais

- Skills de plugin ganham namespace: `/claudinho-suitescript:revisar-governanca-suitescript`. Os nomes do `USO.md` mudariam.
- pt e en no mesmo plugin colocariam as duas versões juntas (ver "Isole as duas versões" no `USO.md`); o mais seguro é um plugin por idioma.
- O `name` da entrada no `marketplace.json` precisa bater com o `name` do `plugin.json`.

É uma decisão de estrutura do repositório: tratar como projeto próprio.
