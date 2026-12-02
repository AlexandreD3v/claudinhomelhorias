---
name: usar-worktree
description: >
  Abre sessões paralelas isoladas do Claude Code com claude --worktree
  (atalho -w), no padrão .claude/worktrees/<nome>/ e ramo worktree-<nome>.
  Cobre limpeza, retomada, isolamento, subagentes com isolation: worktree
  e a diferença para o handoff sequencial da fonte 005. Use ao rodar duas
  sessões no mesmo repositório ao mesmo tempo.
when_to_use: >
  O usuário quer sessões paralelas do Claude Code sem colidir arquivos,
  iniciar ou retomar um worktree, isolar subagentes, ou pergunta se isso
  substitui o handoff sequencial na mesma pasta (fonte 005).
argument-hint: ""
metadata:
  destino: usuario
  fonte: "010"
  url: "https://code.claude.com/docs/en/worktrees"
  acesso: "2026-12-02"
---

# usar-worktree

**Destino de instalação:** `usuario` (`~/.claude/skills/usar-worktree/`). Não vai no projeto.

Skill deste repositório (fonte 010). Os comandos do Claude Code continuam sendo `claude --worktree` / `-w`, não `/usar-worktree`. Detalhe e casos-limite: [Run parallel sessions with worktrees](https://code.claude.com/docs/en/worktrees).

## Como começar

Num repositório git:

```bash
claude --worktree feature-auth
# equivalente: claude -w feature-auth
```

Padrão oficial: o worktree fica em `.claude/worktrees/<nome>/` na raiz do repositório, num ramo novo `worktree-<nome>`. O exemplo acima cria `.claude/worktrees/feature-auth/` no ramo `worktree-feature-auth`. Sem nome, o Claude gera um (exemplo oficial: `bright-running-fox`). Para uma segunda sessão isolada, rode de novo com outro nome em outro terminal.

Sessão interativa exige confiança no workspace: se o Claude ainda não rodou nessa pasta, rode `claude` uma vez e aceite o diálogo; senão `--worktree` termina com erro pedindo isso. Com `-p` a checagem é pulada: `claude -p --worktree`.

`--worktree` só vale num checkout git (sem hook `WorktreeCreate` no lugar da lógica git). Erro oficial: `Can only use --worktree in a git repository`.

Dica oficial: acrescente `.claude/worktrees/` ao `.gitignore` para o conteúdo não aparecer como não rastreado no checkout principal.

O worktree é um checkout novo. Instale as dependências / rode o setup lá (peça ao Claude ou faça você). Arquivos gitignorados (`.env`, `.env.local`) não vêm sozinhos. Para copiá-los, ponha um `.worktreeinclude` na raiz do projeto, com sintaxe de `.gitignore`; só entra o que o padrão casa **e** está gitignorado (arquivo rastreado não é duplicado). Exemplo oficial:

```text
.env
.env.local
config/secrets.json
```

Isso vale para worktrees criados com git (`--worktree`, subagentes e sessões paralelas no app desktop). Com hook `WorktreeCreate`, a cópia fica a cargo do hook.

## No meio da sessão

Peça para “trabalhar num worktree”: o Claude cria um com a tool `EnterWorktree`. Já dentro, pode mudar para outro sob `.claude/worktrees/`; o anterior permanece no disco. Caminho fora desse diretório pede aprovação. Uma regra de permissão da `EnterWorktree` ou “não perguntar de novo” **não** suprime esse prompt; só o modo `bypassPermissions`.

Se `permissions.blockWritesOutsideWorkingDirectories` estiver ligado, as tools `EnterWorktree` e `ExitWorktree` somem ou as chamadas são recusadas. A doc oficial indica: começar com `claude --worktree`; no fundo, `claude --bg --worktree`, ou `worktree.bgIsolation` `"none"`, ou `git worktree add` sob o diretório de início.

Nos hooks, `${CLAUDE_PROJECT_DIR}` permanece na raiz do projeto original; o campo `cwd` do JSON do hook é a raiz do worktree.

## Limpeza

Ao sair de uma sessão interativa num worktree que o Claude criou com git, ele confere mudanças, não rastreados, trabalho em submódulos e commits novos.

- Arquivos gitignorados (`.env`) **não contam**. Copie o que precisar antes de sair, ou pode perdê-los.
- Outra sessão no mesmo worktree: worktree e ramo ficam, mesmo se você pedir remoção. Siga a mensagem `Worktree kept at`.
- Worktree limpo, sessão sem nome: remove worktree e ramo automaticamente. Sessão nomeada: pergunta antes, para você poder guardar e voltar depois.
- Há trabalho: pergunta se mantém ou remove. Manter preserva diretório e ramo. Remover apaga o diretório, o ramo e o trabalho.
- Outro ramo está checked out (com commits além do ponto de partida): pergunta; qualquer resposta preserva esse outro ramo e os commits. Remover apaga o diretório e o ramo que o Claude criou com o worktree.
- Estado não verificável: pergunta em vez de remover sozinho.

Com `-p` não há prompt de saída: o Claude não limpa, e o lock fica até um sweep posterior. Para remover: `git worktree remove`; se o git recusar por lock, `git worktree unlock` antes.

No Windows, remover o worktree não apaga arquivos fora dele; se uma pasta dentro for um link (junction NTFS ou symlink de diretório), só o link é apagado.

Varredura periódica (`cleanupPeriodDays`) pode remover worktrees de subagente e de sessão em segundo plano quando estão velhos e sem trabalho (gitignorados de novo não contam). Worktree criado com `git worktree add` fora de `.claude/worktrees/` o sweep deixa. Para limpar um que o sweep mantém: `git worktree remove` (`--force` se houver mudanças ou não rastreados); se estiver locked, `git worktree unlock` primeiro. O sweep libera lock que o próprio Claude Code pôs quando o processo já saiu; não libera lock que você pôs com `git worktree lock`.

## Retomar

Para voltar a um worktree que você manteve, no checkout principal, use o ID da sessão impresso na saída e o nome da pasta sob `.claude/worktrees/` (troque `+` por `/`):

```bash
claude --worktree <nome> --resume <id-da-sessão>
```

Se você retomar uma sessão que terminou isolada no worktree e que você não saiu, o Claude Code a devolve àquele worktree. `--fork-session` começa no diretório de onde você lançou e não mexe no worktree da sessão original. Se o diretório do worktree não existir mais, a sessão retoma de onde você lançou, avisa que o worktree sumiu e limpa o vínculo.

## Isolamento

A sessão fica isolada quando começa com `--worktree` mas **não** `--tmux`, ou quando o Claude a move com `EnterWorktree`. As mesmas checagens cobrem subagentes spawned dessa sessão (e subagentes no próprio worktree). Quatro checagens oficiais:

- Edições de arquivo no checkout principal (`Edit`, `Write`, `NotebookEdit`) são bloqueadas.
- Comando (Bash, PowerShell, Monitor) cuja cwd cai no checkout principal, ou cuja cwd não dá para verificar, é bloqueado.
- Redirecionamentos git para o checkout principal (`git -C`, `--git-dir`, `GIT_DIR` / `GIT_WORK_TREE`, ou `cd` para o principal antes do git) são bloqueados.
- Forma do comando: se o texto não deixa verificar que o git fica no worktree (nome calculado em runtime, sintaxe ilegível, expansão que pode rodar outra coisa), o comando é bloqueado. Essa checagem não se desliga.

Essas checagens não rastreiam o que um comando de shell escreve: um `cp` ou redirect que grave no checkout principal **não** é recusado por elas; cai nas permissões e no sandbox de sempre.

## Subagentes com worktree

Peça “use worktrees for your agents”, ou no frontmatter de um subagente em `.claude/agents/`:

```markdown
---
name: refactorer
description: Applies mechanical refactors across many files
isolation: worktree
---
```

O worktree do subagente usa a mesma base que `--worktree` (ramo padrão do repositório, salvo `worktree.baseRef` `"head"`). As instruções iniciais vêm da conversa principal, não do worktree; num worktree no local padrão, o subagente também não carrega o `CLAUDE.md` nem `.claude/rules/` da raiz desse worktree.

## O que é compartilhado com o checkout principal

O `.git` é compartilhado. Aprovações Bash “não perguntar de novo” vão para o `.claude/settings.local.json` do checkout principal e valem em todo lugar (com as exceções que a doc lista, inclusive Windows em alguns casos). Plugins de escopo de projeto vêm do principal. Skills, agents e commands não rastreados: se o worktree não tem `.claude/skills` na raiz, o Claude Code carrega as skills de projeto do checkout principal (leitura das skills: v2.1.277+); se o worktree tem a pasta, só essa cópia entra.

Base padrão dos worktrees novos: ramo default do remoto (`worktree.baseRef` `"fresh"`). `"head"` ramifica do `HEAD` local atual. Não dá para pôr um nome de ramo em `baseRef`; para um ramo já existente, crie o worktree com git. PR/MR: `claude --worktree "#1234"` (aspas por causa do `#`). Reutilizar o mesmo nome reabre o worktree existente (a doc descreve quando ele é reaberto no tip antigo ou resetado).

## Não confunda com a fonte 005

A fonte 005 é handoff **sequencial** na mesma pasta (`AGENTS.md`, `HANDOFF.md`, um agente por vez). Esta skill é sessões **paralelas** isoladas, cada uma no próprio worktree e ramo. Não se substituem. Subagentes (com ou sem `isolation: worktree`) isolam trabalho dentro de uma sessão; worktrees isolam edições de arquivo entre sessões. A doc oficial compara as abordagens em “Run agents in parallel”.

O app desktop tem página própria (“Run a session in its own worktree”); esta skill não reproduz esses passos.
