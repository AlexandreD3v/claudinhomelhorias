# Fonte 018 — Cline Delegate (padrão orquestrador–implementador)

- **URL:** https://www.typingmind.com/skills/amelnagdy-cline-delegate
- **Acesso:** 2026-12-04 09:03 (America/Sao_Paulo)
- **Autor / site:** Página de vitrine do TypingMind para a skill `cline-delegate` de amElnagdy. Skill original em [https://github.com/amElnagdy/delegate-skills/tree/master/skills/cline-delegate](https://github.com/amElnagdy/delegate-skills/tree/master/skills/cline-delegate) (repositório `amElnagdy/delegate-skills`, licença MIT, copyright 2026 Ahmed Mohammed (amElnagdy)), lida por `git clone --depth 1` no commit `70b879e291da96ec10feb1840aafdc214c45609c`: `SKILL.md`, `references/writing-the-brief.md`, `dispatch-and-poll.md`, `review-and-land.md`, `multi-task-queues.md` e `scripts/relay.mjs`.
- **Tema:** claude-code
- **Status:** parcial

## Resumo

A skill faz o agente atuar como **orquestrador**: delega uma tarefa de código delimitada a um implementador separado (o Cline CLI, por um script `relay.mjs`), revisa o diff e comita ele mesmo. O laço tem cinco passos: brief que se sustenta sozinho (objetivo, estado atual, o que mudar, o que não tocar, checagens reais, contrato de relatório), despacho, espera, **revisão sem confiar no auto-relato** (rodar de novo as checagens e ler o diff) e commit pelo orquestrador. Para filas, executa em sequência, um commit por tarefa, carregando restrições de uma tarefa para a seguinte. O padrão não depende do Cline; o que é específico dele é o relay, as flags e a autoaprovação.

## O que foi lido

- A página do TypingMind (descrição, instalação, `SKILL.md` exibido, arquivos incluídos, licença).
- O repositório original: `SKILL.md`, as quatro referências e o cabeçalho e as flags de `relay.mjs`. Também a doc oficial de [subagentes](https://code.claude.com/docs/en/sub-agents) para só afirmar recursos documentados do Claude Code (a de worktrees é a da fonte 010).

## Decisão do Alexandre

Adaptar o padrão **e** incluir a skill original do Cline como opcional.

## Insights acionáveis

### Insight 1 — Delegar com brief autossuficiente e revisar sem confiar no relato

- **Ação:** use a skill adaptada `delegar-e-revisar`: brief em blocos (`modelo-brief.md`), delegação a um subagente do Claude Code (opcionalmente com `isolation: worktree`) ou a uma sessão separada num worktree, revisão com as checagens re-executadas e leitura do diff, commit pelo orquestrador e filas em sequência. Cada ponto do original foi mantido; o implementador deixou de ser o Cline.
- **Quando importa:** delegar uma implementação delimitada mantendo a revisão com você.
- **Tipo de artefato:** skill
- **Destino de instalação:** usuario
- **Seção de origem:** `SKILL.md` (“The loop”), `writing-the-brief.md`, `review-and-land.md`, `multi-task-queues.md`
- **Conferido na doc oficial:** sim, para os recursos do Claude Code citados (subagentes: contexto próprio, subagente comum começa do zero, `isolation: worktree`, segundo plano; worktrees na fonte 010). O padrão em si é do original, não da doc oficial.

### Insight 2 — A skill original do Cline, opcional

- **Ação:** quem usa o Cline CLI instala a cópia sem alterações de `claude/opcional/cline-delegate/` (`SKILL.md`, `references/`, `scripts/relay.mjs`, `LICENSE`). O README de crédito traz destino, pré-requisitos e avisos (`--auto-approve` ligado por padrão no modo act; `--plan` é só leitura).
- **Quando importa:** o Cline CLI é o implementador desejado.
- **Tipo de artefato:** skill de terceiro (cópia fiel, MIT)
- **Destino de instalação:** projeto ou usuario
- **Seção de origem:** o repositório original inteiro da skill
- **Conferido na doc oficial:** não se aplica (terceiro); `cmp` confirma que os arquivos são idênticos aos do repositório de origem.

## Convenção para material de terceiro

O repositório não tinha convenção para uma cópia fiel de terceiros. Escolha: `claude/opcional/<nome>/` com os arquivos originais **intactos**, mais o `LICENSE` original e um `README.md` de crédito (destino, pré-requisitos, avisos) nessa pasta; o espelho `en-us/claude/opcional/<nome>/README.md` só traz o mesmo README em inglês e aponta para os arquivos originais (já em inglês), sem duplicá-los. `opcional/` não é lido pelo Claude Code: nada vale até a cópia manual.

## Artefatos gerados

- `claude/skills/delegar-e-revisar/SKILL.md` e `modelo-brief.md` — destino: `usuario` (`~/.claude/skills/delegar-e-revisar/`).
- Espelho en-US: `en-us/claude/skills/delegate-and-review/SKILL.md` e `brief-template.md` (`mirror-of: delegar-e-revisar`).
- `claude/opcional/cline-delegate/` — cópia sem alterações do original + `LICENSE` MIT + `README.md` — destino: `projeto` ou `usuario`, opcional.
- `en-us/claude/opcional/cline-delegate/README.md` — espelho do README, apontando para os originais.

## Conflitos entre fontes

- **Fonte 005 contra fonte 018.** 005: handoff sequencial na mesma pasta entre agentes que se revezam, com nota escrita por quem sai. 018: o orquestrador escreve o brief, delega e fica como revisor. Não se substituem.
- **Fonte 010 e fonte 018.** A 010 dá o isolamento (worktrees e `isolation: worktree`); a 018 dá o processo de delegar e revisar em cima dele.
- **Fonte 017 e fonte 018.** A revisão do diff pode usar a revisão agêntica e a prova informal da 017 para bugs de lógica.
- **Original e doc oficial do Claude Code.** O original não é sobre o Claude Code; a adaptação só usa o que a doc oficial descreve. Um ponto a conferir na sua versão: a doc diz que um subagente disparado da conversa principal começa em segundo plano por padrão (e como pedir para esperar); o original assume um relay que bloqueia até terminar.

## Pendências

- **Teste no Claude Code ainda não feito**, nem o do Cline CLI (não há `cline` nesta sessão). Para fechar a adaptada: numa tarefa pequena de teste, escrever o brief pelo modelo, delegar a um subagente, e ver se o Claude re-executa as checagens e lê o diff antes de comitar. Para o opcional: instalar com `cline` autenticado e rodar `--plan` primeiro.
