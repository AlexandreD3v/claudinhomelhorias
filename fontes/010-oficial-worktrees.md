# Fonte 010 — Sessões paralelas com worktrees

- **URL:** https://code.claude.com/docs/en/worktrees
- **Acesso:** 2026-12-02 10:22 (America/Sao_Paulo)
- **Autor / site:** Documentação oficial do Claude Code (Anthropic). Página “Run parallel sessions with worktrees”, conferida nesta data. Sem autor individual. O app desktop tem página própria (“Run a session in its own worktree”); esta fonte não reproduz os passos do desktop.
- **Tema:** claude-code
- **Status:** parcial

## Resumo

O Claude Code isola sessões paralelas em git worktrees separados, para as edições de arquivo não colidirem: uma sessão pode construir uma funcionalidade enquanto outra corrige um bug. O comando é `claude --worktree` (atalho `-w`) com um nome; o padrão é criar o worktree em `.claude/worktrees/<nome>/` na raiz do repositório, num ramo novo `worktree-<nome>`. Sem nome, o Claude gera um (exemplo oficial: `bright-running-fox`). Isso é distinto da fonte 005: lá o handoff é sequencial, na mesma pasta (`AGENTS.md`, `HANDOFF.md`, um agente por vez); aqui cada sessão do Claude Code tem a própria cópia dos arquivos e o próprio ramo. Worktrees isolam edições de arquivo; subagentes dividem o trabalho dentro de uma sessão; a doc oficial aponta “Run agents in parallel” para comparar as abordagens.

## O que foi lido

