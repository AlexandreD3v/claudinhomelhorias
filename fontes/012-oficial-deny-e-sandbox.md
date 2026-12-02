# Fonte 012 — `permissions.deny` para segredos e `/sandbox` por cima

- **URL:** https://code.claude.com/docs/en/best-practices
- **Acesso:** 2026-12-02 14:17 (America/Sao_Paulo)
- **Autor / site:** Documentação oficial do Claude Code (Anthropic). Seção “Limit access with permission rules and the sandbox” de Best practices, mais [Configure permissions](https://code.claude.com/docs/en/permissions) e [Configure the sandboxed Bash tool](https://code.claude.com/docs/en/sandboxing). Sem autor individual.
- **Tema:** claude-code
- **Status:** parcial

## Resumo

Regras `deny` valem em todo modo de permissão, inclusive auto e `bypassPermissions`; por isso a regra do `.env` mora lá, não no `CLAUDE.md`. As regras são avaliadas na ordem deny, ask, allow; um allow não abre exceção num deny. `Read(./.env)` barra a tool Read (e, por esforço, Grep/Glob e `@arquivo`), também bloqueia Edit/Write no mesmo caminho e, num Bash que o Claude Code analisa, `cat`, `head`, `tail`, `sed`, `tee` e redirecionamentos. Não pega um script que abre o arquivo nem `grep -r .`. O auto mode é um classificador e pode errar. Para limite de sistema operacional, ligue o sandbox (`/sandbox` ou `sandbox.enabled: true`): restringe Bash, PowerShell e Monitor no macOS, Linux e WSL2 (no Windows nativo, sem sandbox), e incorpora as regras `Read` deny e `WebFetch(domain:...)`. A doc pede os dois no que é segurança. Modo estrito (`allowUnsandboxedCommands: false`, aba Overrides) desliga o pedido de repetir fora do sandbox.

## O que foi lido

- [Best practices](https://code.claude.com/docs/en/best-practices), “Limit access with permission rules and the sandbox” e “Choose who a rule applies to”.
- [Configure permissions](https://code.claude.com/docs/en/permissions): ordem das regras, “Read and Edit”.
- [Configure the sandboxed Bash tool](https://code.claude.com/docs/en/sandboxing): o que restringe, o que fica fora, Get started, modos, modo estrito, relação com permissões.

## Insights acionáveis

### Insight 1 — `deny` dos segredos no settings do projeto

- **Ação:** mescle `deny-segredos.exemplo.json` em `.claude/settings.json` (exemplo oficial: `Read(./.env)`, `Read(./.env.local)`, `Read(./secrets/**)`). Deny do settings do projeto vale já, para todo mundo do repositório (allow espera o diálogo de confiança). Teste: peça ao Claude para abrir `.env` com a Read; o Claude Code bloqueia.
- **Quando importa:** arquivo que nunca deve entrar no contexto.
- **Tipo de artefato:** settings
- **Destino de instalação:** projeto
- **Seção de origem:** Best practices; permissions “Read and Edit”
- **Conferido na doc oficial:** sim

### Insight 2 — Sandbox estrito por cima

- **Ação:** rode `/sandbox` (escolha auto-allow ou regular permissions; o `/sandbox` grava em `.claude/settings.local.json`), ou mescle `sandbox-estrito.exemplo.json` em `~/.claude/settings.json` para todos os projetos. `allowUnsandboxedCommands: false` = modo estrito. Por padrão, se a plataforma não suporta o sandbox ou faltam dependências, o Claude Code roda sem sandbox; `sandbox.failIfUnavailable: true` faz sair no início. No Linux/WSL2 precisa de `bubblewrap` e `socat`. Fora do sandbox ficam as tools de arquivo e web (seguem as regras de permissão), hooks, MCP locais e comandos que você digita com `!` (na maioria das sessões).
- **Quando importa:** segurança real contra script ou `curl` que a regra deny não casa.
- **Tipo de artefato:** settings
- **Destino de instalação:** usuario (ou projeto local via `/sandbox`)
- **Seção de origem:** sandboxing “Get started”, “Sandbox modes”, “Turn off the retry with strict sandbox mode”
- **Conferido na doc oficial:** sim

## Artefatos gerados

- `claude/settings/deny-segredos.exemplo.json` — destino: `projeto` (mesclar em `.claude/settings.json`).
- `claude/settings/sandbox-estrito.exemplo.json` — destino: `usuario` (mesclar em `~/.claude/settings.json`).
- Espelhos en-US: `en-us/claude/settings/deny-secrets.example.json`, `strict-sandbox.example.json`.

## Conflitos entre fontes

- **`settings.exemplo.json` (repo) contra o exemplo oficial.** O starter já trazia `Read(.env)` e `Read(.env.*)`. Os dois lados valem: `Read(.env)` sem `./` segue o gitignore e casa `.env` em qualquer profundidade (doc de permissions); o exemplo oficial usa `./` e lista `.env.local` e `secrets/**`. O fragmento novo segue o oficial; o starter não foi mudado.
- **Fonte 011 e fonte 012.** Complementares (ver 011). Sem conflito entre as páginas oficiais.

## Pendências

- **Teste no Claude Code ainda não feito.** Para fechar: com o deny, pedir “abra o .env” e ver o bloqueio; `cat .env` também; ligar `/sandbox`, conferir em Config e pedir um comando que escreva fora do diretório de trabalho (deve falhar).
