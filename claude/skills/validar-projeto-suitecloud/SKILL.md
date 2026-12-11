---
name: validar-projeto-suitecloud
description: >
  Roda suitecloud project:validate --json contra o sandbox e resume os
  erros. Só sob demanda: no CLI 4.0 a validação usa a conta.
when_to_use: >
  Só quando o usuário digita /validar-projeto-suitecloud.
argument-hint: ""
disable-model-invocation: true
metadata:
  destino: usuario
  fonte: "034"
  url: "https://code.claude.com/docs/en/skills"
  acesso: "2026-12-11"
---

# validar-projeto-suitecloud

Só roda quando você chama `/validar-projeto-suitecloud` (a skill tem `disable-model-invocation: true`). No SuiteCloud CLI 4.0, `project:validate` valida **no servidor** ([release notes](https://github.com/oracle/netsuite-suitecloud-sdk/releases)): cada execução usa a credencial de uma conta. Por isso não é hook automático.

## Antes

- Uma pessoa já configurou o auth ID do **sandbox** (o hook `bloquear-deploy-suitecloud`, fonte 024, impede o Claude de rodar `account:setup`).
- `project.json` aponta para esse auth ID (`defaultAuthId`).

## Passos

1. Confirme com o usuário qual auth ID e que é sandbox. Se houver dúvida, pare.
2. Rode `suitecloud project:validate --json` na raiz do projeto SDF (acrescente `--server` só se a sua versão do CLI pedir; confira em `suitecloud project:validate --help`).
3. Resuma o JSON: erros por arquivo e linha, avisos à parte. Não corrija nada sem pedido.
4. Se o comando pedir login ou aceitar licença, pare e devolva para a pessoa.

Nunca rode `project:deploy` sem `--dryrun` a partir desta skill.
