# Fonte 011 — Hooks determinísticos (o que não pode falhar)

- **URL:** https://code.claude.com/docs/en/best-practices
- **Acesso:** 2026-12-02 14:17 (America/Sao_Paulo)
- **Autor / site:** Documentação oficial do Claude Code (Anthropic). Seção “Enforce the rules that can't have exceptions” de Best practices, mais o guia [Automate actions with hooks](https://code.claude.com/docs/en/hooks-guide). Sem autor individual.
- **Tema:** claude-code
- **Status:** parcial

## Resumo

A doc oficial separa instrução não determinística (prompt, `CLAUDE.md`, skill: o modelo decide) de determinística (hook, regra deny, setting gerenciado: o harness aplica sempre). O que precisa acontecer toda vez vira hook. Para enforcement de verdade, use hook `command`, `http` ou `mcp_tool` (`prompt` e `agent` deixam um modelo decidir) e, se a ação deve parar também quando o hook quebra ou estoura o tempo, `onFailure: "block"`. Um `PreToolUse` que sai com código 2 bloqueia a tool e manda o stderr ao Claude; o `deny` de um hook vale em todo modo de permissão, inclusive `bypassPermissions`. Esta fonte amplia a 004 (que só dizia “`CLAUDE.md` não é enforcement”) com hooks instaláveis.

## O que foi lido

- [Best practices](https://code.claude.com/docs/en/best-practices), seções “Deterministic and non-deterministic instructions” e “Enforce the rules that can't have exceptions”.
- [Automate actions with hooks](https://code.claude.com/docs/en/hooks-guide): exemplos “Auto-format code after edits” e “Block edits to protected files”, eventos, local do hook, limites e “Hooks and permission modes”.

## Insights acionáveis

### Insight 1 — Bloquear edição de arquivo protegido com `PreToolUse`

- **Ação:** instale `proteger-arquivos.sh` em `.claude/hooks/`, `chmod +x`, e mescle `bloco-proteger-arquivos.json` no `.claude/settings.json`. O script lê o JSON de stdin, pega `tool_input.file_path` (com `jq`) e sai 2 se casar com `.env`, `package-lock.json` ou `.git/`. Limite oficial: o Claude ainda pode mudar esses arquivos por shell; para isso, regra `Edit` em `permissions.deny` e o sandbox (fonte 012).
- **Quando importa:** arquivo que nunca deve ser editado pelo Claude.
- **Tipo de artefato:** hook (script + bloco de settings)
- **Destino de instalação:** projeto
- **Seção de origem:** “Block edits to protected files”
- **Conferido na doc oficial:** sim

### Insight 2 — Rodar o formatador depois de editar com `PostToolUse`

- **Ação:** mescle `bloco-formatar-prettier.json` (exemplo oficial, Prettier via `npx`, `jq`). Roda depois de todo `Edit`/`Write`; o Claude não precisa lembrar. `PostToolUse` não desfaz a ação (a tool já rodou).
- **Quando importa:** regra “sempre formatar” sem exceção.
- **Tipo de artefato:** hook (bloco de settings)
- **Destino de instalação:** projeto (ou usuario, em `~/.claude/settings.json`)
- **Seção de origem:** “Auto-format code after edits”; “Enforce steps with hooks”
- **Conferido na doc oficial:** sim

## Artefatos gerados

- `claude/hooks/proteger-arquivos.sh` — destino: `projeto` (`.claude/hooks/`).
- `claude/hooks/bloco-proteger-arquivos.json` — destino: `projeto` (mesclar em `.claude/settings.json`).
- `claude/hooks/bloco-formatar-prettier.json` — destino: `projeto` (ou `usuario`), opcional.
- Espelhos en-US: `en-us/claude/hooks/protect-files.sh`, `protect-files-block.json`, `prettier-format-block.json`.

## Conflitos entre fontes

- **Fonte 004 contra fonte 011.** Não há contradição: a 004 diz que o `CLAUDE.md` é orientação, não garantia; a 011 dá o mecanismo determinístico. A doc ainda pede para manter o conjunto enforced pequeno (hook é para regra sem exceção; “prefira exports nomeados” fica no `CLAUDE.md`).
- **Fonte 011 e fonte 012.** Hook e regra deny se completam: o deny vale em todo modo; o hook cobre padrão que a regra não casa. Nenhum dos dois para um script que abre o arquivo; para isso, sandbox.

## Pendências

- **Teste no Claude Code ainda não feito.** Para fechar: instalar o hook num projeto de teste, `/hooks` deve listar `PreToolUse`; pedir ao Claude para comentar o `.env` e ver o bloqueio com a mensagem `Blocked:`; com o bloco Prettier, pedir uma linha mal indentada num JS e ver o arquivo reformatado.
