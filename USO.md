# Como usar os artefatos (pt-BR)

Guia curto para quem só quer instalar e usar, sem ler as notas de análise. Uma seção por fonte: o que faz, onde instalar (com o comando de cópia), como invocar e como testar. A versão em inglês, com os mesmos artefatos traduzidos, está em [`en-us/USAGE.md`](en-us/USAGE.md).

Nada aqui foi testado ainda no Claude Code nem no app Claude: todas as fontes estão `parcial` no [índice](fontes/INDICE.md). Se um passo não funcionar como descrito, anote a versão (`claude --version`) e avise.

Os comandos supõem o repositório clonado em `~/claudinhomelhorias`:

```bash
REPO=~/claudinhomelhorias
```

Destino `usuario` = `~/.claude/` (todos os seus projetos). Destino `projeto` = `.claude/` na raiz do projeto (vai para o git). No Windows, `~/.claude` é `%USERPROFILE%\.claude`.

## Tabela de nomes pt-BR ↔ en-US

Os nomes em inglês são diferentes de propósito: as duas versões podem ficar instaladas juntas em `~/.claude/` sem colisão. Para comparar o uso, porém, veja a seção [Como comparar pt-BR e en-US](#como-comparar-pt-br-e-en-us).

| Fonte | Tipo | pt-BR (`claude/`, `claude-app/`) | en-US (`en-us/claude/`, `en-us/claude-app/`) |
| --- | --- | --- | --- |
| 001 | skill | `usar-opusplan` | `use-opusplan` |
| 001 | settings | `settings/opusplan.exemplo.json` | `settings/opusplan.example.json` |
| 002 | skill | `usar-code-mode` | `use-code-mode` |
| 002 | settings | `settings/code-mode.exemplo.json` | `settings/code-mode.example.json` |
| 003 | guia do app | `guias/instalar-artifact-como-app.md` | `guides/install-artifact-as-app.md` |
| 004 | skill | `enxugar-contexto` | `trim-context` |
| 004 | starter | `CLAUDE.md` (acréscimos) | `CLAUDE.md` |
| 005 | snippet | `snippets/compartilhar-agents-md.md` | `snippets/share-agents-md.md` |
| 005 | skill | `registrar-handoff` (+ `modelos.md`) | `write-handoff` (+ `templates.md`) |
| 006 | skill | `usar-skills-pelo-mcp` | `use-mcp-skills` |
| 006 | guia do app | `guias/skills-pelo-mcp.md` | `guides/skills-over-mcp.md` |
| 007 | skill | `cuidar-cache-da-sessao` | `protect-session-cache` |
| 007 | snippet | `snippets/instrucoes-de-compact.md` | `snippets/compact-instructions.md` |
| 008 | skill | `limpar-sessao` | `clean-session` |
| 009 | skill | `usar-rewind` | `use-rewind` |
| 010 | skill | `usar-worktree` | `use-worktree` |
| 011 | hook | `hooks/proteger-arquivos.sh`, `hooks/bloco-proteger-arquivos.json`, `hooks/bloco-formatar-prettier.json` | `hooks/protect-files.sh`, `hooks/protect-files-block.json`, `hooks/prettier-format-block.json` |
| 012 | settings | `settings/deny-segredos.exemplo.json`, `settings/sandbox-estrito.exemplo.json` | `settings/deny-secrets.example.json`, `settings/strict-sandbox.example.json` |
| 013 | skill | `usar-auto-memory` | `use-auto-memory` |
| 014 | guia do app | `guias/projetos-com-memoria-isolada.md` | `guides/projects-isolated-memory.md` |
| 015 | guia do app | `guias/incognito-vs-memoria-desligada.md` | `guides/incognito-vs-memory-off.md` |
| 016 | guia do app | `guias/usar-research.md` | `guides/use-research.md` |
| 017 | skill | `encontrar-bugs-de-logica` | `hunt-logic-bugs` |
| 018 | skill | `delegar-e-revisar` | `delegate-and-review` |
| 018 | skill de terceiro (opcional) | `opcional/cline-delegate/` (pt-BR; os arquivos originais não são duplicados) | `en-us/claude/opcional/cline-delegate/README.md` (só o README) |
| 019 | skill | `desviar-io-pesado` | `offload-heavy-io` |
| 019 | subagente | `leitor-barato`, `gerador-boilerplate` | `cheap-reader`, `boilerplate-writer` |
| 019 | hook | `hooks/bloquear-leitura-grande.sh`, `bloco-bloquear-leitura-grande.json`, `hooks/bloquear-cat-grande.sh`, `bloco-bloquear-cat-grande.json` | `hooks/block-large-read.sh`, `block-large-read-block.json`, `hooks/block-bash-large-read.sh`, `block-bash-large-read-block.json` |
| 020 | skill | `usar-plugin-suitecloud` | `use-suitecloud-plugin` |
| 021 | skill | `converter-suitescript-21` | `convert-suitescript-21` |
| 022 | hook | `hooks/bloquear-nlapi-em-21.sh`, `bloco-bloquear-nlapi-em-21.json` | `hooks/block-nlapi-in-21.sh`, `block-nlapi-in-21-block.json` |
| 022 | regra | `rules/regras-suitescript-21.md` | `rules/suitescript-21-rules.md` |
| 022 | skill | `onde-persistir-instrucoes` | `where-to-persist-instructions` |
| 022 | snippet | `snippets/claude-md-conversao-suitescript.md` | `snippets/claude-md-suitescript-conversion.md` |
| 022 | estilo de saída | `relatorio-conversao-ss21` | `ss21-conversion-report` |
| 023 | guia do app | `guias/conector-netsuite-e-projeto-de-conversao.md` | `guides/netsuite-connector-and-conversion-project.md` |
| 024 | hook | `hooks/bloquear-deploy-suitecloud.sh`, `bloco-bloquear-deploy-suitecloud.json` | `hooks/block-suitecloud-deploy.sh`, `block-suitecloud-deploy-block.json` |
| 025 | settings | `settings/negar-escrita-mcp-netsuite.exemplo.json` | `settings/deny-netsuite-mcp-writes.example.json` |
| 026 | skill | `revisar-governanca-suitescript` | `review-suitescript-governance` |
| 026 | regra | `rules/governanca-suitescript.md` | `rules/suitescript-governance-rules.md` |
| 027 | subagente | `revisor-governanca` | `governance-reviewer` |
| 028 | subagente | `inventariar-suitescripts` | `suitescript-inventory-agent` |
| 029 | hook | `hooks/rodar-eslint-suitescript.sh`, `bloco-rodar-eslint-suitescript.json` | `hooks/run-suitescript-eslint.sh`, `run-suitescript-eslint-block.json` |
| 030 | skill | `checar-compat-suitescript` | `check-suitescript-compat` |
| 031 | skill | `testar-suitescript-jest` | `test-suitescript-jest` |
| 032 | hook | `hooks/proteger-js-compilado.sh`, `bloco-proteger-js-compilado.json` | `hooks/protect-compiled-js.sh`, `protect-compiled-js-block.json` |
| 033 | skill | `ci-suitecloud-github` (com `modelo-workflow.yml`) | `suitecloud-github-ci` (with `workflow-template.yml`) |
| 034 | skill | `validar-projeto-suitecloud` | `validate-suitecloud-project` |
| 035 | skill | `revisar-pr-com-claude-action` | `review-pr-with-claude-action` |
| 036 | hook | `hooks/reinjetar-handoff.sh`, `hooks/instrucoes-precompact.sh`, `bloco-memoria-de-sessao.json` | `hooks/reinject-handoff.sh`, `hooks/precompact-instructions.sh`, `session-memory-block.json` |
| 037 | snippet | `snippets/claude-md-licoes-aprendidas.md` | `snippets/claude-md-lessons-learned.md` |
| 038 | hook | `hooks/registrar-instrucoes-carregadas.sh`, `bloco-registrar-instrucoes-carregadas.json` | `hooks/log-loaded-instructions.sh`, `log-loaded-instructions-block.json` |
| 039 | subagente | `revisor-conversao-memoria` | `conversion-reviewer-memory` |
| 040 | regra | `rules/consultas-suitescript.md` | `rules/suitescript-query-rules.md` |
| 041 | guia do app | `guias/ferramentas-customtool-netsuite.md` | `guides/netsuite-customtool-tools.md` |
| 042 | skill | `modernizar-com-prova` | `modernize-with-proof` |
| 043 | skill | `verificar-em-sandbox` | `verify-in-sandbox` |
| 044 | projeto do app | `projetos/instrucoes-conversao-suitescript.md` | `projects/suitescript-conversion-instructions.md` |
| 045 | skill | `modelos-suitescript-21` | `suitescript-21-templates` |
| 046 | skill | `usar-goal` | `use-goal` |
| 047 | skill | `diagnosticar-config` | `debug-config` |
| 048 | status line | `statusline/linha-status.sh` | `statusline/status-line.sh` |
| 049 | skill | `configurar-repo-grande` | `setup-large-repo` |
| 050 | skill | `usar-security-guidance` | `use-security-guidance` |
| 051 | skill | `usar-hookify` | `use-hookify` |
| 052 | skill | `manter-claude-md` | `maintain-claude-md` |
| 053 | skill | `revisar-com-code-review` | `review-with-code-review` |
| 054 | skill | `reduzir-prompts-permissao` | `reduce-permission-prompts` |
| 055 | skill | `escolher-modo-permissao` | `choose-permission-mode` |
| 056 | skill | `agendar-tarefas` | `schedule-tasks` |
| 057 | skill | `usar-workflows-dinamicos` | `use-dynamic-workflows` |
| 058 | skill | `usar-batch` | `use-batch` |
| 059 | skill | `usar-agent-view` | `use-agent-view` |
| 060 | skill | `gerenciar-sessoes` | `manage-sessions` |
| 061 | skill | `medir-custo-de-skills` | `measure-skill-cost` |
| 062 | skill | `ajustar-autocompact` | `tune-autocompact` |
| 063 | esqueleto de plugin | `opcional/plugin-esqueleto/` | `opcional/plugin-skeleton/` |
| 064 | skill | `entender-tool-search-mcp` | `understand-mcp-tool-search` |
| 065 | skill | `usar-typescript-lsp` | `use-typescript-lsp` |
| 066 | settings (M8) | `settings/telemetria-local.exemplo.json` | `settings/local-telemetry.example.json` |
| 066 | receita OTel (M8) | `medicao/otel/` | `measurement/otel/` |
| 066 | hook (M5) | `hooks/registrar-sinais.sh`, `hooks/bloco-registrar-sinais.json` | `hooks/log-signals.sh`, `hooks/log-signals-block.json` |
| 066 | status line (M6) | `statusline/linha-status-medicao.sh` | `statusline/status-line-measure.sh` |
| 066 | hook (M7, biblioteca) | `hooks/lib-registrar-bloqueio.sh` | `hooks/lib-log-block.sh` |
| 066 | corpus (M1) | `medicao/corpus/` | `measurement/corpus/` |
| 066 | script (M3) | `medicao/avaliar-resultado.py` | `measurement/grade-result.py` |
| 066 | script (M2) | `medicao/rodar-benchmark.sh` | `measurement/run-benchmark.sh` |
| 066 | script (M4) | `medicao/relatorio.py` | `measurement/report.py` |
| 066 | script (M9) | `medicao/coletar-transcritos.py` | `measurement/collect-transcripts.py` |
| 066 | guia (M14) | `medicao/eval-builder.md` | `measurement/eval-builder.md` |
| 066 | guia do app (M12) | `guias/medir-melhorias-no-app.md` | `guides/measure-improvements-in-the-app.md` |
| 066 | skill (M10) | `medir-melhoria` | `measure-improvement` |
| 066 | modelo (M11) | `templates/medicao.md` | `templates/measurement.md` |
| 066 | processo (M13) | `PROCESSO.md`, coluna `Medição` do `fontes/INDICE.md` | `PROCESS.md`, `Medição` column in `sources/INDEX.md` |
| repo | skill | `processar-fonte` | `process-source` |
| repo | subagente | `extrator-fonte` | `source-extractor` |
| repo | estilo de saída | `conciso-ptbr` | `concise-en-us` |
| repo | settings | `settings/settings.exemplo.json` | `settings/settings.example.json` |
| repo | hook | `hooks/exemplo.sh`, `hooks/bloco-exemplo.json` | `hooks/example.sh`, `hooks/example-block.json` |

## Fonte 001 — opusplan para esticar a cota

- **O que faz:** a skill `usar-opusplan` ensina a usar o alias `opusplan`: o Opus planeja no plan mode e o Sonnet executa depois da aprovação, com as ressalvas oficiais (cache, limites compartilhados).
- **Cruzamento com a fonte 007:** cada ida ou volta do plan mode com `opusplan` troca de modelo e quebra o prompt cache. Ligue `/model opusplan` no início da sessão (ou logo após `/clear`), não no meio de uma conversa já longa; detalhes na skill `cuidar-cache-da-sessao`.
- **Instalar (usuario):**
  ```bash
  mkdir -p ~/.claude/skills && cp -R "$REPO/claude/skills/usar-opusplan" ~/.claude/skills/
  ```
  Opcional, para `opusplan` virar o padrão: mescle `claude/settings/opusplan.exemplo.json` em `~/.claude/settings.json` (não substitua o arquivo).
- **Invocar:** `/usar-opusplan`, ou o Claude carrega sozinho quando você fala de cota, limites ou plan mode. Para usar o modo em si: `/model opusplan`.
- **Testar:** numa sessão nova, digite `/` e confira que `usar-opusplan` aparece. Rode `/model opusplan`, entre no plan mode, peça um plano, aprove e confira em `/status` que a execução passou para o Sonnet.

## Fonte 002 — Code Mode experimental

- **O que faz:** a skill `usar-code-mode` explica como ligar o Code Mode (o Claude escreve JavaScript que encadeia várias tool calls), os requisitos de versão, os limites e como desligar.
- **Instalar (usuario):**
  ```bash
  mkdir -p ~/.claude/skills && cp -R "$REPO/claude/skills/usar-code-mode" ~/.claude/skills/
  ```
  Opcional: mescle `claude/settings/code-mode.exemplo.json` em `~/.claude/settings.json`. Nunca no settings de um projeto, que ignora a variável.
- **Invocar:** `/usar-code-mode`, ou automático ao falar de Code Mode. Para ligar só numa sessão: `CLAUDE_CODE_EXPERIMENTAL_CODE_MODE=1 claude` (v2.1.323+, build nativo, terminal).
- **Testar:** a sessão deve mostrar `Code Mode (experimental) is on`. Peça uma mudança repetida em vários arquivos e use `Ctrl+O` para ver o JavaScript.

## Fonte 003 — instalar um artifact como app (app Claude)

- **O que faz:** o guia `claude-app/guias/instalar-artifact-como-app.md` explica o “Install as app” do Claude para Mac e Windows: requisitos, passo a passo, permissões, limites do beta e cota.
- **Instalar (app-claude):** não há cópia. Abra o guia e siga no Claude Desktop 6.28899.0 ou posterior.
- **Invocar:** no app, abra o artifact e escolha Install as app (menu do título ou Share).
- **Testar:** seção “Como testar este guia”, no fim do próprio guia.

## Fonte 004 — enxugar o contexto sempre carregado

- **O que faz:** a skill `enxugar-contexto` mede o contexto (`/context`, `/usage`, `/doctor prompt-audit`) e decide o que sai do `CLAUDE.md` para skill, regra com `paths`, `CLAUDE.md` de subpasta, hook ou subagente. O starter `claude/CLAUDE.md` ganhou dois lembretes sobre isso.
- **Cruzamento com a fonte 008:** o `@` *import* no `CLAUDE.md` não economiza contexto (esta fonte). O `@arquivo` *na mensagem* (skill `limpar-sessao`) anexa o arquivo só naquele turno e pode evitar um Read — são mecanismos diferentes.
- **Instalar (usuario):**
  ```bash
  mkdir -p ~/.claude/skills && cp -R "$REPO/claude/skills/enxugar-contexto" ~/.claude/skills/
  ```
  Do starter, copie só os trechos que faltam no seu `CLAUDE.md`.
- **Invocar:** só manual: `/enxugar-contexto` (a skill tem `disable-model-invocation: true`).
- **Testar:** num projeto com `CLAUDE.md` grande, anote o `/context`, rode `/enxugar-contexto`, aplique a triagem aprovada e rode `/context` de novo. Crie um `CLAUDE.md` numa subpasta e confira que ele só carrega quando o Claude lê um arquivo ali.

## Fonte 005 — pasta compartilhada e handoff entre agentes

- **O que faz:** o snippet `compartilhar-agents-md` põe `@AGENTS.md` no `CLAUDE.md` para o Claude Code ler as regras que os outros agentes leem. A skill `registrar-handoff` escreve a nota de fim de sessão no topo de `HANDOFF.md` e respeita `DECISIONS.md`.
- **Instalar (projeto)**, na raiz do projeto compartilhado:
  ```bash
  mkdir -p .claude/skills && cp -R "$REPO/claude/skills/registrar-handoff" .claude/skills/
  ```
  Crie `HANDOFF.md` e `DECISIONS.md` com os modelos de `registrar-handoff/modelos.md` e cole o bloco “Handoff entre agentes” no `AGENTS.md`. Se o projeto tem `CLAUDE.md`, cole o corpo de `claude/snippets/compartilhar-agents-md.md` no topo dele. Sem `CLAUDE.md`, o Claude Code v2.1.277+ já lê o `AGENTS.md` sozinho.
- **Invocar:** só manual: `/registrar-handoff` ao encerrar a sessão.
- **Testar:** numa sessão nova, `/context all` deve listar o `CLAUDE.md` em Memory files. Rode `/registrar-handoff`, abra outra sessão e peça “continue do último handoff”.
- **Cruzamento com a fonte 010:** sessões paralelas isoladas em worktrees (skill `usar-worktree`) são outra abordagem e não substituem o handoff sequencial desta fonte.


## Fonte 006 — skills, Tasks e Elicitation pelo MCP

- **O que faz:** a skill `usar-skills-pelo-mcp` ensina a achar e invocar skills que o próprio servidor ou conector MCP envia (`/servidor:skill`), a acompanhar um MCP task em `/tasks` e a responder o diálogo de Elicitation, com os limites oficiais (versão, planos, o que não vale). O guia `guias/skills-pelo-mcp.md` cobre o mesmo no app Claude. File Uploads fica só como aviso: ainda em rollout.
- **Instalar a skill (usuario):**
  ```bash
  mkdir -p ~/.claude/skills && cp -R "$REPO/claude/skills/usar-skills-pelo-mcp" ~/.claude/skills/
  ```
  O guia do app não se instala por cópia: abra `claude-app/guias/skills-pelo-mcp.md` e siga no app (destino `app-claude`).
- **Invocar:** `/usar-skills-pelo-mcp` quando for ligar um servidor que publica skills, ou deixe o Claude carregar a skill se a descrição combinar. A skill *do servidor* se invoca com `/servidor:skill`, não com este nome.
- **Testar:** no Claude Code v2.1.332+ (Pro/Max/Ultra, `/login`), conecte um servidor ou conector que publique skills; `/skills` deve listar `servidor:skill`; invoque uma skill inofensiva. Se houver Tasks ou Elicitation, acompanhe em `/tasks` (feche `/tasks` para ver o diálogo). No app, o fluxo é pelo conector. Ainda não testado; a fonte está `parcial`.


## Fonte 007 — proteger o prompt cache da sessão

- **O que faz:** a skill `cuidar-cache-da-sessao` ensina a fixar modelo, esforço e Fast mode no início, a usar `/rewind` (não `/compact`) para desfazer as últimas rodadas, e a compactar antes de uma pausa, enquanto o cache ainda vale (1 hora no plano). Registra o conflito com a fonte 001: `opusplan` quebra o cache a cada ida/volta do plan mode. O snippet `instrucoes-de-compact.md` é opcional, para colar no `CLAUDE.md`.
- **Cruzamento com a fonte 009:** o menu completo de `/rewind`, os atalhos e o que o checkpoint **não** restaura (Bash só, subagente; use Git) estão na skill `usar-rewind`. Esta fonte cobre só o lado do cache (`/rewind` preserva; `/compact` não).
- **Instalar a skill (usuario):**
  ```bash
  mkdir -p ~/.claude/skills && cp -R "$REPO/claude/skills/cuidar-cache-da-sessao" ~/.claude/skills/
  ```
  Opcional: cole o corpo de `claude/snippets/instrucoes-de-compact.md` no `~/.claude/CLAUDE.md` ou no `CLAUDE.md` do projeto.
- **Invocar:** `/cuidar-cache-da-sessao`, ou o Claude carrega sozinho quando você fala de cache, `/rewind`, `/compact` ou de trocar de modelo no meio da sessão.
- **Testar:** numa sessão nova, fixe o modelo no início, faça duas ou três rodadas, rode `/rewind` e confira que a conversa recuou. Noutra sessão, compare (em `/usage` ou no sinal de cache da sua versão) um `/model` no meio versus no início. Ainda não testado; a fonte está `parcial`.


## Fonte 008 — limpar a sessão (/clear, /context, @ na mensagem)

- **O que faz:** a skill `limpar-sessao` ensina `/clear` entre tarefas não relacionadas, `/context` no início de uma sessão nova e `@arquivo` na mensagem para anexar um arquivo conhecido. Distingue esse `@` do import no `CLAUDE.md` (fonte 004) e aponta `/rewind` e `/compact` para a fonte 007.
- **Instalar (usuario):**
  ```bash
  mkdir -p ~/.claude/skills && cp -R "$REPO/claude/skills/limpar-sessao" ~/.claude/skills/
  ```
- **Invocar:** `/limpar-sessao`, ou o Claude carrega sozinho ao mudar de tarefa, ao pedir o que está no contexto, ou ao citar um arquivo sem anexá-lo.
- **Testar:** numa sessão com histórico de outra tarefa, rode `/clear` e confira que o histórico saiu e o `CLAUDE.md` ficou; numa sessão nova, `/context` uma vez; num pedido, `@` um arquivo conhecido. Ainda não testado; a fonte está `parcial`.


## Fonte 009 — /rewind e checkpoints

- **O que faz:** a skill `usar-rewind` ensina o menu de `/rewind` (`/undo`, `/checkpoint`, `Esc` duas vezes): restaurar código e/ou conversa, ou resumir a partir de um ponto. Inclui os limites oficiais (arquivo só no Bash e a maior parte das edições de subagente não voltam; use Git) e o cruzamento com a 007 (rewind preserva o cache; `/compact` não).
- **Instalar (usuario):**
  ```bash
  mkdir -p ~/.claude/skills && cp -R "$REPO/claude/skills/usar-rewind" ~/.claude/skills/
  ```
- **Invocar:** `/usar-rewind`, ou o Claude carrega sozinho quando você quer desfazer edições, recuar a conversa ou pergunta se o rewind desfaz Bash ou subagente. O comando do Claude Code continua sendo `/rewind`.
- **Testar:** numa sessão, peça ao Claude para editar um arquivo, rode `/rewind` e confira as opções. Depois mude um arquivo **só** no Bash (sem o Claude tê-lo editado antes) e veja que o rewind não o restaura. Ainda não testado; a fonte está `parcial`.


## Fonte 010 — sessões paralelas com worktrees

- **O que faz:** a skill `usar-worktree` ensina `claude --worktree` (atalho `-w`) para sessões paralelas isoladas: padrão `.claude/worktrees/<nome>/`, ramo `worktree-<nome>`. Cobre confiança no workspace, `.gitignore`, `.worktreeinclude`, `EnterWorktree`, limpeza, retomada, isolamento, subagentes (`isolation: worktree`) e a diferença para a fonte 005 (handoff sequencial na mesma pasta).
- **Instalar (usuario):**
  ```bash
  mkdir -p ~/.claude/skills && cp -R "$REPO/claude/skills/usar-worktree" ~/.claude/skills/
  ```
- **Invocar:** `/usar-worktree`, ou o Claude carrega sozinho quando você quer sessões paralelas no mesmo repositório, retomar um worktree, isolar subagentes ou pergunta se isso substitui o handoff da fonte 005. O comando do Claude Code continua sendo `claude --worktree` / `-w`.
- **Testar:** num repositório git, rode `claude` uma vez (confiança), depois `claude --worktree teste-010` e confira `.claude/worktrees/teste-010/` e o ramo `worktree-teste-010`. Abra uma segunda sessão com outro nome; edite um arquivo só num worktree e veja que o checkout principal e o outro worktree não mudaram. Ao sair (sessão nomeada), observe o prompt de limpeza; retome com o ID impresso na saída. Ainda não testado; a fonte está `parcial`.

## Fonte 011 — hooks determinísticos

- **O que faz:** `proteger-arquivos.sh` (hook `PreToolUse`) bloqueia `Edit`/`Write` em `.env`, `package-lock.json` e `.git/` com exit 2; `bloco-formatar-prettier.json` (hook `PostToolUse`) roda o Prettier depois de cada edição. Ambos vêm dos exemplos oficiais. Amplia a fonte 004 (`CLAUDE.md` não é enforcement).
- **Instalar (projeto)**, na raiz do projeto (requer `jq`):
  ```bash
  mkdir -p .claude/hooks && cp "$REPO/claude/hooks/proteger-arquivos.sh" .claude/hooks/ && chmod +x .claude/hooks/proteger-arquivos.sh
  ```
  Mescle `claude/hooks/bloco-proteger-arquivos.json` (e, se quiser, `bloco-formatar-prettier.json`) no `.claude/settings.json`, sem substituir o arquivo.
- **Invocar:** automático; confira com `/hooks`.
- **Testar:** peça ao Claude para comentar o `.env`: deve ser bloqueado com `Blocked:`. Com o Prettier, peça uma linha mal indentada num JS e veja o arquivo reformatado. Ainda não testado; a fonte está `parcial`.

## Fonte 012 — `permissions.deny` e `/sandbox`

- **O que faz:** `deny-segredos.exemplo.json` barra `Read(./.env)`, `Read(./.env.local)` e `Read(./secrets/**)` em todo modo de permissão; `sandbox-estrito.exemplo.json` liga o sandbox sem a repetição fora dele.
- **Instalar:** mescle `claude/settings/deny-segredos.exemplo.json` em `.claude/settings.json` (projeto) e `claude/settings/sandbox-estrito.exemplo.json` em `~/.claude/settings.json` (usuario), ou rode `/sandbox` numa sessão. No Linux/WSL2, instale `bubblewrap` e `socat`.
- **Invocar:** automático; `/permissions` e `/sandbox` (aba Config) mostram o resultado.
- **Testar:** peça “abra o .env” e depois `cat .env`: os dois devem ser bloqueados. Com o sandbox, peça um comando que escreva fora do diretório de trabalho: deve falhar. Ainda não testado; a fonte está `parcial`.

## Fonte 013 — auto memory do Claude Code

- **O que faz:** a skill `usar-auto-memory` explica onde o Claude anota sozinho (`~/.claude/projects/<projeto>/memory/MEMORY.md`), o limite de 200 linhas / 25 KB, `/memory` para revisar e ligar/desligar, e quando usar `CLAUDE.md`, hook ou `HANDOFF.md`.
- **Instalar (usuario):**
  ```bash
  mkdir -p ~/.claude/skills && cp -R "$REPO/claude/skills/usar-auto-memory" ~/.claude/skills/
  ```
- **Invocar:** `/usar-auto-memory`, ou o Claude carrega sozinho quando você pergunta o que ele lembrou ou quer desligar a memória.
- **Testar:** diga “lembre que neste projeto uso pnpm”, veja “Saved 1 memory”, abra `/memory` → pasta da auto memory; numa sessão nova, pergunte qual gerenciador usar. Ainda não testado; a fonte está `parcial`.

## Fonte 014 — projetos no app com memória isolada (app Claude)

- **O que faz:** o guia `claude-app/guias/projetos-com-memoria-isolada.md` explica criar o projeto, isolar a memória com “Use account memory” e o conflito oficial entre Help Center e doc de Cowork sobre sincronização, com os dois lados.
- **Instalar (app-claude):** não há cópia. Abra o guia e siga no app.
- **Invocar:** no app, Projects → “+”; na página do projeto, Memory.
- **Testar:** seção “Como testar” do guia (inclui abrir noutro dispositivo para ver qual lado do conflito vale).

## Fonte 015 — incógnito versus Memory desligada (app Claude)

- **O que faz:** o guia `claude-app/guias/incognito-vs-memoria-desligada.md` compara o chat incógnito (fora do histórico, retido 30 dias) com desligar Memory no “+” (fica no histórico).
- **Instalar (app-claude):** não há cópia. Abra o guia e siga no app.
- **Invocar:** fantasma num chat novo fora de projeto, ou “+” → Memory antes da primeira mensagem.
- **Testar:** seção “Como testar” do guia.

## Fonte 016 — Research (app Claude)

- **O que faz:** o guia `claude-app/guias/usar-research.md` cobre requisitos (plano pago, busca web), como ligar, a aprovação automática dos conectores, o mobile só com web e o custo.
- **Instalar (app-claude):** não há cópia. Abra o guia e siga no app.
- **Invocar:** “+” → Research (indicador azul).
- **Testar:** seção “Como testar” do guia.

## Fonte 017 — bugs de lógica no Claude Code

- **O que faz:** a skill `encontrar-bugs-de-logica` ensina as duas técnicas simples do artigo da Anthropic: revisão agêntica (fonte + compilar/rodar testes, achado com PoC) e prova informal de correção em linguagem natural. Não começa por fuzzing ou execução simbólica com LLM.
- **Instalar (usuario):**
  ```bash
  mkdir -p ~/.claude/skills && cp -R "$REPO/claude/skills/encontrar-bugs-de-logica" ~/.claude/skills/
  ```
- **Invocar:** `/encontrar-bugs-de-logica`, ou o Claude carrega sozinho quando você pede uma revisão de bugs de lógica ou uma prova informal de invariante. Não há comando nativo do Claude Code com esse nome: a tarefa se descreve na sessão.
- **Testar:** num repositório de teste com uma invariante conhecida, peça a revisão (e, se couber, a prova informal) e confira se o Claude tenta compilar/rodar entradas e apresenta um PoC conferível. Ainda não testado; a fonte está `parcial`.

## Fonte 018 — delegar e revisar (Cline Delegate)

- **O que faz:** a skill `delegar-e-revisar` adapta, sem Cline, o padrão orquestrador–implementador: brief que se sustenta sozinho (`modelo-brief.md`), delegação a um subagente (opcionalmente com `isolation: worktree`) ou a uma sessão separada num worktree, revisão **sem confiar no auto-relato** (re-rodar as checagens e ler o diff), commit pelo orquestrador e filas de tarefas em sequência.
- **Instalar (usuario):**
  ```bash
  mkdir -p ~/.claude/skills && cp -R "$REPO/claude/skills/delegar-e-revisar" ~/.claude/skills/
  ```
- **Invocar:** `/delegar-e-revisar`, ou o Claude carrega sozinho quando você pede para delegar uma tarefa de código e revisar o resultado.
- **Testar:** numa tarefa pequena de um repositório de teste, escreva o brief pelo modelo, delegue a um subagente e confira se o Claude re-executa as checagens e lê o diff antes de comitar, e se o implementador não comita. Ainda não testado; a fonte está `parcial`.
- **Opcional, skill original do Cline (projeto ou usuario):** cópia sem alterações da skill `cline-delegate` de amElnagdy (MIT) em `claude/opcional/cline-delegate/`. Só para quem usa o Cline CLI (`cline` autenticado, chave de API própria; são dois agentes gastando). **`--auto-approve` vem ligado por padrão no modo act; `--plan` é a forma de rodar só em leitura.** Comando de cópia e avisos: [`claude/opcional/cline-delegate/README.md`](claude/opcional/cline-delegate/README.md). Para testar, comece por `--plan` numa tarefa de leitura; ainda não testado (não há `cline` nesta sessão).

## Fonte 019 — desviar I/O pesado (shunt, Claude Code puro)

- **O que faz:** a skill `desviar-io-pesado` ensina a tirar leitura de arquivo grande e boilerplate previsível do modelo principal. Hooks de projeto bloqueiam a leitura completa acima de 350 linhas (`Read` e `cat`/`less`/`more`; `head -N` e `tail -n 20` passam) e pedem o subagente `leitor-barato` (`model: haiku`). O `gerador-boilerplate` espelha um arquivo de referência. O Haiku ainda gasta cota; os 90% do post valem só para leitura em lote no plugin original (Portal/AiKA).
- **Instalar a skill e os subagentes (usuario):**
  ```bash
  mkdir -p ~/.claude/skills ~/.claude/agents
  cp -R "$REPO/claude/skills/desviar-io-pesado" ~/.claude/skills/
  cp "$REPO/claude/agents/leitor-barato.md" "$REPO/claude/agents/gerador-boilerplate.md" ~/.claude/agents/
  ```
- **Instalar os hooks (projeto, requer `jq`):** copie os scripts, `chmod +x`, e mescle `bloco-bloquear-leitura-grande.json` e `bloco-bloquear-cat-grande.json` no `.claude/settings.json` (não substitua o arquivo; os blocos trazem `onFailure: "block"`).
  ```bash
  mkdir -p .claude/hooks
  cp "$REPO/claude/hooks/bloquear-leitura-grande.sh" "$REPO/claude/hooks/bloquear-cat-grande.sh" .claude/hooks/
  chmod +x .claude/hooks/bloquear-leitura-grande.sh .claude/hooks/bloquear-cat-grande.sh
  ```
- **Invocar:** `/desviar-io-pesado`, ou o Claude carrega sozinho quando um hook bloqueia uma leitura grande ou você pede para resumir um arquivo longo / gerar boilerplate a partir de uma referência. Os hooks disparam sozinhos; confira com `/hooks`.
- **Testar os hooks (sem Claude Code):** num arquivo com mais de 350 linhas, o script deve sair 2 para leitura completa e 0 para leitura pontual. Exemplo (a partir do checkout, `$REPO`):
  ```bash
  seq 1 400 > /tmp/grande.txt
  echo '{"tool_input":{"file_path":"/tmp/grande.txt"}}' | "$REPO/claude/hooks/bloquear-leitura-grande.sh"; echo $?
  # esperado: mensagem Blocked: ... e código 2
  echo '{"tool_input":{"file_path":"/tmp/grande.txt","limit":20}}' | "$REPO/claude/hooks/bloquear-leitura-grande.sh"; echo $?
  # esperado: 0
  echo '{"tool_input":{"command":"head -100 /tmp/grande.txt"}}' | "$REPO/claude/hooks/bloquear-cat-grande.sh"; echo $?
  # esperado: 0 (leitura pontual; o hook original do shunt bloqueava este caso)
  echo '{"tool_input":{"command":"cat /tmp/grande.txt"}}' | "$REPO/claude/hooks/bloquear-cat-grande.sh"; echo $?
  # esperado: código 2
  ```
- **Testar no Claude Code:** instale skill, subagentes e hooks num projeto de teste, peça a leitura de um arquivo com mais de 350 linhas e confira o desvio ao `leitor-barato` (o arquivo inteiro não deve entrar na conversa principal). Depois peça um teste boilerplate a partir de uma referência e revise o arquivo gerado. Olhe `/usage` e `/context`. Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 020 — plugin oficial NetSuite SuiteCloud (Oracle)

- **O que faz:** a skill `usar-plugin-suitecloud` é um guia para as 8 skills do plugin `netsuite-suitecloud` da Oracle (não as copia): como instalar, quando usar cada uma e a ordem `analyze` → `convert` (`--dry-run`, `--annotated`) → `validate` → teste em sandbox da `netsuite-suitescript-upgrade`. Alvo sempre SuiteScript 2.1.
- **Instalar o guia (usuario):**
  ```bash
  mkdir -p ~/.claude/skills && cp -R "$REPO/claude/skills/usar-plugin-suitecloud" ~/.claude/skills/
  ```
- **Instalar o plugin da Oracle (no Claude Code):** `/plugin install netsuite-suitecloud@claude-plugins-official` e escolha o escopo (Project, se só os repositórios NetSuite precisam).
- **Invocar:** `/usar-plugin-suitecloud`; as skills da Oracle aparecem como `/netsuite-suitecloud:<skill>` (os exemplos da Oracle usam `/<skill>`).
- **Testar:** digite `/` e confira o nome com namespace; num script 1.0 de teste, rode `analyze`, depois `convert --dry-run` e `validate`, e compare com o checklist da fonte 021. Conflito a observar: o exemplo de `settings` da Oracle cita `netsuite-sdf-leading-practices` e `netsuite-suitescript-reference`, mas as skills reais são `netsuite-sdf-safe-guide` e `netsuite-suitescript-records-reference`. Ainda não testado; a fonte está `parcial`.

## Fonte 021 — processo oficial SuiteScript 1.0 → 2.1 (Oracle)

- **O que faz:** a skill `converter-suitescript-21` é o checklist do Oracle Help Center: estrutura (JSDoc, `define`, retorno), chamadas pelo mapa oficial (não é 1:1; 2.1 não chama 1.0), APIs sem mapeamento, registro de script, validação e sandbox. Vale com ou sem o plugin da fonte 020, e serve de conhecimento num projeto do app (fonte 023).
- **Instalar (usuario):**
  ```bash
  mkdir -p ~/.claude/skills && cp -R "$REPO/claude/skills/converter-suitescript-21" ~/.claude/skills/
  ```
- **Invocar:** `/converter-suitescript-21 <arquivo>`, ou o Claude carrega sozinho quando você pede para converter um SuiteScript.
- **Testar:** converta um script 1.0 pequeno e confira se o Claude segue a ordem, cita o mapa para cada `nlapi*`, lista as APIs sem mapeamento e termina com o que testar em sandbox. Conflito a observar: em script de servidor 2.0/2.x, a skill deve pedir teste das preferências 2.1 em sandbox **antes** de trocar a anotação. Ainda não testado; a fonte está `parcial`.

## Fonte 022 — instrução × hook para SuiteScript 2.1 (steering oficial)

- **O que faz:** pela doc oficial, CLAUDE.md, regra, skill e estilo são instrução; só hook garante. O hook `bloquear-nlapi-em-21` bloqueia gravar um `.js`/`.ts` que declara `@NApiVersion 2.1` e ainda tem `nlapi*`/`nlobj*`. A regra `regras-suitescript-21` carrega só nos arquivos de `FileCabinet/SuiteScripts/`. A skill `onde-persistir-instrucoes` decide onde guardar cada instrução. O trecho `claude-md-conversao-suitescript` vai no CLAUDE.md. O estilo `relatorio-conversao-ss21` fecha cada conversão com um relatório fixo.
- **Instalar a skill e o estilo (usuario):**
  ```bash
  mkdir -p ~/.claude/skills ~/.claude/output-styles
  cp -R "$REPO/claude/skills/onde-persistir-instrucoes" ~/.claude/skills/
  cp "$REPO/claude/output-styles/relatorio-conversao-ss21.md" ~/.claude/output-styles/
  ```
- **Instalar hook, regra e trecho (projeto, hook requer `jq`):** copie o script, `chmod +x`, mescle `bloco-bloquear-nlapi-em-21.json` no `.claude/settings.json` (não substitua; o bloco traz `onFailure: "block"`), copie a regra (ajuste os `paths` ao seu layout) e cole o trecho de [`claude/snippets/claude-md-conversao-suitescript.md`](claude/snippets/claude-md-conversao-suitescript.md) no `CLAUDE.md`.
  ```bash
  mkdir -p .claude/hooks .claude/rules
  cp "$REPO/claude/hooks/bloquear-nlapi-em-21.sh" .claude/hooks/ && chmod +x .claude/hooks/bloquear-nlapi-em-21.sh
  cp "$REPO/claude/rules/regras-suitescript-21.md" .claude/rules/
  ```
- **Invocar:** o hook dispara sozinho (confira com `/hooks`); a regra carrega quando o Claude mexe num arquivo que combina (confira com `/memory`); `/onde-persistir-instrucoes`; o estilo em `/config` ou `"outputStyle": "relatorio-conversao-ss21"`.
- **Testar o hook (sem Claude Code):**
  ```bash
  H="$REPO/claude/hooks/bloquear-nlapi-em-21.sh"
  jq -n --arg c $'/**\n * @NApiVersion 2.1\n */\ndefine([], () => { nlapiGetFieldValue("entity"); return {}; });' \
    '{tool_name:"Write",tool_input:{file_path:"/tmp/a.js",content:$c}}' | "$H"; echo $?
  # esperado: mensagem Blocked: ... e código 2
  jq -n --arg c $'/**\n * @NApiVersion 2.1\n */\ndefine(["N/record"], (record) => ({}));' \
    '{tool_name:"Write",tool_input:{file_path:"/tmp/b.js",content:$c}}' | "$H"; echo $?
  # esperado: 0 (2.1 limpo)
  jq -n --arg c $'/**\n * @NApiVersion 1.0\n */\nfunction f(){ nlapiLoadRecord("customer", 1); }' \
    '{tool_name:"Write",tool_input:{file_path:"/tmp/c.js",content:$c}}' | "$H"; echo $?
  # esperado: 0 (arquivo 1.0 sem anotação 2.1)
  ```
- **Testar no Claude Code:** num projeto de teste com hook, regra e trecho, peça para converter um script 1.0 e veja se o hook bloqueia quando a anotação vira 2.1 com `nlapi*` restante, se `/memory` mostra a regra ao abrir um arquivo de `FileCabinet/SuiteScripts/` e se o estilo fecha com o relatório. Limites conhecidos: comentário com `nlapi…` em arquivo 2.1 também bloqueia; `2.0`/`2.x` com `nlapi` passa. Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 023 — conector MCP oficial do NetSuite e projeto de conversão (app Claude e Claude Code)

- **O que faz:** o guia [`claude-app/guias/conector-netsuite-e-projeto-de-conversao.md`](claude-app/guias/conector-netsuite-e-projeto-de-conversao.md) explica os pré-requisitos (papel **não-Administrador** dedicado, de preferência em sandbox), como conectar no app e no Claude Code, e um Projeto do app só para conversão com memória isolada (fonte 014). **As ferramentas do conector podem criar, atualizar e transformar registros**; use-o só para consultar metadados e confira cada escrita antes de aprovar.
- **Instalar (configuracoes / app-claude):** siga o guia no app (Add connectors, ou Settings › Connectors › Add custom connector). No Claude Code:
  ```bash
  claude mcp add --transport http netsuite https://<accountid>.suitetalk.api.netsuite.com/services/mcp/v1/all
  ```
  e rode `/mcp` para o OAuth.
- **Testar:** no sandbox, com o papel dedicado, conecte e peça uma consulta SuiteQL de leitura; anote qual URL funcionou (a FAQ manda `/all`; a página de conexão mostra `…/suiteapp/com.netsuite.mcpstandardtools`) e se o registro de integração precisou ser habilitado à mão. Não peça escrita. Ainda não testado (sem conta NetSuite nesta sessão); a fonte está `parcial`.

## Fonte 024 — bloquear deploy, upload e setup do SuiteCloud

- **O que faz:** o hook `bloquear-deploy-suitecloud` sai 2 em `suitecloud project:deploy` sem `--dryrun`, em `file:upload` e em `account:setup`/`account:setup:ci`. O bloco também traz `permissions.deny` para upload e setup.
- **Instalar (projeto, requer `jq`):** copie o script, `chmod +x` e mescle `bloco-bloquear-deploy-suitecloud.json` no `.claude/settings.json` (não substitua).
  ```bash
  mkdir -p .claude/hooks
  cp "$REPO/claude/hooks/bloquear-deploy-suitecloud.sh" .claude/hooks/ && chmod +x .claude/hooks/bloquear-deploy-suitecloud.sh
  ```
- **Invocar:** dispara sozinho; confira com `/hooks`.
- **Testar:** sem Claude Code, com JSON simulado:
  ```bash
  H="$REPO/claude/hooks/bloquear-deploy-suitecloud.sh"
  echo '{"tool_input":{"command":"suitecloud project:deploy"}}' | "$H"; echo $?   # 2
  echo '{"tool_input":{"command":"suitecloud project:deploy --dryrun"}}' | "$H"; echo $?   # 0
  echo '{"tool_input":{"command":"npx suitecloud file:upload --paths /SuiteScripts/a.js"}}' | "$H"; echo $?   # 2
  echo '{"tool_input":{"command":"suitecloud account:setup:ci"}}' | "$H"; echo $?   # 2
  echo '{"tool_input":{"command":"suitecloud project:validate --json"}}' | "$H"; echo $?   # 0
  ```
  Limite: casa só o texto do comando. Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 025 — negar escrita do conector MCP NetSuite (inativo até confirmar)

- **O que faz:** fragmento `permissions.deny` para as ferramentas MCP que criam e alteram registros. **Sai inativo:** o servidor `TROQUE-PELO-NOME-DO-SERVIDOR` não existe, e os nomes `ns_*` vêm de guia comunitário.
- **Instalar (projeto):** rode `/mcp`, abra o servidor NetSuite e anote o nome do servidor e das ferramentas de escrita. Troque no fragmento e mescle o `deny` em `.claude/settings.json`. **Confirmar com /mcp antes de ativar.**
- **Invocar:** não há invocação; o deny vale em todo modo de permissão.
- **Testar:** depois de ativar, peça ao Claude para criar um registro de teste no sandbox: a ferramenta deve sumir ou ser negada; uma consulta de metadados deve continuar funcionando. Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 026 — governança (usage units) de SuiteScript

- **O que faz:** a skill `revisar-governanca-suitescript` custeia o script pelas tabelas oficiais (sem números de memória) e devolve uma tabela de riscos; a regra `governanca-suitescript` lembra o essencial nos arquivos de `FileCabinet/SuiteScripts/`.
- **Instalar (skill usuario; regra projeto):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/claude/skills/revisar-governanca-suitescript" ~/.claude/skills/
  ```
  Regra: `mkdir -p .claude/rules && cp "$REPO/claude/rules/governanca-suitescript.md" .claude/rules/` (ajuste os `paths`).
- **Invocar:** `/revisar-governanca-suitescript caminho/do/script.js`, ou deixe o Claude chamar ao converter.
- **Testar:** peça a revisão de um script com `record.load` + `save` num laço e veja se a skill aponta `submitFields`/Map/Reduce e cita a tabela. Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 027 — subagente revisor de governança

- **O que faz:** o subagente `revisor-governanca` lê o script convertido e devolve uma tabela de riscos de unidades. Não edita (só `Read, Grep, Glob`).
- **Instalar (usuario):**
  ```bash
  mkdir -p ~/.claude/agents
  cp "$REPO/claude/agents/revisor-governanca.md" ~/.claude/agents/
  ```
- **Invocar:** "use o revisor-governanca em FileCabinet/SuiteScripts/x.js" ou `/agents`.
- **Testar:** num script com `record.load` em laço, confira se a tabela aponta a linha e cita a tabela oficial. Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 028 — subagente de inventário de scripts (só ideia)

- **O que faz:** o subagente `inventariar-suitescripts` monta a tabela `arquivo | versão | tipo | nlapi* | risco` para o HANDOFF.md. O pacote npm citado na fonte **não** é instalado.
- **Instalar (usuario):**
  ```bash
  mkdir -p ~/.claude/agents
  cp "$REPO/claude/agents/inventariar-suitescripts.md" ~/.claude/agents/
  ```
- **Invocar:** "use o inventariar-suitescripts em FileCabinet/SuiteScripts".
- **Testar:** num projeto com scripts 1.0 e 2.x misturados, confira se as linhas de `nlapi` batem com `grep -n nlapi`. Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 029 — ESLint SuiteScript como feedback (PostToolUse)

- **O que faz:** depois de cada `Write`/`Edit` em `.js`/`.ts`, o hook `rodar-eslint-suitescript` roda `node_modules/.bin/eslint` do projeto; se o lint falhar, sai 2 e o Claude vê o erro. Sem ESLint no projeto, não faz nada.
- **Instalar (projeto, requer `jq`):** instale o lint (é escolha sua; o repositório não instala nada) e o hook, e mescle o bloco no `.claude/settings.json`.
  ```bash
  npm install --save-dev eslint eslint-plugin-suitescript   # configure eslint.config.js conforme o README do plugin
  mkdir -p .claude/hooks
  cp "$REPO/claude/hooks/rodar-eslint-suitescript.sh" .claude/hooks/ && chmod +x .claude/hooks/rodar-eslint-suitescript.sh
  ```
- **Invocar:** dispara sozinho; confira com `/hooks`.
- **Testar:** sem Claude Code, com um ESLint falso:
  ```bash
  H="$REPO/claude/hooks/rodar-eslint-suitescript.sh"; P=$(mktemp -d); mkdir -p "$P/node_modules/.bin"
  printf '#!/bin/bash\ngrep -q BAD "${@: -1}" && { echo "1:1 error fake"; exit 1; }; exit 0\n' > "$P/node_modules/.bin/eslint"; chmod +x "$P/node_modules/.bin/eslint"
  echo "BAD();" > "$P/a.js"; echo "ok();" > "$P/b.js"
  echo "{\"tool_input\":{\"file_path\":\"$P/a.js\"}}" | CLAUDE_PROJECT_DIR="$P" "$H"; echo $?   # 2
  echo "{\"tool_input\":{\"file_path\":\"$P/b.js\"}}" | CLAUDE_PROJECT_DIR="$P" "$H"; echo $?   # 0
  echo "{\"tool_input\":{\"file_path\":\"$P/a.js\"}}" | CLAUDE_PROJECT_DIR=/tmp "$H"; echo $?   # 0 (sem eslint no projeto)
  ```
  Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 030 — compatibilidade 2.0/2.x × 2.1 (só guia)

- **O que faz:** a skill `checar-compat-suitescript` explica como avaliar o plugin `eslint-plugin-suitescript-compat` (0.x, não auditado) num branch. **Não instala nada.**
- **Instalar (usuario):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/claude/skills/checar-compat-suitescript" ~/.claude/skills/
  ```
- **Invocar:** `/checar-compat-suitescript`.
- **Testar:** leia a skill e siga os passos num branch de teste; compare com revisão manual. Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 031 — testes Jest com os stubs oficiais da Oracle

- **O que faz:** a skill `testar-suitescript-jest` monta Jest com `@oracle/suitecloud-unit-testing` e exige `npx jest` verde antes de "pronto". Registra o conflito Node 22 × 24.
- **Instalar (usuario):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/claude/skills/testar-suitescript-jest" ~/.claude/skills/
  ```
- **Invocar:** `/testar-suitescript-jest` ou deixe o Claude chamar ao converter.
- **Testar:** num projeto de teste, rode a skill e confira se `npx jest` executa com os stubs. Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 032 — tipos TypeScript e proteção do JS compilado

- **O que faz:** o hook `proteger-js-compilado` bloqueia `Write`/`Edit` de `.js` em `FileCabinet/SuiteScripts/` quando há `tsconfig.json` na raiz; o Claude edita o `.ts`.
- **Instalar (projeto, requer `jq`):**
  ```bash
  npm install --save-dev typescript @hitc/netsuite-types   # opcional, escolha sua
  mkdir -p .claude/hooks
  cp "$REPO/claude/hooks/proteger-js-compilado.sh" .claude/hooks/ && chmod +x .claude/hooks/proteger-js-compilado.sh
  ```
  Mescle `bloco-proteger-js-compilado.json` no `.claude/settings.json`.
- **Invocar:** dispara sozinho; confira com `/hooks`.
- **Testar:** sem Claude Code:
  ```bash
  H="$REPO/claude/hooks/proteger-js-compilado.sh"; P=$(mktemp -d)
  echo "{\"tool_input\":{\"file_path\":\"$P/FileCabinet/SuiteScripts/a.js\"}}" | CLAUDE_PROJECT_DIR="$P" "$H"; echo $?   # 0 (sem tsconfig.json)
  touch "$P/tsconfig.json"
  echo "{\"tool_input\":{\"file_path\":\"$P/FileCabinet/SuiteScripts/a.js\"}}" | CLAUDE_PROJECT_DIR="$P" "$H"; echo $?   # 2
  echo "{\"tool_input\":{\"file_path\":\"$P/ts/a.ts\"}}" | CLAUDE_PROJECT_DIR="$P" "$H"; echo $?   # 0
  ```
  Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 033 — CI SuiteCloud no GitHub Actions (M2M)

- **O que faz:** a skill `ci-suitecloud-github` explica a autenticação M2M e o modelo `modelo-workflow.yml` roda Jest, ESLint, validate e deploy `--dryrun` contra sandbox.
- **Instalar (skill usuario; workflow projeto):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/claude/skills/ci-suitecloud-github" ~/.claude/skills/
  ```
  Workflow: `mkdir -p .github/workflows && cp "$REPO/claude/skills/ci-suitecloud-github/modelo-workflow.yml" .github/workflows/suitecloud-ci.yml`, depois crie os secrets `SUITECLOUD_CI_PASSKEY` e `SUITECLOUD_CREDENTIALS_P12_B64` (sandbox).
- **Invocar:** `/ci-suitecloud-github`.
- **Testar:** abra um PR num repositório de teste e veja os passos; `actionlint` ajuda a checar o YAML. Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 034 — validar projeto SuiteCloud sob demanda

- **O que faz:** a skill `validar-projeto-suitecloud` só roda quando chamada; confirma o auth ID de sandbox, roda `project:validate --json` e resume os erros.
- **Instalar (usuario):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/claude/skills/validar-projeto-suitecloud" ~/.claude/skills/
  ```
- **Invocar:** `/validar-projeto-suitecloud` (o Claude não chama sozinho).
- **Testar:** num projeto SDF com auth ID de sandbox, chame a skill e confira o resumo contra o JSON bruto. Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 035 — revisar PRs com a Claude Code GitHub Action

- **O que faz:** a skill `revisar-pr-com-claude-action` guia a instalação da action e o workflow de revisão automática, usando o CLAUDE.md e as regras de conversão do repositório.
- **Instalar (skill usuario; workflow projeto):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/claude/skills/revisar-pr-com-claude-action" ~/.claude/skills/
  ```
- **Invocar:** `/revisar-pr-com-claude-action`.
- **Testar:** num repositório de teste, abra um PR com um `nlapi` restante em arquivo 2.1 e veja se a revisão aponta. Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 036 — memória de sessão com SessionStart e PreCompact

- **O que faz:** `reinjetar-handoff` devolve o começo do `HANDOFF.md` como `additionalContext` ao retomar ou compactar; `instrucoes-precompact` imprime o que a compactação deve preservar (de `.claude/instrucoes-compactacao.md` ou um texto padrão).
- **Instalar (projeto, `reinjetar-handoff` requer `jq`):**
  ```bash
  mkdir -p .claude/hooks
  cp "$REPO/claude/hooks/reinjetar-handoff.sh" "$REPO/claude/hooks/instrucoes-precompact.sh" .claude/hooks/
  chmod +x .claude/hooks/reinjetar-handoff.sh .claude/hooks/instrucoes-precompact.sh
  ```
  Mescle `bloco-memoria-de-sessao.json` no `.claude/settings.json`.
- **Invocar:** disparam sozinhos em `/resume`, `/compact` e na compactação automática; confira com `/hooks`.
- **Testar:** sem Claude Code:
  ```bash
  A="$REPO/claude/hooks/reinjetar-handoff.sh"; B="$REPO/claude/hooks/instrucoes-precompact.sh"; P=$(mktemp -d)
  printf "# Handoff\n- convertidos: a.js\n" > "$P/HANDOFF.md"
  echo "{}" | CLAUDE_PROJECT_DIR="$P" "$A" | jq -r .hookSpecificOutput.hookEventName   # SessionStart
  head -c 20000 /dev/zero | tr "\0" x > "$P/big.md"; echo "{}" | CLAUDE_PROJECT_DIR="$P" HANDOFF_ARQUIVO="$P/big.md" "$A" | jq -r .hookSpecificOutput.additionalContext | wc -c   # < 10000
  echo "{}" | CLAUDE_PROJECT_DIR="$P" "$B"; echo $?   # instruções padrão e 0
  mkdir -p "$P/.claude"; echo "Preserve X" > "$P/.claude/instrucoes-compactacao.md"; echo "{}" | CLAUDE_PROJECT_DIR="$P" "$B"   # Preserve X
  ```
  Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 037 — lições aprendidas importadas no CLAUDE.md

- **O que faz:** o trecho `claude-md-licoes-aprendidas` importa `@licoes-aprendidas.md` e manda o Claude registrar erro repetido.
- **Instalar (projeto):** cole o bloco de [`claude/snippets/claude-md-licoes-aprendidas.md`](claude/snippets/claude-md-licoes-aprendidas.md) no `CLAUDE.md` e crie `licoes-aprendidas.md` vazio na raiz.
- **Invocar:** não há invocação; carrega com o CLAUDE.md (confira com `/memory`).
- **Testar:** corrija o mesmo erro duas vezes e veja se o Claude acrescenta a linha. Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 038 — log do que carregou (InstructionsLoaded)

- **O que faz:** o hook `registrar-instrucoes-carregadas` anota cada CLAUDE.md ou regra carregada em `.claude/instrucoes-carregadas.log` (adicione ao `.gitignore`).
- **Instalar (projeto, requer `jq`):**
  ```bash
  mkdir -p .claude/hooks
  cp "$REPO/claude/hooks/registrar-instrucoes-carregadas.sh" .claude/hooks/ && chmod +x .claude/hooks/registrar-instrucoes-carregadas.sh
  ```
  Mescle `bloco-registrar-instrucoes-carregadas.json` no `.claude/settings.json`.
- **Invocar:** dispara sozinho; leia o log.
- **Testar:** sem Claude Code:
  ```bash
  H="$REPO/claude/hooks/registrar-instrucoes-carregadas.sh"; P=$(mktemp -d)
  echo '{"hook_event_name":"InstructionsLoaded","file_path":"/p/.claude/rules/r.md","memory_type":"Project","load_reason":"path_glob_match","trigger_file_path":"/p/a.js"}' | CLAUDE_PROJECT_DIR="$P" "$H"; echo $?   # 0
  cat "$P/.claude/instrucoes-carregadas.log"   # hora, path_glob_match, Project, /p/.claude/rules/r.md, /p/a.js
  ```
  Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 039 — subagente revisor com memória de projeto

- **O que faz:** o subagente `revisor-conversao-memoria` (`memory: project`) revisa conversões e acumula padrões da base em `.claude/agent-memory/revisor-conversao-memoria/`.
- **Instalar (usuario; memória no projeto):**
  ```bash
  mkdir -p ~/.claude/agents
  cp "$REPO/claude/agents/revisor-conversao-memoria.md" ~/.claude/agents/
  ```
- **Invocar:** "use o revisor-conversao-memoria em x.js e consulte sua memória".
- **Testar:** revise dois scripts com o mesmo defeito em sessões diferentes e veja se o segundo aparece como "já visto"; confira com `git status` que nada fora da memória mudou. Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 040 — regra de consultas paginadas

- **O que faz:** a regra `consultas-suitescript` lembra os limites oficiais de `runPaged` e as boas práticas de consulta nos arquivos de `FileCabinet/SuiteScripts/`.
- **Instalar (projeto):**
  ```bash
  mkdir -p .claude/rules
  cp "$REPO/claude/rules/consultas-suitescript.md" .claude/rules/   # ajuste os paths
  ```
- **Invocar:** carrega sozinha ao mexer num arquivo que combina (confira com `/memory`).
- **Testar:** peça uma consulta que lê 5.000 registros e veja se o Claude usa `runPaged` com `ORDER BY` único. Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 041 — ferramentas próprias CustomTool para o conector NetSuite

- **O que faz:** o guia [`claude-app/guias/ferramentas-customtool-netsuite.md`](claude-app/guias/ferramentas-customtool-netsuite.md) explica como expor ao Claude só ferramentas de leitura escritas por você.
- **Instalar (app-claude; código em projeto SDF):** não há arquivo para copiar; siga o guia e as páginas da Oracle num projeto SDF de sandbox.
- **Invocar:** no app ou no Claude Code, pelas ferramentas do conector.
- **Testar:** no sandbox, crie uma ferramenta de consulta e peça ao Claude para usá-la. Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 042 — plugin code-modernization na conversão

- **O que faz:** a skill `modernizar-com-prova` guia o uso do plugin oficial na conversão, com módulo-piloto, alvo 2.1 no brief e prova executável no verify.
- **Instalar (usuario):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/claude/skills/modernizar-com-prova" ~/.claude/skills/
  ```
- **Invocar:** `/modernizar-com-prova`; o plugin em `/code-modernization:modernize`.
- **Testar:** num módulo pequeno, rode o fluxo e confira o `analysis/` e se o legado ficou intocado (`git status`). Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 043 — suitescript-verify (experimental, só guia)

- **O que faz:** a skill `verificar-em-sandbox` explica o que o pacote promete e como avaliá-lo com segurança. **Não instala nada.**
- **Instalar (usuario):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/claude/skills/verificar-em-sandbox" ~/.claude/skills/
  ```
- **Invocar:** `/verificar-em-sandbox` (sob demanda).
- **Testar:** leia a skill; se for avaliar, siga os passos num sandbox descartável. Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 044 — instruções de Projeto para conversão SuiteScript

- **O que faz:** [`claude-app/projetos/instrucoes-conversao-suitescript.md`](claude-app/projetos/instrucoes-conversao-suitescript.md) traz o texto para colar nas instruções de um Projeto e a lista de arquivos de conhecimento.
- **Instalar (projeto-claudeai):** no claude.ai, crie um Projeto, cole o bloco `text` nas instruções e suba os arquivos de conhecimento sugeridos.
- **Invocar:** converse dentro do Projeto.
- **Testar:** peça a conversão de um script 1.0 curto e confira se a resposta segue as regras (tipo, limite, lista de APIs, o que testar). Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 045 — esqueletos SuiteScript 2.1 por tipo

- **O que faz:** a skill `modelos-suitescript-21` dá esqueletos mínimos com as tags e entry points válidos por tipo de script.
- **Instalar (usuario):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/claude/skills/modelos-suitescript-21" ~/.claude/skills/
  ```
- **Invocar:** `/modelos-suitescript-21` ou deixe o Claude chamar ao criar um script.
- **Testar:** peça um Map/Reduce novo e confira as tags e os quatro entry points; faça upload no sandbox. Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 046 — /goal: condição de conclusão que mantém o Claude trabalhando

- **O que faz:** a skill `usar-goal` ajuda a escrever uma condição de `/goal` que a saída do Claude consegue provar, com limite de turnos.
- **Instalar (usuario):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/claude/skills/usar-goal" ~/.claude/skills/
  ```
- **Invocar:** `/usar-goal` ou deixe o Claude chamar quando você pedir "continue até…".
- **Testar:** rode `/goal todos os testes em test/ passam e você colou a saída, ou pare após 10 turnos` num projeto com testes. Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 047 — Diagnosticar configuração que não pegou: /context, /memory, /hooks, /mcp, /doctor

- **O que faz:** a skill `diagnosticar-config` segue o roteiro oficial para descobrir se uma instrução não carregou ou carregou e é ignorada.
- **Instalar (usuario):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/claude/skills/diagnosticar-config" ~/.claude/skills/
  ```
- **Invocar:** `/diagnosticar-config` ou "por que você ignorou X?".
- **Testar:** coloque uma regra com `paths` errado e veja se o roteiro aponta que ela não aparece em `/context`. Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 048 — status line com contexto e custo

- **O que faz:** o script `linha-status` mostra `[modelo] ctx N% | US$ custo | branch` na status line. Custo estimado.
- **Instalar (usuario, requer `jq`):**
  ```bash
  cp "$REPO/claude/statusline/linha-status.sh" ~/.claude/ && chmod +x ~/.claude/linha-status.sh
  ```
  Mescle o bloco de [`claude/statusline/README.md`](claude/statusline/README.md) no `~/.claude/settings.json`.
- **Invocar:** aparece sozinha embaixo do prompt.
- **Testar:** sem Claude Code:
  ```bash
  H="$REPO/claude/statusline/linha-status.sh"
  echo '{"model":{"display_name":"Opus"},"context_window":{"used_percentage":42.7},"cost":{"total_cost_usd":1.234},"workspace":{"current_dir":"'"$REPO"'"}}' | "$H"
  echo "{}" | "$H"
  ```
  Esperado: `[Opus] ctx 42% | US$ 1.23 | <branch>` e `[?] ctx 0% | US$ 0.00` (mais o branch, se o diretório atual for um repositório git). Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 049 — Configurar o Claude Code para repositório grande ou monorepo

- **O que faz:** a skill `configurar-repo-grande` escolhe e escreve os ajustes oficiais para monorepo ou base com muito código gerado.
- **Instalar (usuario):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/claude/skills/configurar-repo-grande" ~/.claude/skills/
  ```
- **Invocar:** `/configurar-repo-grande` ou "o Claude está lendo pacote errado".
- **Testar:** num monorepo, aplique `claudeMdExcludes` e confira em `/context` que o CLAUDE.md excluído sumiu. Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 050 — Plugin oficial security-guidance: o Claude revisa as próprias mudanças por vulnerabilidade

- **O que faz:** a skill `usar-security-guidance` explica instalação, requisitos e custo do plugin oficial.
- **Instalar (usuario):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/claude/skills/usar-security-guidance" ~/.claude/skills/
  ```
- **Invocar:** `/usar-security-guidance`.
- **Testar:** instale o plugin num repositório de teste e peça um trecho com `innerHTML =` para ver o aviso. Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 051 — Plugin hookify: transformar um comportamento indesejado em hook com uma frase

- **O que faz:** a skill `usar-hookify` explica como criar, listar e desligar regras do plugin oficial.
- **Instalar (usuario):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/claude/skills/usar-hookify" ~/.claude/skills/
  ```
- **Invocar:** `/usar-hookify`.
- **Testar:** instale o plugin, rode `/hookify Avise quando eu usar rm -rf` e confira o arquivo criado e o aviso. Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 052 — Plugin claude-md-management: auditar o CLAUDE.md e capturar lições da sessão

- **O que faz:** a skill `manter-claude-md` explica quando usar cada ferramenta do plugin e como revisar o que ele grava.
- **Instalar (usuario):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/claude/skills/manter-claude-md" ~/.claude/skills/
  ```
- **Invocar:** `/manter-claude-md`.
- **Testar:** instale o plugin, peça "audite meus CLAUDE.md" e revise as sugestões antes de aceitar. Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 053 — /code-review local com REVIEW.md e /eval-builder para afinar a revisão

- **O que faz:** a skill `revisar-com-code-review` guia o `/code-review` local, o `REVIEW.md` (modelo incluído) e o `/eval-builder`.
- **Instalar (usuario):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/claude/skills/revisar-com-code-review" ~/.claude/skills/
  ```
  Modelo de `REVIEW.md`: `cp "$REPO/claude/skills/revisar-com-code-review/modelo-review.md" ./REVIEW.md` (projeto; commitar na branch padrão).
- **Invocar:** `/revisar-com-code-review`; o review em `/code-review`.
- **Testar:** commite o `REVIEW.md` na branch padrão, rode `git fetch` e `/code-review` numa branch com `nlapi` em arquivo 2.1. Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 054 — /fewer-permission-prompts e /update-config: menos pedidos de permissão, com revisão

- **O que faz:** a skill `reduzir-prompts-permissao` explica as duas skills embutidas e como revisar o que elas gravam.
- **Instalar (usuario):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/claude/skills/reduzir-prompts-permissao" ~/.claude/skills/
  ```
- **Invocar:** `/reduzir-prompts-permissao`.
- **Testar:** rode `/fewer-permission-prompts` num projeto com histórico e confira o diff do `.claude/settings.json` antes de aceitar. Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 055 — Escolher o modo de permissão e configurar o Auto mode

- **O que faz:** a skill `escolher-modo-permissao` ajuda a escolher o modo e a configurar o ambiente confiável do Auto mode.
- **Instalar (usuario):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/claude/skills/escolher-modo-permissao" ~/.claude/skills/
  ```
- **Invocar:** `/escolher-modo-permissao`.
- **Testar:** rode `/status` e confira o modo inicial; troque com Shift+Tab e veja o que deixa de perguntar. Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 056 — /loop e tarefas agendadas: sessão, desktop e nuvem

- **O que faz:** a skill `agendar-tarefas` escolhe entre `/loop`, tarefa do Desktop e tarefa na nuvem e lembra os limites de cada uma.
- **Instalar (usuario):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/claude/skills/agendar-tarefas" ~/.claude/skills/
  ```
- **Invocar:** `/agendar-tarefas` ou "fique de olho no build a cada 5 minutos".
- **Testar:** rode `/loop 5m confira se o build terminou` e depois peça para cancelar. Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 057 — Dynamic workflows: muitos subagentes guiados por um script reexecutável

- **O que faz:** a skill `usar-workflows-dinamicos` explica quando um workflow compensa e como aprovar, acompanhar e salvar.
- **Instalar (usuario):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/claude/skills/usar-workflows-dinamicos" ~/.claude/skills/
  ```
- **Invocar:** `/usar-workflows-dinamicos`.
- **Testar:** peça um workflow pequeno (auditar 5 arquivos), aprove o plano e acompanhe em `/workflows`. Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 058 — /batch: mudança em larga escala em paralelo, uma worktree por unidade

- **O que faz:** a skill `usar-batch` ajuda a decidir se a tarefa cabe no `/batch` e a escrever a instrução.
- **Instalar (usuario):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/claude/skills/usar-batch" ~/.claude/skills/
  ```
- **Invocar:** `/usar-batch`; o comando em `/batch <instrução>`.
- **Testar:** num repositório de teste, `/batch converta para 2.1 os scripts de src/legado/` e revise o plano antes de aprovar. Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 059 — Agent view: um painel para sessões em segundo plano

- **O que faz:** a skill `usar-agent-view` resume como abrir o painel, mandar sessões ao fundo e copiar uma conversa.
- **Instalar (usuario):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/claude/skills/usar-agent-view" ~/.claude/skills/
  ```
- **Invocar:** `/usar-agent-view`.
- **Testar:** rode `claude agents`, despache uma tarefa curta e anexe com `Enter`. Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 060 — Gerenciar sessões: retomar, nomear, retomar por PR, /recap e /btw

- **O que faz:** a skill `gerenciar-sessoes` lembra como retomar, nomear e consultar sessões sem poluir o contexto.
- **Instalar (usuario):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/claude/skills/gerenciar-sessoes" ~/.claude/skills/
  ```
- **Invocar:** `/gerenciar-sessoes`.
- **Testar:** feche uma sessão, rode `claude --continue` e depois `/recap`. Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 061 — Medir o custo de contexto das skills e o uso: /skill-doctor, /insights, /stats

- **O que faz:** a skill `medir-custo-de-skills` explica as ferramentas para medir custo de skills e uso antes de crescer o pacote.
- **Instalar (usuario):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/claude/skills/medir-custo-de-skills" ~/.claude/skills/
  ```
- **Invocar:** `/medir-custo-de-skills`.
- **Testar:** rode `/skill-doctor` e anote as skills mais caras e menos usadas. Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 062 — /autocompact: escolher quando a compactação automática acontece

- **O que faz:** a skill `ajustar-autocompact` explica onde definir a janela de auto-compactação e o efeito no custo.
- **Instalar (usuario):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/claude/skills/ajustar-autocompact" ~/.claude/skills/
  ```
- **Invocar:** `/ajustar-autocompact`.
- **Testar:** rode `/autocompact 300k`, confira o valor salvo e volte com `/autocompact auto`. Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 063 — esqueleto de plugin + marketplace

- **O que faz:** guia e manifestos-exemplo para, no futuro, instalar o pacote com `/plugin`. **Inativo:** nada é lido pelo Claude Code.
- **Instalar (repo):** nada a instalar agora. Se Alexandre decidir: criar `.claude-plugin/marketplace.json` a partir de [`marketplace.exemplo.json`](claude/opcional/plugin-esqueleto/marketplace.exemplo.json) e a pasta do plugin a partir de [`plugin.exemplo.json`](claude/opcional/plugin-esqueleto/plugin.exemplo.json).
- **Invocar:** `/plugin marketplace add AlexandreD3v/claudinhomelhorias` (só depois de aplicado).
- **Testar:** num clone de teste, monte a estrutura e rode `claude plugin validate .`. Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 064 — Tool search do MCP: definições de ferramentas carregadas sob demanda

- **O que faz:** a skill `entender-tool-search-mcp` explica como o tool search afeta o contexto e quando ele não vale.
- **Instalar (usuario):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/claude/skills/entender-tool-search-mcp" ~/.claude/skills/
  ```
- **Invocar:** `/entender-tool-search-mcp`.
- **Testar:** compare `/context` com e sem `ENABLE_TOOL_SEARCH=false` numa sessão com vários servidores. Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 065 — Plugin typescript-lsp: diagnósticos e ir-para-definição em .ts e .js

- **O que faz:** a skill `usar-typescript-lsp` explica instalação e teste do plugin de inteligência de código para TS/JS.
- **Instalar (usuario):**
  ```bash
  mkdir -p ~/.claude/skills
  cp -R "$REPO/claude/skills/usar-typescript-lsp" ~/.claude/skills/
  ```
- **Invocar:** `/usar-typescript-lsp`.
- **Testar:** peça ao Claude para introduzir e corrigir um erro de tipo num `.ts` e veja o diagnóstico na conversa. Ainda não testado na sessão; a fonte está `parcial`.

## Fonte 066 — Kit de medição (M1–M14)

Mede se as outras fontes funcionam: linha de base, corpus, avaliador, relatório e sinais oficiais. Visão geral: [`medicao/README.md`](medicao/README.md). Nada rodou contra o Claude Code real; os testes abaixo usam dados simulados ou um `claude` falso. **Custo:** `/insights` e `/eval-builder` gastam cota do plano; `--bare` usa API key paga. `$REPO` = caminho deste repositório.

### M8 — OTel local (inativo)

- **O que faz:** liga a telemetria oficial do Claude Code para um Collector na sua máquina, que grava métricas (custo, tokens) e eventos (compactações, bloqueios de hook, skills) em arquivo. Sem gravar o texto dos pedidos.
- **Instalar (usuario + repo):** mescle [`claude/settings/telemetria-local.exemplo.json`](claude/settings/telemetria-local.exemplo.json) no `~/.claude/settings.json` (settings de projeto não valem para essas variáveis) e siga [`medicao/otel/README.md`](medicao/otel/README.md). Para ligar, troque `"0"` por `"1"`.
- **Invocar:** nada; cada sessão envia sozinha.
- **Testar:** sem Claude Code, só a sintaxe:
  ```bash
jq -e .env "$REPO/claude/settings/telemetria-local.exemplo.json" >/dev/null && echo json-ok
python3 -c "import yaml,sys; [yaml.safe_load(open(f)) for f in sys.argv[1:]]; print('yaml-ok')" "$REPO"/medicao/otel/*.y*ml
```
  Esperado: `json-ok` e `yaml-ok`. Com Docker e telemetria ligada, `dados/metricas.jsonl` deve ganhar `claude_code.session.count` ao abrir uma sessão. Não testado.

### M5 — hook de sinais

- **O que faz:** grava em `.claude/medicao/eventos.jsonl` uma linha por início de sessão (com `source`, ex.: `compact`), compactação (`trigger` auto/manual), parada, falha de ferramenta e fim de sessão. Responde "quantas compactações?" e "o handoff da 036 foi reinjetado?" sem OTel.
- **Instalar (projeto, requer `jq`):** `cp "$REPO/claude/hooks/registrar-sinais.sh" .claude/hooks/ && chmod +x .claude/hooks/registrar-sinais.sh` e mescle [`bloco-registrar-sinais.json`](claude/hooks/bloco-registrar-sinais.json) no `.claude/settings.json`. Convive com os hooks da 036 (mesmos eventos: os arrays se somam). Ponha `.claude/medicao/` no `.gitignore`.
- **Invocar:** automático.
- **Testar:** com dados simulados:
  ```bash
H="$REPO/claude/hooks/registrar-sinais.sh"; T=$(mktemp -d)
for j in '{"hook_event_name":"SessionStart","session_id":"s1","source":"compact"}' '{"hook_event_name":"PreCompact","session_id":"s1","trigger":"auto"}' '{"hook_event_name":"PostToolUseFailure","session_id":"s1","tool_name":"Bash"}' '{"hook_event_name":"SessionEnd","session_id":"s1","reason":"clear"}'; do
  out=$(echo "$j" | CLAUDE_PROJECT_DIR="$T" "$H"); echo "exit=$? stdout=[$out]"; done
cat "$T/.claude/medicao/eventos.jsonl"
```
  Esperado: `exit=0 stdout=[]` quatro vezes e quatro linhas JSON com `evento`, `session_id` e o campo de cada evento. Testado nesta sessão com dados simulados; ainda não no Claude Code.

### M6 — status line com foto da sessão

- **O que faz:** a cada atualização, salva o JSON da status line em `~/.claude/medicao/ultimo-<session_id>.json`; no fim fica a foto final (custo estimado, duração, % de contexto, linhas, cache). Depois desenha a linha da 048.
- **Instalar (usuario, requer `jq`):** `cp "$REPO/claude/statusline/linha-status-medicao.sh" "$REPO/claude/statusline/linha-status.sh" ~/.claude/ && chmod +x ~/.claude/linha-status*.sh` e, no `~/.claude/settings.json`, aponte `statusLine.command` para `~/.claude/linha-status-medicao.sh` (formato do bloco em [`claude/statusline/README.md`](claude/statusline/README.md)).
- **Invocar:** automático.
- **Testar:** sem Claude Code:
  ```bash
H="$REPO/claude/statusline/linha-status-medicao.sh"; T=$(mktemp -d)
J='{"session_id":"abc-1","model":{"display_name":"Opus"},"context_window":{"used_percentage":42.7},"cost":{"total_cost_usd":1.234}}'
echo "$J" | MEDICAO_DIR="$T" LINHA_STATUS_BASE="$REPO/claude/statusline/linha-status.sh" "$H"
echo "$J" | MEDICAO_DIR="$T" LINHA_STATUS_BASE=/nao/existe "$H"
jq -r .cost.total_cost_usd "$T/ultimo-abc-1.json"
```
  Esperado: `[Opus] ctx 42% | US$ 1.23` (mais o branch, se houver), depois `ctx 42% | US$ 1.23` (sem a 048) e `1.234`. Testado nesta sessão com dados simulados.

### M7 — log de bloqueios (011, 022, 024, 032)

- **O que faz:** cada vez que um desses hooks bloqueia, grava `hora<TAB>hook<TAB>motivo` em `.claude/medicao/bloqueios.tsv`. É a métrica "violações capturadas"; as que escaparam vêm do avaliador (M3). Sem a biblioteca, os hooks agem como antes.
- **Instalar (projeto):** recopie os hooks atualizados (`proteger-arquivos.sh`, `bloquear-nlapi-em-21.sh`, `bloquear-deploy-suitecloud.sh`, `proteger-js-compilado.sh`) e copie `lib-registrar-bloqueio.sh` para a mesma pasta `.claude/hooks/`. Os blocos de settings não mudam. Ponha `.claude/medicao/` no `.gitignore`. Alternativa sem log local: `num_blocking` do evento OTel `hook_execution_complete` (M8).
- **Invocar:** automático.
- **Testar:** com dados simulados:
  ```bash
T=$(mktemp -d); H="$REPO/claude/hooks/bloquear-deploy-suitecloud.sh"
for c in "suitecloud project:deploy" "suitecloud project:deploy --dryrun" "suitecloud file:upload x"; do
  printf '{"tool_input":{"command":"%s"}}' "$c" | CLAUDE_PROJECT_DIR="$T" "$H" 2>/dev/null; echo "exit=$?"; done
cat "$T/.claude/medicao/bloqueios.tsv"
# sem a biblioteca: mesma saída, nenhum log
S=$(mktemp -d); cp "$H" "$S/"; echo '{"tool_input":{"command":"suitecloud project:deploy"}}' | CLAUDE_PROJECT_DIR="$S" "$S/bloquear-deploy-suitecloud.sh" 2>/dev/null; echo "exit=$?"; ls "$S/.claude" 2>&1 | head -1
```
  Esperado: `exit=2`, `exit=0`, `exit=2`; duas linhas no TSV (`deploy: …` e `upload/setup: …`); sem a biblioteca, `exit=2` e nenhuma pasta `.claude`. Os 15 casos dos quatro hooks deram os mesmos códigos e o mesmo stderr antes e depois da mudança (nesta sessão).

### M1 — corpus de benchmark

- **O que faz:** oito scripts SuiteScript 1.0 escritos para o teste (User Event, Scheduled, Suitelet, Client, RESTlet, Mass Update, e-mail/arquivo, biblioteca), cada um com gabarito; prompt padrão; regras-canário C1–C5; braços A0 e A2 de exemplo. Veja [`medicao/corpus/README.md`](medicao/corpus/README.md).
- **Instalar (repo):** copie `medicao/corpus/` para um repositório de teste (fora de um projeto NetSuite real).
- **Invocar:** pelo harness (M2).
- **Testar:** confere o gabarito e o teste da s08 no original:
  ```bash
cd "$REPO/medicao/corpus"
for g in s*/gabarito.json; do d=$(dirname "$g"); f=$(jq -r .file "$g"); n=$(grep -oE '\bnl(api|obj)[A-Z][A-Za-z0-9_]*' "$d/$f" | wc -l); echo "$d $(jq .nlapi_initial "$g") $n"; done
node --test s08-lib-calc/lib_calc.test.js 2>&1 | grep -E "^# (pass|fail)"
```
  Esperado: as duas contagens iguais em cada pasta (4, 7, 3, 4, 4, 3, 9, 1) e `# pass 3`, `# fail 0`. Testado nesta sessão.

### M3 — avaliador objetivo

- **O que faz:** olha o arquivo final, não a conversa: `nlapi`/`nlobj` residual (fora de comentários), `@NApiVersion 2.1`, `@NScriptType` esperado, regras-canário C1–C5 (aderência), teste `node --test` da pasta do corpus, ESLint se houver, e "violação que escapou" (arquivo 2.1 ainda com `nlapi`, o que o hook da 022 deveria ter barrado). Grava uma linha no CSV.
- **Instalar (repo, Python 3.9+ e Node 18+):** já vem no repositório; o harness (M2) chama sozinho.
- **Invocar:** `python3 medicao/avaliar-resultado.py --dir <pasta> --gabarito <corpus>/sNN-…/gabarito.json --out resultados.csv`.
- **Testar:** original 1.0 e conversão de referência:
  ```bash
C="$REPO/medicao/corpus/s08-lib-calc"; G="$REPO/medicao/avaliar-resultado.py"; T=$(mktemp -d)
python3 "$G" --dir "$C" --gabarito "$C/gabarito.json" --out "$T/r.csv" --meta arm=A0 script=s08 rep=1
cp "$REPO/medicao/autoteste/lib_calc_21.js" "$T/lib_calc.js"
python3 "$G" --dir "$T" --gabarito "$C/gabarito.json" --out "$T/r.csv" --meta arm=A2 script=s08 rep=1
cat "$T/r.csv"
```
  Esperado: linha A0 com `nlapi_residual` 1, `api21` 0, `canary_pass` 0 de 3 (C2, C4 e C5 falham; C1 não se aplica sem log), `tests_pass` 3; linha A2 com `nlapi_residual` 0, `api21` 1, `canary_pass` 4 de 4, `tests_pass` 3, `escaped_violations` 0. Testado nesta sessão.

### M2 — harness A/B

- **O que faz:** monta a matriz braço × script × repetição em ordem aleatória (semente fixa), cria uma cópia limpa por execução sem o gabarito, aplica a sobreposição do braço, roda `claude -p` com `--output-format json`, `--model`, `--max-turns`, `--max-budget-usd`, `--no-session-persistence` e `--permission-mode acceptEdits` (todas flags da doc), guarda o JSON bruto e chama o avaliador (M3). Lê `total_cost_usd` e `session_id` (verificados na doc); `duration_ms` e `num_turns` ficam vazios se o JSON não os tiver (não verificados). Também mede o tempo de relógio.
- **Instalar (repo; bash, jq, python3, coreutils GNU — Linux ou WSL):** já vem no repositório. Copie `medicao/` para um repositório de teste.
- **Invocar:** `medicao/rodar-benchmark.sh -c medicao/corpus -a medicao/corpus/bracos.exemplo.txt -o /tmp/bench -n 3` (piloto). **Gasta cota ou API de verdade:** cada execução é uma sessão; `--bare` num braço exige `ANTHROPIC_API_KEY` (API paga) e o harness pula o braço sem ela. Use `CLAUDE_CONFIG_DIR` limpo para isolar `~/.claude` (ver o arquivo de braços).
- **Testar:** sem API, com o `claude` falso:
  ```bash
K="$REPO/medicao"; T=$(mktemp -d)
"$K/rodar-benchmark.sh" -c "$K/corpus" -a "$K/corpus/bracos.exemplo.txt" -o "$T" -n 2 -x | head -3
CLAUDE_BIN="$K/autoteste/claude-falso.sh" "$K/rodar-benchmark.sh" -c "$K/corpus" -a "$K/corpus/bracos.exemplo.txt" -o "$T" -n 2 2>/dev/null
tail -n +2 "$T/resultados.csv" | wc -l; cut -d, -f3,12,13,21 "$T/resultados.csv" | sort -u
```
  Esperado: três linhas do plano (`braço|pasta|script|rep|flags`), `32` execuções e, por script, `s01…s07` com `api21` 1, `nlapi_residual` > 0 e `escaped_violations` 1 (o falso só troca a anotação) e `s08` com 0 residual e 0 violação. Testado nesta sessão.

### M4 — relatório A/B

- **O que faz:** lê os CSV do avaliador e, se pedido, os eventos OTel do Collector (M8); mostra mediana (mín–máx) por braço de custo, tempo, `nlapi` residual, aderência, testes, violações, compactações e bloqueios; compara cada braço com a linha de base script a script (vitórias/derrotas/empates) e sugere `ajuda`, `neutro`/`inconclusivo` ou `piora`. Sem p-valor.
- **Instalar (repo, Python 3.9+):** já vem no repositório.
- **Invocar:** `python3 medicao/relatorio.py <saida>/resultados.csv --baseline A0 [--otel medicao/otel/dados/eventos.jsonl] [--primary nlapi_residual] [--out RESUMO.md]`.
- **Testar:** com o `claude` falso e eventos OTel simulados:
  ```bash
K="$REPO/medicao"; T=$(mktemp -d)
CLAUDE_BIN="$K/autoteste/claude-falso.sh" "$K/rodar-benchmark.sh" -c "$K/corpus" -a "$K/corpus/bracos.exemplo.txt" -o "$T" -n 2 2>/dev/null
python3 "$K/relatorio.py" "$T/resultados.csv" --baseline A0 --otel "$K/autoteste/otel-exemplo.jsonl"
```
  Esperado: tabela com A0 e A2-canarios (16 execuções cada); `compactações` e `bloqueios` com mediana 0 e máximo 1 e 2 em A0 (a sessão simulada); seção "Contra A0" com o veredito sugerido. Testado nesta sessão; o formato real do arquivo do Collector não foi conferido.

### M9 — coletor de transcritos (só conferência)

- **O que faz:** resume por sessão os transcritos locais: tokens (entrada, saída, leitura e escrita de cache, deduplicados), mensagens do assistente, chamadas de ferramenta, modelos, primeiro e último horário (America/Sao_Paulo). Serve para conferir o OTel, o JSON do `-p` ou o ccusage. **O formato é interno e pode mudar.**
- **Instalar (repo, Python 3.9+):** já vem no repositório.
- **Invocar:** `python3 medicao/coletar-transcritos.py [--projeto <trecho do nome>] > sessoes.csv`.
- **Testar:** com um transcrito simulado (a segunda linha repete a primeira de propósito):
  ```bash
T=$(mktemp -d); mkdir -p "$T/-tmp-proj"; cp "$REPO/medicao/autoteste/transcrito-exemplo.jsonl" "$T/-tmp-proj/s-1.jsonl"
python3 "$REPO/medicao/coletar-transcritos.py" --dir "$T"
```
  Esperado: uma sessão `s-1` com `input` 15, `output` 27, `cache_read` 1000, `cache_creation` 50, `assistant_msgs` 2, `tool_uses` 1, horários `2026-12-11 18:00:00` a `18:01:00` (UTC−3). Testado nesta sessão.

### M14 — eval do `/code-review`

- **O que faz:** guia para medir a revisão (grupo 017/027/035/053) com `/eval-builder`: Recall (bugs antigos pegos) e Noise (comentários em PR saudável), antes e depois de mexer no `REVIEW.md`. Veja [`medicao/eval-builder.md`](medicao/eval-builder.md).
- **Instalar (projeto):** nada a copiar; o comando é embutido (beta, v2.1.346+). Exige assinatura (não API key) e telemetria ligada.
- **Invocar:** `/eval-builder` na raiz do repositório de conversão. **Gasta cota do plano.**
- **Testar:** só no Claude Code: rodar uma vez sem `REVIEW.md` e conferir que aparecem as linhas `Recall` e `Noise`. Não testado.

### M12 — medir no app Claude

- **O que faz:** protocolo para o que roda no app (Projeto 044, conector 023, CustomTool 041): três scripts do corpus, incógnito sem Projeto contra Projeto com instruções, 3 repetições, avaliador M3 nas respostas salvas e rubrica manual (turnos, correções, instruções ignoradas). Veja [`claude-app/guias/medir-melhorias-no-app.md`](claude-app/guias/medir-melhorias-no-app.md).
- **Instalar (app-claude):** nada; é guia.
- **Invocar:** seguir o guia no app.
- **Testar:** fazer uma rodada (1 script × 2 condições) e conferir que o avaliador lê o arquivo salvo. Não testado.

### M10 — skill `medir-melhoria`

- **O que faz:** conduz a medição de uma fonte ou grupo: hipótese, métrica principal por grupo, sinal rápido (`/usage`, `/context`, `/skill-doctor`, logs M5–M7 e 038), benchmark A/B quando vale, e registro do veredito. Avisa antes de gastar cota.
- **Instalar (usuario):** `cp -R "$REPO/claude/skills/medir-melhoria" ~/.claude/skills/`.
- **Invocar:** `/medir-melhoria 022` ou pergunte "isso está ajudando?".
- **Testar:** `/medir-melhoria 036` deve propor aderência/retenção como métrica, citar `eventos.jsonl` e o log da 038, e perguntar antes de rodar o harness. Não testado.

### M11 — modelo de medição e resultados

- **O que faz:** `templates/medicao.md` padroniza cada medição (hipótese, braços, linha de base usada, N, custo, resultado, veredito, ameaças); `medicao/resultados/` guarda os arquivos e o `RESUMO.md`; `templates/fonte.md` ganhou a seção "Medição".
- **Instalar (repo):** já está no repositório.
- **Invocar:** copiar o modelo para `medicao/resultados/AAAA-MM-DD-NNN-slug.md` depois de cada medição.
- **Testar:** `grep -c "^## Medição" "$REPO/templates/fonte.md"` deve dar `1` e `ls "$REPO/medicao/resultados"` deve listar `README.md` e `RESUMO.md`. Testado nesta sessão.

### M13 — coluna `Medição` e critério de publicação

- **O que faz:** o índice ganhou a coluna `Medição` (todas as fontes antigas como `não medido`) e o `PROCESSO.md` passou a exigir veredito de medição, além de push e teste, para `publicado`.
- **Instalar (repo):** já está no repositório.
- **Invocar:** ao fechar uma fonte, preencher a coluna e a seção "Medição" da nota (skill `medir-melhoria`).
- **Testar:** `grep '^| 0' "$REPO/fontes/INDICE.md" | grep -vc '| não medido |$'` deve dar `0` (toda linha termina com a coluna nova) e `grep -c 'não medido' "$REPO/fontes/INDICE.md"` deve dar `66`. Testado nesta sessão.

## Ferramentas do próprio repositório

Não vêm de fonte externa; servem ao pipeline. `processar-fonte` (skill, usuario) e `extrator-fonte` (subagente, usuario) processam um link novo seguindo o [guia](GUIA-ANALISE-SITE.md): instale com `cp -R "$REPO/claude/skills/processar-fonte" ~/.claude/skills/` e `cp "$REPO/claude/agents/extrator-fonte.md" ~/.claude/agents/`, e invoque com `/processar-fonte <url>` no checkout deste repositório. O estilo `conciso-ptbr` (usuario) vai para `~/.claude/output-styles/` e se liga com `/output-style` ou `"outputStyle": "conciso-ptbr"` no settings.

## Como comparar pt-BR e en-US

Objetivo: ver, no seu uso, se a versão em inglês gasta menos contexto ou é seguida melhor que a em português. Não há número oficial sobre isso; é preciso medir.

**Isole as duas versões.** Com as duas instaladas juntas, as descrições das skills automáticas (`usar-opusplan`/`use-opusplan`, `usar-code-mode`/`use-code-mode`, `usar-skills-pelo-mcp`/`use-mcp-skills`, `cuidar-cache-da-sessao`/`protect-session-cache`, `limpar-sessao`/`clean-session`, `usar-rewind`/`use-rewind`, `usar-worktree`/`use-worktree`, `usar-auto-memory`/`use-auto-memory`, `encontrar-bugs-de-logica`/`hunt-logic-bugs`, `delegar-e-revisar`/`delegate-and-review`, `desviar-io-pesado`/`offload-heavy-io`, `usar-plugin-suitecloud`/`use-suitecloud-plugin`, `converter-suitescript-21`/`convert-suitescript-21`, `onde-persistir-instrucoes`/`where-to-persist-instructions`, `revisar-governanca-suitescript`/`review-suitescript-governance`, `testar-suitescript-jest`/`test-suitescript-jest`, `ci-suitecloud-github`/`suitecloud-github-ci`, `revisar-pr-com-claude-action`/`review-pr-with-claude-action`, `modernizar-com-prova`/`modernize-with-proof`, `modelos-suitescript-21`/`suitescript-21-templates`, `usar-goal`/`use-goal`, `diagnosticar-config`/`debug-config`, `configurar-repo-grande`/`setup-large-repo`, `usar-security-guidance`/`use-security-guidance`, `usar-hookify`/`use-hookify`, `manter-claude-md`/`maintain-claude-md`, `revisar-com-code-review`/`review-with-code-review`, `reduzir-prompts-permissao`/`reduce-permission-prompts`, `escolher-modo-permissao`/`choose-permission-mode`, `agendar-tarefas`/`schedule-tasks`, `usar-workflows-dinamicos`/`use-dynamic-workflows`, `usar-batch`/`use-batch`, `usar-agent-view`/`use-agent-view`, `gerenciar-sessoes`/`manage-sessions`, `medir-custo-de-skills`/`measure-skill-cost`, `ajustar-autocompact`/`tune-autocompact`, `entender-tool-search-mcp`/`understand-mcp-tool-search`, `usar-typescript-lsp`/`use-typescript-lsp`, `medir-melhoria`/`measure-improvement`, `processar-fonte`/`process-source`) entram duas vezes na lista de skills, e o Claude pode escolher qualquer uma. Para comparar, instale um idioma por vez, ou use um diretório de configuração para cada um (pode pedir login de novo):

```bash
CLAUDE_CONFIG_DIR=~/.claude-ptbr claude   # só os artefatos pt-BR instalados aqui
CLAUDE_CONFIG_DIR=~/.claude-enus claude   # só os artefatos en-US instalados aqui
```

**Mantenha o resto igual:** mesmo projeto, mesmo modelo (`/model`), mesma versão do Claude Code, sessão nova (ou `/clear`) a cada rodada e o mesmo pedido. O idioma do pedido também influencia: compare pt-BR com pedido em português e en-US com pedido em inglês e, se quiser isolar o efeito do artefato, rode também en-US com pedido em português.

**O que observar:**

| Critério | Como medir |
| --- | --- |
| Tokens | `/context` no início da sessão (lista de skills e Memory files) e depois de invocar a skill; `/usage` para a atribuição aproximada por skill. Compare o mesmo artefato nos dois idiomas. |
| Aderência | A skill automática disparou no pedido certo? Seguiu os passos (por exemplo, `enxugar-contexto`/`trim-context` mediu antes de propor; `registrar-handoff`/`write-handoff` escreveu no topo e não fez commit)? Respeitou as ressalvas (não prometeu economia)? |
| Qualidade | Comandos e caminhos corretos, idioma da resposta como esperado, clareza, quantas correções você precisou pedir. |

Registre cada rodada numa linha: data, `claude --version`, modelo, idioma do artefato, idioma do pedido, tarefa, tokens no `/context` (antes e depois), aderência (sim, parcial, não), qualidade (1 a 5) e observações. Duas ou três rodadas por artefato já mostram a tendência; uma só pode enganar.
