---
name: checar-compat-suitescript
description: >
  Guia para avaliar o eslint-plugin-suitescript-compat (preview 0.x, não
  auditado) que checa 2.0/2.x × 2.1 e tags de entry point. Não instala nada.
when_to_use: >
  Quando o usuário quer checar arquivos 2.0/2.x que o hook de nlapi não
  cobre, ou pergunta por lint de compatibilidade SuiteScript.
argument-hint: ""
disable-model-invocation: true
metadata:
  destino: usuario
  fonte: "030"
  url: "https://github.com/hannasdev/eslint-plugin-suitescript-compat"
  acesso: "2026-12-11"
---

# checar-compat-suitescript

Guia, não instalação. O pacote [`eslint-plugin-suitescript-compat`](https://github.com/hannasdev/eslint-plugin-suitescript-compat) (0.2.6, MIT) é **preview, versão 0.x, não auditado e não afiliado à Oracle**. Não instale por padrão; avalie num branch.

## O que ele checa (pelo README)

- exige `@NApiVersion`/`@NScriptType` nos arquivos de entry point;
- sinaliza módulos só-2.1 em arquivo anotado 2.0 ou 2.x;
- aponta sintaxe arriscada em 2.0;
- opcionalmente exige 2.0 ou 2.1 explícito em vez de 2.x.

## Por que interessa

O hook `bloquear-nlapi-em-21` (fonte 022) só olha arquivos anotados 2.1; um 2.0/2.x com problema passa. Esta regra cobre esse buraco.

## Se decidir avaliar

1. Num branch, `npm install --save-dev eslint eslint-plugin-suitescript-compat` e siga o README para o `eslint.config.js`.
2. Rode `npx eslint FileCabinet/SuiteScripts` e compare os achados com a revisão manual.
3. Só então deixe o hook `rodar-eslint-suitescript` (fonte 029) chamá-lo.

Não substitui `suitecloud project:validate` nem teste na conta.
