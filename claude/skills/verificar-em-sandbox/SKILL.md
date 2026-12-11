---
name: verificar-em-sandbox
description: >
  Guia experimental do suitescript-verify (probes só em sandbox, aprovação
  humana de escrita). Pacote novo e não auditado; não instala nada.
when_to_use: >
  Só quando o usuário digita /verificar-em-sandbox.
argument-hint: ""
disable-model-invocation: true
metadata:
  destino: usuario
  fonte: "043"
  url: "https://github.com/nemchik/suitescript-verify"
  acesso: "2026-12-11"
---

# verificar-em-sandbox

**Experimental, só guia.** O [`suitescript-verify`](https://github.com/nemchik/suitescript-verify) (npm 3.0.0, MIT, publicado em 9 dez 2026) é muito novo, de autor único e **não auditado**. Não instale por padrão.

## O que promete (README e `guide/agents.md`)

- Probes que rodam **só em sandbox** para descobrir o que um módulo faz de fato, em vez de supor.
- Cada escrita precisa de aprovação de uma pessoa no terminal.
- Saída limpa de identificadores da conta.
- "Nunca aceita a licença da Oracle": você instala o CLI da Oracle à parte.

## Setup (feito por uma pessoa)

Exige certificado, papel e o deploy de um runner (RESTlet) na conta. O Claude não deve fazer nada disso (ver hook da fonte 024).

## Quando considerar

Dúvida de comportamento que a doc não resolve (ex.: o que um campo devolve num tipo de registro). Antes, tente a doc da Oracle e um teste Jest (fonte 031).

## Se decidir avaliar

1. Leia o código do pacote e o `guide/agents.md` no repositório.
2. Instale num diretório de teste, aponte para um sandbox descartável.
3. Mantenha a aprovação de escrita ligada.
