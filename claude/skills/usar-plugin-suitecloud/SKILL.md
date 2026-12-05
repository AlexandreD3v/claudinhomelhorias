---
name: usar-plugin-suitecloud
description: >
  Guia do plugin oficial netsuite-suitecloud (Oracle) no Claude Code: como
  instalar, qual das 8 skills da Oracle usar em cada etapa e a ordem
  analyze → convert → validate → sandbox da netsuite-suitescript-upgrade,
  com alvo sempre SuiteScript 2.1. Use ao converter ou revisar SuiteScript
  com as skills da Oracle. Não copia as skills; aponta para elas.
when_to_use: >
  O usuário quer converter SuiteScript 1.0/2.0/2.x para 2.1 com o plugin da
  Oracle, pergunta qual skill da Oracle usar, ou precisa instalar o plugin
  netsuite-suitecloud.
argument-hint: "[arquivo ou pasta de scripts]"
metadata:
  destino: usuario
  fonte: "020"
  url: "https://claude.com/marketplace/plugins/netsuite-suitecloud"
  acesso: "2026-12-05"
---

# usar-plugin-suitecloud

Guia para as skills oficiais da Oracle. Elas **não** estão neste repositório: instale o plugin. Alvo de conversão: **sempre SuiteScript 2.1**.

## 1. Instalar

- No Claude Code: `/plugin install netsuite-suitecloud@claude-plugins-official` abre o painel do plugin; escolha o escopo (User, Project ou Local). Prefira Project se só os repositórios NetSuite precisam das skills.
- Instalado pela aba Code do app, o plugin vale só no Claude Code; o Cowork pede instalação à parte (Oracle).
- Instalada pelo plugin, a skill aparece como `/netsuite-suitecloud:<skill>`. Os exemplos da Oracle usam `/<skill>` (instalação solta). Confira digitando `/`.

## 2. Converter (netsuite-suitescript-upgrade)

Ordem que a Oracle recomenda:

1. **Inventário:** liste os scripts e a versão de cada um (`@NApiVersion`).
2. **analyze** `<arquivo>`: APIs 1.0 usadas, sem mapeamento e mudanças incompatíveis.
3. **2.0/2.x de servidor:** antes de trocar a anotação, teste em sandbox as preferências de execução 2.1 da conta.
4. **convert** `<arquivo> --dry-run` para ver sem gravar; depois `--annotated` para gravar com comentários do que mudou. `--verbose` detalha. Preserve IDs de script, comportamento de deployment, módulos próprios e lógica.
5. **explain** `<API 1.0>` para uma dúvida pontual (ex.: `explain nlapiSearchRecord`).
6. **validate** `<arquivo>`: checagem estática (nenhum `@NApiVersion 1.0/2.0/2.x`, nenhum `nlapi*`/`nlobj*`).
7. **Teste funcional em sandbox.** `validate` não substitui; não mude produção só porque a conversão terminou sem erro.

Para o processo sem o plugin, use a skill `converter-suitescript-21`.

## 3. As outras skills do plugin

| Skill da Oracle | Quando usar |
| --- | --- |
| `netsuite-suitescript-records-reference` | IDs de registro, campo e sublista; não suponha IDs |
| `netsuite-sdf-safe-guide` | práticas SAFE num projeto SDF, antes de deploy |
| `netsuite-sdf-roles-and-permissions` | papéis e permissões de SDF |
| `netsuite-owasp-secure-coding` | revisar segurança do código convertido |
| `netsuite-sdf-project-documentation` | documentar o projeto SDF |
| `netsuite-suitescript-learning` | estudar SuiteScript |
| `netsuite-uif-spa-reference` | só para UIF / single-page apps |

## Cuidados

- O exemplo de `settings` do `SKILL.md` da Oracle cita `netsuite-sdf-leading-practices` e `netsuite-suitescript-reference`; os nomes reais são `netsuite-sdf-safe-guide` e `netsuite-suitescript-records-reference`. Use os reais em regras de permissão.
- Se o hook `bloquear-nlapi-em-21` (fonte 022) estiver instalado, troque a anotação para 2.1 por último ou grave o arquivo convertido inteiro de uma vez.

Fontes: 020 (plugin e skill de upgrade), 021 (processo oficial). Não testado no Claude Code.
