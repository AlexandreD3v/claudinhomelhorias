---
name: escolher-modo-permissao
description: >
  Guia para escolher o modo de permissão (default, acceptEdits, plan, auto,
  dontAsk, bypassPermissions) e configurar o Auto mode com
  autoMode.environment.
when_to_use: >
  Quando o usuário quer menos prompts, pergunta sobre Auto mode, plan mode
  ou bypass, ou o classificador bloqueia algo do ambiente da empresa.
argument-hint: ""
metadata:
  destino: usuario
  fonte: "055"
  url: "https://code.claude.com/docs/en/permission-modes"
  acesso: "2026-12-11"
---

# escolher-modo-permissao

Fontes: [Permission modes](https://code.claude.com/docs/en/permission-modes), [Auto mode config](https://code.claude.com/docs/en/auto-mode-config), [cobrança](https://code.claude.com/docs/en/auto-mode-classifier-billing).

## Modos

| Modo | Roda sem perguntar | Para |
| --- | --- | --- |
| `default` (`manual`) | leituras no diretório e ações sem aprovação | trabalho sensível |
| `acceptEdits` | leituras, edições e comandos de arquivo comuns | iterar em código que você revisa |
| `plan` | leituras (e comandos aprovados pelo classificador, se houver auto) | explorar antes de mudar |
| `auto` | o que o classificador aprova | menos prompts |
| `dontAsk` | leituras e ferramentas pré-aprovadas; o resto é negado | automação restrita |
| `bypassPermissions` | quase tudo | só contêiner ou VM isolada |

Troque com Shift+Tab. Padrão por máquina: `permissions.defaultMode` em `~/.claude/settings.json`. `auto` e `bypassPermissions` **não** valem no settings de projeto. Regras deny valem em todos os modos.

## Auto mode

- Por padrão confia só no diretório de trabalho e nos remotes do repositório.
- Acrescente infraestrutura confiável em `autoMode.environment` (usuário: `~/.claude/settings.json`) ou gere com `/auto-mode-setup`.
- As requisições do classificador contam como uso de tokens.
