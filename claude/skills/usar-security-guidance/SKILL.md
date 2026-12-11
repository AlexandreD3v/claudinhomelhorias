---
name: usar-security-guidance
description: >
  Guia do plugin oficial security-guidance: o que checa, requisitos (Python,
  git, pip e rede na primeira execução), instalação e custo.
when_to_use: >
  Quando o usuário quer que o Claude revise segurança das próprias mudanças,
  ou pergunta pelo plugin security-guidance.
argument-hint: ""
metadata:
  destino: usuario
  fonte: "050"
  url: "https://code.claude.com/docs/en/security-guidance"
  acesso: "2026-12-11"
---

# usar-security-guidance

Fontes: [Security guidance](https://code.claude.com/docs/en/security-guidance) e [plugin](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/security-guidance).

## Instalar

`/plugin install security-guidance@claude-plugins-official` (em sessão de terminal). Depois de instalado, roda sozinho.

## Requisitos

- Python 3.7+ no `PATH`; revisão de commit pede 3.10+.
- Repositório git (as revisões de fim de turno e de commit comparam com o git; fora dele, só a checagem por edição).
- Primeira execução: cria venv em `~/.claude/security/` e instala o Claude Agent SDK com pip (rede).

## O que faz

- Por edição: padrões perigosos (ex.: `innerHTML =`, `document.write`, desserialização insegura).
- Fim de cada turno: revisão por modelo, em segundo plano, do que o turno mudou.
- Commit: revisão do commit.

## Custo e cuidados

A revisão por turno consome tokens. Não substitui revisão humana nem análise estática do time.
