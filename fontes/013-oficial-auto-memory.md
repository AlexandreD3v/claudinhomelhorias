# Fonte 013 — Auto memory do Claude Code

- **URL:** https://code.claude.com/docs/en/memory
- **Acesso:** 2026-12-02 14:17 (America/Sao_Paulo)
- **Autor / site:** Documentação oficial do Claude Code (Anthropic). Página “How Claude remembers your project”, seções “CLAUDE.md vs auto memory”, “Auto memory” e “View and edit with `/memory`”. Sem autor individual.
- **Tema:** claude-code
- **Status:** parcial

## Resumo

A auto memory deixa o Claude anotar sozinho correções e preferências entre sessões, sem inchar o `CLAUDE.md`. Fica em `~/.claude/projects/<projeto>/memory/` (`MEMORY.md` + tópicos), por repositório e dividida entre worktrees. Carrega as primeiras 200 linhas ou 25 KB do `MEMORY.md`. Liga por padrão em sessões locais; o toggle está em `/memory` (`autoMemoryEnabled`). A doc diz que `CLAUDE.md` e auto memory são contexto, não configuração imposta: para bloquear, hook `PreToolUse`.

## O que foi lido

- [How Claude remembers your project](https://code.claude.com/docs/en/memory): tabela CLAUDE.md vs auto memory, “Auto memory” (tipos, ligar/desligar, local, como funciona, revisar), `/memory` e “I don't know what auto memory saved”.

## Insights acionáveis

### Insight 1 — Deixar o Claude anotar e revisar em `/memory`

- **Ação:** deixe ligada; de tempos em tempos abra `/memory` → pasta da auto memory e apague ou corrija notas velhas. Mantenha o `MEMORY.md` no limite (200 linhas / 25 KB). Para um projeto onde não quer memória: `autoMemoryEnabled: false` no settings do projeto.
- **Quando importa:** correções que você repete a cada sessão.
- **Tipo de artefato:** skill
- **Destino de instalação:** usuario
- **Seção de origem:** “Auto memory”, “View and edit with `/memory`”
- **Conferido na doc oficial:** sim

## Artefatos gerados

- `claude/skills/usar-auto-memory/SKILL.md` — destino: `usuario` (`~/.claude/skills/usar-auto-memory/`).
- Espelho en-US: `en-us/claude/skills/use-auto-memory/SKILL.md` (`mirror-of: usar-auto-memory`).

## Conflitos entre fontes

- **004, 005 e 013.** Sem conflito oficial. A doc separa: você escreve o `CLAUDE.md` (004, instruções estáveis); o Claude escreve a auto memory. O `HANDOFF.md` da 005 é nota manual entre agentes, versionável; a auto memory é local à máquina.
- **Memória do app Claude (014, 015).** Recurso diferente; não misturar.

## Pendências

- **Teste no Claude Code ainda não feito.** Para fechar: numa sessão, diga “lembre que neste projeto uso pnpm”; deve aparecer algo como “Saved 1 memory”; abra `/memory` → pasta da auto memory e veja o arquivo; numa sessão nova, pergunte qual gerenciador de pacotes usar.
