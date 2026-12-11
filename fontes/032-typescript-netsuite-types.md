# Fonte 032 — Tipos TypeScript para SuiteScript 2.1 e regra "edite o .ts, nunca o JS compilado"

- **URL:** https://github.com/headintheclouddev/typings-suitescript-2.1
- **Acesso:** 2026-12-11 17:59 (America/Sao_Paulo)
- **Autor / site:** headintheclouddev/typings-suitescript-2.1 (comunitário, MIT) + Seamset (layout ts/, comunitário)
- **Tema:** claude-code
- **Status:** parcial

## Resumo

Os tipos `@hitc/netsuite-types` (2026.2.11, MIT) descrevem as APIs 2.1, o que reduz erro de assinatura. A Seamset sugere escrever em `ts/` e compilar para `FileCabinet/SuiteScripts/`. Aqui vira um hook `PreToolUse` (padrão 011) que, só em projeto com `tsconfig.json`, bloqueia edição de `.js` na pasta compilada.

## O que foi lido

- [typings-suitescript-2.1](https://github.com/headintheclouddev/typings-suitescript-2.1): pacote npm `@hitc/netsuite-types`.
- [Seamset](https://seamset.com/guides/ai-suitescript-development) (comunitário): layout `ts/` → compilado.

## Insights acionáveis

### Insight 1 — editar só a origem

- **Ação:** instalar os tipos e o hook num projeto TypeScript
- **Quando importa:** projetos SDF em TypeScript
- **Tipo de artefato:** hook + bloco de settings
- **Destino de instalação:** projeto
- **Seção de origem:** padrão de hook da 011; doc de hooks
- **Conferido na doc oficial:** sim para o hook; tipos e layout são comunitários

## Artefatos gerados

- [`claude/hooks/proteger-js-compilado.sh`](../claude/hooks/proteger-js-compilado.sh) + [`bloco-proteger-js-compilado.json`](../claude/hooks/bloco-proteger-js-compilado.json) (projeto; testado com JSON simulado)

## Conflitos

- **TypeScript × JavaScript direto:** tipos ajudam o Claude, mas mudam o build. Só adote se o time quer compilar.
- **Qual pacote de tipos:** há alternativas (`@btonasse/suitescript-types`, `suitescript-types`); escolha uma.

## Pendências

Testar num projeto TypeScript real; ajustar `PASTA_COMPILADA` se o `outDir` for outro.
