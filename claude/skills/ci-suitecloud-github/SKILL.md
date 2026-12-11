---
name: ci-suitecloud-github
description: >
  Guia e modelo de GitHub Actions para projeto SDF: Jest, ESLint,
  project:validate --json e deploy --dryrun contra sandbox, com autenticação
  M2M oficial.
when_to_use: >
  Quando o usuário quer CI/CD para SuiteCloud, pergunta sobre SUITECLOUD_CI
  ou credentials_ci.p12, ou sobre validar no pipeline.
argument-hint: ""
metadata:
  destino: usuario
  fonte: "033"
  url: "https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_94164947835.html"
  acesso: "2026-12-11"
---

# ci-suitecloud-github

Guia para montar CI de um projeto SDF no GitHub Actions: Jest + ESLint + `project:validate --json` + `project:deploy --dryrun`, **sempre contra sandbox**. Modelo em [`modelo-workflow.yml`](modelo-workflow.yml).

## Autenticação máquina-a-máquina (Oracle)

Pela [página oficial](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_94164947835.html):
1. Gere uma passkey forte (32–100 caracteres alfanuméricos) e defina `SUITECLOUD_CI_PASSKEY` localmente.
2. **Uma pessoa** roda `suitecloud account:setup:ci` localmente; o CLI cria `~/.suitecloud-sdk/credentials_ci.p12`, cifrado com a passkey. Guarde o auth ID.
3. No CI: coloque o `.p12` na home do usuário do runner, defina `SUITECLOUD_CI=1` e a mesma `SUITECLOUD_CI_PASSKEY`.
4. `project.json` com `"defaultAuthId"` igual ao auth ID (o CLI não troca isso no pipeline).

## CLI 4.0 (release notes)

- `project:validate` agora valida **no servidor** (a validação local saiu): precisa de credencial de conta.
- Exige Node 24 LTS; saída `--json`.

## Cuidados

- Segredos (`SUITECLOUD_CI_PASSKEY`, `.p12` em base64) só como secrets do repositório; só sandbox.
- O hook `bloquear-deploy-suitecloud` (fonte 024) impede o Claude de rodar `account:setup:ci`; isso é de propósito.
- Pipeline verde não é teste funcional.
