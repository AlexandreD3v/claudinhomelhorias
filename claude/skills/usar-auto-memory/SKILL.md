---
name: usar-auto-memory
description: >
  Explica a auto memory do Claude Code: o que o Claude anota sozinho em
  ~/.claude/projects/<projeto>/memory/ (MEMORY.md + arquivos de tópico),
  o limite de carga (200 linhas ou 25 KB), como revisar e ligar/desligar em
  /memory e quando usar CLAUDE.md, hook ou HANDOFF.md no lugar. Use ao
  revisar, limpar ou desligar a memória automática.
when_to_use: >
  O usuário pergunta o que o Claude lembrou sozinho, quer revisar ou apagar
  memórias, desligar a auto memory num projeto, ou decidir entre auto
  memory, CLAUDE.md, hook e HANDOFF.md.
argument-hint: ""
metadata:
  destino: usuario
  fonte: "013"
  url: "https://code.claude.com/docs/en/memory"
  acesso: "2026-12-02"
---

# usar-auto-memory

**Destino de instalação:** `usuario` (`~/.claude/skills/usar-auto-memory/`).

Skill deste repositório (fonte 013). Detalhe: [How Claude remembers your project](https://code.claude.com/docs/en/memory).

## O que é

Você escreve o `CLAUDE.md`; o Claude escreve a auto memory. Enquanto trabalha, ele guarda notas com `type` no frontmatter: `user` (papel, preferências), `feedback` (correções, abordagens confirmadas), `project` (trabalho em curso, prazos, decisões que não saem do código nem do git) e `reference` (onde achar informação fora do projeto). Pula o que dá para derivar do código e o que o `CLAUDE.md` já diz. Não grava em toda sessão.

## Onde fica e o que carrega

- `~/.claude/projects/<projeto>/memory/`: `MEMORY.md` (índice, uma linha por memória) + um arquivo por tópico. `<projeto>` vem do repositório git: worktrees e subpastas do mesmo repo dividem a mesma pasta. Fora de git, a raiz do projeto.
- No início da sessão carregam as primeiras **200 linhas ou 25 KB** do `MEMORY.md` (o que vier antes). O que passar disso some na próxima carga; o Claude Code avisa para encurtar. Arquivos de tópico só são lidos sob demanda.
- É local da máquina; não vai para outra máquina nem nuvem. O sweep de `cleanupPeriodDays` não apaga a memória.
- `autoMemoryDirectory` (caminho absoluto ou `~/`) muda o local.
- A auto memory da conversa principal não entra em subagentes (exceto fork).

## Revisar, ligar, desligar

- `/memory` lista `CLAUDE.md`, `CLAUDE.local.md` e as memórias, abre a pasta da auto memory e tem o toggle (grava `autoMemoryEnabled` em `~/.claude/settings.json`).
- Ligada por padrão em sessões locais.
- Só num projeto: `{ "autoMemoryEnabled": false }` no settings do projeto. Por variável: `CLAUDE_CODE_DISABLE_AUTO_MEMORY=1`.
- Sessão em segundo plano, ou aberta por outra sessão do Claude Code, desliga mas não religa; religue numa sessão aberta direto no terminal.
- Os arquivos são markdown: edite ou apague à vontade.
- “Lembre que…” vai para a auto memory; para ir ao `CLAUDE.md`, peça “adicione isto ao CLAUDE.md”.

## Quando usar outra coisa

- **Regra que vale sempre:** `CLAUDE.md` (fonte 004). Mantenha o `MEMORY.md` curto.
- **Bloquear uma ação:** a doc é clara: memória e `CLAUDE.md` são contexto, não configuração. Use hook `PreToolUse` (fonte 011) ou `permissions.deny` (fonte 012).
- **Passar trabalho a outro agente:** `HANDOFF.md` (fonte 005) é nota manual e compartilhada; a auto memory é do Claude, local à máquina.
- **App Claude:** a memória do app (fontes 014 e 015) é outro recurso.
