# Fonte 060 — Gerenciar sessões: retomar, nomear, retomar por PR, /recap e /btw

- **URL:** https://code.claude.com/docs/en/sessions
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** Documentação oficial do Claude Code (Sessions, tabela de comandos)
- **Tema:** claude-code
- **Status:** parcial

## Resumo

As sessões são salvas continuamente em transcritos locais. `claude --continue` reabre a mais recente do diretório; `--resume` abre o seletor ou retoma por nome, ID ou caminho; `--from-pr <número>` filtra sessões ligadas a um PR. `/recap` gera um resumo de uma linha e `/btw` faz uma pergunta lateral que não entra na conversa.

## O que foi lido

- [Sessions](https://code.claude.com/docs/en/sessions): pontos de entrada, restauração do modo de permissão, seletor, transcritos.
- [Commands](https://code.claude.com/docs/en/commands): `/recap`, `/btw`.

## Insights acionáveis

### Insight 1 — Gerenciar sessões: retomar, nomear, retomar por PR, /recap e /btw

- **Ação:** nomear sessões longas e retomar pelo nome ou pelo PR
- **Quando importa:** trabalho que atravessa dias
- **Tipo de artefato:** skill (guia)
- **Destino de instalação:** usuario
- **Seção de origem:** Sessions; Commands
- **Conferido na doc oficial:** sim (`/recap` e `/btw` só pela tabela)

## Artefatos gerados

- [`claude/skills/gerenciar-sessoes/SKILL.md`](../claude/skills/gerenciar-sessoes/SKILL.md) (usuario)

## Conflitos

- **Complementa 005/009:** o handoff (005) guarda estado num arquivo; retomar a sessão traz a conversa inteira, com o custo de contexto dela.
- **/btw × contexto:** a pergunta lateral não entra na conversa, mas a fonte é só a linha da tabela.

## Pendências

Testar `--from-pr` num PR real.
