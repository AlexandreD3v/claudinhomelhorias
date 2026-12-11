# Fonte 029 — ESLint com eslint-plugin-suitescript como feedback determinístico (hook PostToolUse)

- **URL:** https://github.com/acdvs/eslint-plugin-suitescript
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** acdvs/eslint-plugin-suitescript (comunitário, MIT) + documentação oficial de hooks
- **Tema:** claude-code
- **Status:** parcial

## Resumo

O `eslint-plugin-suitescript` (3.0.0, MIT) valida `@NApiVersion`/`@NScriptType`, interfaces de entry point, nomes de módulos `N/` e globais. Com um hook `PostToolUse`, cada gravação de `.js`/`.ts` passa pelo ESLint do projeto; se falhar, o exit 2 leva o erro ao Claude, que corrige na hora. O hook não instala nada: usa `node_modules/.bin/eslint` do projeto, se existir.

## O que foi lido

- [README do plugin](https://github.com/acdvs/eslint-plugin-suitescript) (comunitário): ESLint ≥ 9, config flat (`eslint.config.js`), regras de anotação e entry point; o README fala em "SuiteScript v1/v2".
- [Hooks](https://code.claude.com/docs/en/hooks): `PostToolUse` com exit 2 mostra o stderr ao Claude; a ferramenta já rodou.
- Alternativa Biome: [https://github.com/nemchik/biome-plugin-suitescript](https://github.com/nemchik/biome-plugin-suitescript) (Biome ≥ 2.6.4, Node ≥ 24; comunitário).

## Insights acionáveis

### Insight 1 — erro de lint volta ao Claude na hora

- **Ação:** instalar ESLint + plugin no projeto (devDependency) e o hook
- **Quando importa:** projetos SDF com Node
- **Tipo de artefato:** hook + bloco de settings
- **Destino de instalação:** projeto
- **Seção de origem:** Hooks › exit code 2 por evento
- **Conferido na doc oficial:** sim, a semântica do PostToolUse; as regras do plugin são do autor, não da Oracle

## Artefatos gerados

- [`claude/hooks/rodar-eslint-suitescript.sh`](../claude/hooks/rodar-eslint-suitescript.sh) + [`bloco-rodar-eslint-suitescript.json`](../claude/hooks/bloco-rodar-eslint-suitescript.json) (projeto; testado com ESLint falso)

## Conflitos

- **"v1/v2" × 2.1:** o README do plugin descreve SuiteScript v1/v2; confira no seu código 2.1 (arrow functions, `const`) antes de adotar.
- **ESLint × Biome:** o plugin Biome cobre o mesmo terreno e exige Node ≥ 24; escolha um, não os dois.
- **Fonte de verdade de entry point:** este plugin e a skill de modelos (fonte 045) checam entry points; em divergência, vale a doc da Oracle.

## Pendências

Instalar o plugin num projeto real (`npm install --save-dev eslint eslint-plugin-suitescript`) e testar o hook numa sessão.
