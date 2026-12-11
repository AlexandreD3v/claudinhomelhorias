# Pacote instalável (`claude/`)

Espelho do layout `.claude/` do Claude Code, mais um `CLAUDE.md` starter para copiar com critério. O Claude Code **não** lê esta pasta automaticamente. Veja a seção “Instalar os artefatos” do [`README.md`](../README.md) na raiz. O material do app Claude (chat/Desktop) fica na pasta irmã [`claude-app/`](../claude-app/). O que cada artefato faz e o comando de cópia estão em [`USO.md`](../USO.md). Versão en-US deste pacote, com nomes em inglês: [`en-us/claude/`](../en-us/claude/).

| Subpasta | Equivale a | O que há hoje |
| --- | --- | --- |
| [`CLAUDE.md`](CLAUDE.md) | `./CLAUDE.md`, `./.claude/CLAUDE.md` ou `~/.claude/CLAUDE.md` | Starter curto baseado nas práticas oficiais |
| [`snippets/`](snippets/) | Trechos para fundir num `CLAUDE.md` existente | `compartilhar-agents-md`, `claude-md-conversao-suitescript` (022), `claude-md-licoes-aprendidas` (037) |
| [`skills/`](skills/) | `.claude/skills/` ou `~/.claude/skills/` | `processar-fonte`, `usar-opusplan`, `usar-code-mode`, `enxugar-contexto`, `registrar-handoff`, `delegar-e-revisar`, `desviar-io-pesado`, `usar-plugin-suitecloud`, `converter-suitescript-21`, `onde-persistir-instrucoes`, `revisar-governanca-suitescript`, `checar-compat-suitescript`, `testar-suitescript-jest`, `ci-suitecloud-github`, `validar-projeto-suitecloud`, `revisar-pr-com-claude-action`, `modernizar-com-prova`, `verificar-em-sandbox`, `modelos-suitescript-21`, `usar-goal`, `diagnosticar-config`, `configurar-repo-grande`, `usar-security-guidance`, `usar-hookify`, `manter-claude-md`, `revisar-com-code-review`, `reduzir-prompts-permissao`, `escolher-modo-permissao`, `agendar-tarefas`, `usar-workflows-dinamicos`, `usar-batch`, `usar-agent-view`, `gerenciar-sessoes`, `medir-custo-de-skills`, `ajustar-autocompact`, `entender-tool-search-mcp`, `usar-typescript-lsp` |
| [`commands/`](commands/) | `.claude/commands/` (formato legado) | Só o README com exemplo; prefira skills |
| [`agents/`](agents/) | `.claude/agents/` ou `~/.claude/agents/` | Subagentes `extrator-fonte`, `leitor-barato`, `gerador-boilerplate`, `revisor-governanca` (027), `inventariar-suitescripts` (028), `revisor-conversao-memoria` (039) |
| [`hooks/`](hooks/) | Scripts referenciados por `hooks` no settings | Exemplo mínimo, `proteger-arquivos` (011), `bloquear-leitura-grande` e `bloquear-cat-grande` (019), `bloquear-nlapi-em-21` (022), `bloquear-deploy-suitecloud` (024), `rodar-eslint-suitescript` (029), `proteger-js-compilado` (032), `reinjetar-handoff`, `instrucoes-precompact` (036), `registrar-instrucoes-carregadas` (038), `registrar-sinais` (066/M5) |
| [`settings/`](settings/) | `.claude/settings.json` ou `~/.claude/settings.json` | Exemplo para mesclar, não para copiar por cima; `negar-escrita-mcp-netsuite` (025, inativo), `telemetria-local.exemplo.json` (066/M8, usuario, inativo) |
| [`rules/`](rules/) | `.claude/rules/` | README com o formato; `regras-suitescript-21` (022), `governanca-suitescript` (026), `consultas-suitescript` (040) |
| [`output-styles/`](output-styles/) | `.claude/output-styles/` | Estilos `conciso-ptbr` e `relatorio-conversao-ss21` (022) |
| [`statusline/`](statusline/) | Script referenciado por `statusLine` no `~/.claude/settings.json` | `linha-status` (048), `linha-status-medicao` (066/M6) |
| [`opcional/`](opcional/) | Nada: o Claude Code não lê esta pasta. Copie à mão, quando quiser, para `.claude/skills/` ou `~/.claude/skills/` | Cópia sem alterações da skill `cline-delegate` de terceiro (MIT), só para quem usa o Cline CLI, [`plugin-esqueleto/`](opcional/plugin-esqueleto/README.md) (063: guia + manifestos-exemplo de plugin/marketplace, inativos) |

Ao instalar settings ou hooks, **mescle** com o arquivo existente. Não substitua `settings.json` de um projeto no escuro.