- A página canônica [Run parallel sessions with worktrees](https://code.claude.com/docs/en/worktrees), coletada em 2 de dezembro de 2026 (início, limpeza, retomada, isolamento, subagentes, personalização, o que é compartilhado, uso manual do git e limites oficiais).
- Não se copiaram os passos do app desktop nem os exemplos completos de hook `WorktreeCreate` / `WorktreeRemove` (a própria página aponta para essas seções).

## Insights acionáveis

### Insight 1 — Abrir sessões paralelas isoladas com `--worktree`

- **Ação:** num repositório git, rode `claude --worktree feature-auth` (ou `-w`). Para uma segunda sessão isolada, repita com outro nome em outro terminal. Sessão interativa exige confiança no workspace: se o Claude ainda não rodou nessa pasta, rode `claude` uma vez e aceite o diálogo; senão `--worktree` termina com erro pedindo isso. Com `-p`, a checagem de confiança é pulada (`claude -p --worktree`). Dica oficial: coloque `.claude/worktrees/` no `.gitignore` para o conteúdo não aparecer como não rastreado no checkout principal. O worktree é um checkout novo: instale as dependências / rode o setup lá. Arquivos gitignorados (`.env`) não vêm automaticamente; um `.worktreeinclude` na raiz do projeto (sintaxe de `.gitignore`) copia só o que também está gitignorado. No meio da sessão, peça para “trabalhar num worktree”: o Claude usa a tool `EnterWorktree`. Caminho fora de `.claude/worktrees/` pede aprovação; regra de permissão da tool ou “não perguntar de novo” não suprime esse prompt — só `bypassPermissions`. Se `permissions.blockWritesOutsideWorkingDirectories` estiver ligado, as tools `EnterWorktree` / `ExitWorktree` somem; a doc indica começar com `claude --worktree`, e no fundo `claude --bg --worktree`, `worktree.bgIsolation` `"none"`, ou `git worktree add` sob o diretório de início.
- **Quando importa:** duas sessões do Claude Code editando o mesmo projeto ao mesmo tempo.
- **Tipo de artefato:** skill
- **Destino de instalação:** usuario
- **Seção de origem:** “Start Claude in a worktree”, “Set up the worktree environment”, “Enter a worktree during a session”
- **Conferido na doc oficial:** sim — a própria página de worktrees

### Insight 2 — Limpeza, retomada, isolamento e subagentes

- **Ação:** ao sair de uma sessão interativa num worktree que o Claude criou com git, ele olha mudanças, não rastreados, submódulos e commits novos. Arquivos gitignorados (`.env`) **não contam**: copie o que precisar antes de sair, ou pode perdê-los. Worktree limpo e sessão sem nome: remove worktree e ramo automaticamente; sessão nomeada: pergunta antes. Com trabalho, pergunta se mantém ou remove (remover apaga o diretório, o ramo e o trabalho). Com `-p` não há prompt de saída e o Claude não limpa; o lock permanece até um sweep; para remover, `git worktree remove` e, se recusar por lock, `git worktree unlock` antes. Para voltar a um worktree que você manteve, no checkout principal: `claude --worktree <nome> --resume <id-da-sessão>`, com o ID impresso na saída; no nome, use a pasta sob `.claude/worktrees/`, trocando `+` por `/`. Sessão isolada (iniciada com `--worktree` mas não `--tmux`, ou movida com `EnterWorktree`) bloqueia edição no checkout principal, comando cuja cwd cai no principal, e redirecionamentos git para o principal; um `cp` ou redirect de shell que escreva no principal **não** é recusado por essas checagens. Subagentes podem ter worktree próprio: peça “use worktrees for your agents” ou ponha `isolation: worktree` no frontmatter em `.claude/agents/`. A varredura periódica remove worktrees de subagente e de sessão em segundo plano mais velhos que `cleanupPeriodDays`, se não tiverem trabalho (gitignorados de novo não contam). A skill registra também o que é compartilhado com o checkout principal (`.git`, plugins de projeto, aprovações “não perguntar de novo” no `.claude/settings.local.json` principal, leitura das skills do principal se o worktree não tiver `.claude/skills`, v2.1.277+).
- **Quando importa:** sair, retomar, rodar `-p`, isolar subagentes ou entender por que uma edição no checkout principal foi recusada.
- **Tipo de artefato:** skill
- **Destino de instalação:** usuario
- **Seção de origem:** “Clean up worktrees”, “Resume a worktree session”, “How Claude Code enforces isolation”, “Isolate subagents with worktrees”
- **Conferido na doc oficial:** sim

## O que não entra neste lote

- Passos do app desktop (a doc oficial aponta “Run a session in its own worktree”).
- Exemplos completos de hook `WorktreeCreate` / `WorktreeRemove` e VCS que não é git (só o limite: `--worktree` exige repositório git, ou hook no lugar da lógica git).
- Personalização avançada além do essencial (`worktree.baseRef` `"fresh"` / `"head"`, PR com `claude --worktree "#1234"`, reutilizar o mesmo nome) — a skill menciona o essencial e manda o detalhe para a página oficial.

## Artefatos gerados

- `claude/skills/usar-worktree/SKILL.md` — destino: `usuario` (`~/.claude/skills/usar-worktree/`) — `claude --worktree` / `-w`, limpeza, retomada, isolamento, subagentes e a diferença para a fonte 005 (handoff sequencial).
- Espelho en-US: `en-us/claude/skills/use-worktree/SKILL.md` (destination: `user`; `mirror-of: usar-worktree`).

## Conflitos entre fontes

- **Fonte 005 contra fonte 010.** 005 descreve handoff sequencial na mesma pasta: `AGENTS.md`, `HANDOFF.md`, `DECISIONS.md`, um agente por vez no mesmo checkout. 010 descreve sessões paralelas do Claude Code, cada uma no próprio worktree e ramo, para as edições de arquivo não colidirem. Não se substituem. O handoff serve quando agentes (ou sessões) se revezam no mesmo checkout; o worktree, quando duas sessões editam ao mesmo tempo. A doc oficial ainda separa uma terceira via: subagentes isolam trabalho **dentro** de uma sessão; podem usar worktree próprio (`isolation: worktree`).
- Nada nesta página oficial contradiz as fontes 007–009 (cache, `/clear`, `/rewind`).

## Pendências

- **Teste no Claude Code ainda não feito** (não há Claude Code nesta sessão). Permanece `parcial`. Para fechar: num repositório git de teste, rodar `claude` uma vez (confiança), depois `claude --worktree teste-010` e conferir `.claude/worktrees/teste-010/` e o ramo `worktree-teste-010`; numa segunda sessão, outro nome; editar um arquivo só num worktree e ver que o checkout principal e o outro worktree não mudaram; ao sair, observar o prompt de limpeza (sessão nomeada); retomar com o ID impresso na saída.
