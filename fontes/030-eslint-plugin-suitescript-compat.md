# Fonte 030 — Checar compatibilidade 2.0/2.x × 2.1 com eslint-plugin-suitescript-compat (só guia)

- **URL:** https://github.com/hannasdev/eslint-plugin-suitescript-compat
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** hannasdev/eslint-plugin-suitescript-compat (comunitário, preview, MIT)
- **Tema:** claude-code
- **Status:** parcial

## Resumo

Plugin ESLint em preview que exige as tags de entry point e sinaliza módulos só-2.1 em arquivos 2.0/2.x. Cobre o buraco do hook da fonte 022. Por ser 0.x e não auditado, vira só uma skill-guia; nada é instalado por padrão.

## O que foi lido

- [README](https://github.com/hannasdev/eslint-plugin-suitescript-compat): regras, aviso de preview e de não afiliação à Oracle; npm 0.2.6 (MIT).

## Insights acionáveis

### Insight 1 — cobrir 2.0/2.x que o hook da 022 deixa passar

- **Ação:** avaliar num branch antes de ligar no hook da 029
- **Quando importa:** bases com mistura de 2.0, 2.x e 2.1
- **Tipo de artefato:** skill (guia)
- **Destino de instalação:** usuario
- **Seção de origem:** README do plugin
- **Conferido na doc oficial:** não há doc oficial; pacote comunitário

## Artefatos gerados

- [`claude/skills/checar-compat-suitescript/SKILL.md`](../claude/skills/checar-compat-suitescript/SKILL.md) (usuario; guia, não instala)

## Conflitos

- **Cobertura × maturidade:** cobre um buraco real, mas é preview 0.x de autor único. Por isso fica como guia, não como dependência.

## Pendências

Avaliar num projeto real e decidir se vira recomendação.
