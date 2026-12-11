# Fonte 055 — Escolher o modo de permissão e configurar o Auto mode

- **URL:** https://code.claude.com/docs/en/permission-modes
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** Documentação oficial do Claude Code (permission modes, auto mode config, cobrança do classificador)
- **Tema:** claude-code
- **Status:** parcial

## Resumo

Os modos (`default`/`manual`, `acceptEdits`, `plan`, `auto`, `dontAsk`, `bypassPermissions`) definem o que roda sem perguntar; regras deny valem em todos. No Auto mode, um classificador bloqueia o que julga irreversível ou fora do ambiente; por padrão só confia no diretório e nos remotes do repositório, e `autoMode.environment` amplia isso. As chamadas do classificador contam como uso de tokens.

## O que foi lido

- [Permission modes](https://code.claude.com/docs/en/permission-modes): tabela de modos, Shift+Tab, `defaultMode`, `auto`/`bypassPermissions` não valem em settings de projeto, v2.1.283+ começa em auto.
- [Auto mode config](https://code.claude.com/docs/en/auto-mode-config): `autoMode.environment`, `/auto-mode-setup`, escopos.
- [Cobrança do classificador](https://code.claude.com/docs/en/auto-mode-classifier-billing): requisições contam como uso de tokens.

## Insights acionáveis

### Insight 1 — Escolher o modo de permissão e configurar o Auto mode

- **Ação:** escolher o modo por tarefa e configurar o ambiente confiável
- **Quando importa:** sessões com muitos prompts ou trabalho em repositório sensível
- **Tipo de artefato:** skill (guia)
- **Destino de instalação:** usuario
- **Seção de origem:** Permission modes; Auto mode config
- **Conferido na doc oficial:** sim

## Artefatos gerados

- [`claude/skills/escolher-modo-permissao/SKILL.md`](../claude/skills/escolher-modo-permissao/SKILL.md) (usuario)

## Conflitos

- **Auto mode × controle:** menos prompts, mas um segundo modelo decide; para conversão com credencial de sandbox, mantenha os deny e hooks (fontes 012, 024, 025).
- **Padrão novo:** a doc diz que a partir da v2.1.283 o auto é o modo inicial em sessões interativas; em versões anteriores, só em alguns planos. Confira com `/status`.
- **Sobreposição com a 012:** a 012 cobre deny e sandbox; aqui é a escolha do modo.

## Pendências

Conferir em qual modo as sessões deste usuário começam e se o classificador está disponível na conta.
