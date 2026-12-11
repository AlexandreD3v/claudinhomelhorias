---
name: revisar-com-code-review
description: >
  Guia do /code-review local, do REVIEW.md (regras só de revisão, lido da
  branch padrão do origin) e do /eval-builder para medir quais bugs passados
  a revisão pega.
when_to_use: >
  Antes de abrir um PR, quando o usuário quer revisão local de bugs, ou
  pergunta sobre REVIEW.md e /eval-builder.
argument-hint: ""
metadata:
  destino: usuario
  fonte: "053"
  url: "https://code.claude.com/docs/en/code-review-local"
  acesso: "2026-12-11"
---

# revisar-com-code-review

Fontes: [/code-review](https://code.claude.com/docs/en/code-review-local) e [/eval-builder](https://code.claude.com/docs/en/eval-builder).

## /code-review

`/code-review` (ou `/review`) revisa a branch atual e as mudanças não commitadas atrás de bugs de correção e relata na conversa; você pode pedir que aplique as correções. Também aceita PR ou caminho como alvo.

## REVIEW.md

- Regras só de revisão, na raiz. Modelo: [`modelo-review.md`](modelo-review.md).
- O review segue o `REVIEW.md` da **branch padrão do `origin`**, no último fetch. Exige v2.1.333+.
- Mudou o arquivo? Merge na branch padrão e `git fetch`.

## /eval-builder

Monta um eval que roda `/code-review` em PRs antigos do histórico e mostra quais bugs passados ele pegaria. Use o resultado para afinar o `REVIEW.md`.
