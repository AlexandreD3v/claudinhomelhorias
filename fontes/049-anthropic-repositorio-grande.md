# Fonte 049 — Configurar o Claude Code para repositório grande ou monorepo

- **URL:** https://code.claude.com/docs/en/large-codebases
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** Documentação oficial do Claude Code (Large codebases)
- **Tema:** claude-code
- **Status:** parcial

## Resumo

A doc de bases grandes junta quatro ajustes: `claudeMdExcludes` para pular CLAUDE.md e regras de pacotes onde você não trabalha, `Read` em `permissions.deny` para código gerado e vendorizado, `worktree.sparsePaths` para worktrees só com as pastas necessárias, e plugin de inteligência de código para achar definições sem varrer arquivos.

## O que foi lido

- [Large codebases](https://code.claude.com/docs/en/large-codebases): tabela de ajustes, exemplos de `claudeMdExcludes`, `Read(./**/dist/**/*)` etc., `worktree.sparsePaths`, aviso de caminho relativo ancorado no diretório da sessão.

## Insights acionáveis

### Insight 1 — Configurar o Claude Code para repositório grande ou monorepo

- **Ação:** aplicar só os ajustes que o repositório pede
- **Quando importa:** monorepo ou base com muito código gerado
- **Tipo de artefato:** skill (guia)
- **Destino de instalação:** usuario
- **Seção de origem:** Large codebases
- **Conferido na doc oficial:** sim

## Artefatos gerados

- [`claude/skills/configurar-repo-grande/SKILL.md`](../claude/skills/configurar-repo-grande/SKILL.md) (usuario)

## Conflitos

- **Complementa 004 e 019:** a 004 enxuga contexto e a 019 bloqueia leitura grande; aqui é configuração estática do repositório.
- **Exclusão estática × foco do dia:** `claudeMdExcludes` não é chave por tarefa; para focar num pacote, inicie o Claude nele.

## Pendências

Aplicar num monorepo real e medir `/context` antes e depois.
