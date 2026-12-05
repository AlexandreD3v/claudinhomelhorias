# Conector NetSuite (MCP) e projeto de conversão no app Claude

**Destino de instalação:** `configuracoes` (o conector) e `app-claude` (o projeto de conversão; web ou Claude Desktop).

<!-- Fonte 023. Acesso 2026-12-05 20:01 (America/Sao_Paulo).
     - https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_0714082142.html (conectar)
     - https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_4160616848.html (FAQ)
     - https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_143403258.html (Standard Tools)
     - https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_0611102646.html (skills no app)
     - https://code.claude.com/docs/en/mcp (Claude Code)
     Status: NÃO testado (sem conta NetSuite nesta sessão). -->

O NetSuite AI Connector Service é o servidor MCP oficial da Oracle. Para conversão de SuiteScript, use-o para **consultar** IDs reais de registro e campo no sandbox, em vez de o Claude supor.

## Antes de conectar (na conta NetSuite, de preferência sandbox)

1. Ligue Server SuiteScript, OAuth 2.0 e REST Web Services.
2. Instale a SuiteApp de Standard Tools ([instalação](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_0902023450.html)).
3. Crie um **papel dedicado, não-Administrador**, com as permissões MCP Server Connection, OAuth 2.0 Access Tokens e REST Web Services, e acesso de registro mínimo. O papel Administrator não é suportado.

> **Atenção:** as Standard Tools podem **criar, atualizar e transformar registros**, não só ler. O alcance é o do papel. Use o papel dedicado, prefira sandbox e leia cada chamada de escrita antes de aprovar.

## Conectar no app Claude

- Pelo conector: busca e ferramentas › **Add connectors** › NetSuite AI connector, com a URL da sua conta.
- Ou como conector personalizado: **Settings › Connectors › Add custom connector**.
- URL: a página de conexão da Oracle mostra `https://<accountid>.suitetalk.api.netsuite.com/services/mcp/v1/suiteapp/com.netsuite.mcpstandardtools`; a FAQ diz para usar `https://<accountid>.suitetalk.api.netsuite.com/services/mcp/v1/all` e que, sem `/all`, a conexão aparece desconectada. Teste primeiro `/all`.
- Na primeira conexão, o NetSuite cria um registro de integração (Setup › Integration › Manage Integrations); ele pode ficar pendente até você habilitá-lo.
- O serviço é gratuito; o cliente de IA pode exigir plano pago (a FAQ cita Claude Pro).

### Skills do conector (opcional)

Ligue a execução de código (Settings › Capabilities; em plano de time, o owner da organização), depois Customize › Skills › + Create skill e envie o ZIP da skill. As da Oracle para o conector são `netsuite-ai-connector-instructions` e `netsuite-finance-analyst` (análise financeira, não conversão). Skills enviadas são privadas até você compartilhar.

## No Claude Code (mesmo servidor)

```bash
claude mcp add --transport http netsuite https://<accountid>.suitetalk.api.netsuite.com/services/mcp/v1/all
```

Depois rode `/mcp` para fazer o OAuth. Sem `--scope`, fica no escopo local (só você, neste projeto). Não testado; a FAQ da Oracle não cita o Claude Code nominalmente.

## Projeto de conversão no app

1. Crie um Projeto só para conversão, com memória isolada do resto da conta (guia [`projetos-com-memoria-isolada.md`](projetos-com-memoria-isolada.md), fonte 014).
2. Nas instruções do projeto: alvo sempre SuiteScript 2.1; ordem estrutura → chamadas pelo mapa oficial → APIs sem mapeamento → registro de script → validação → sandbox; nunca supor IDs; nunca alterar produção.
3. Como conhecimento do projeto, o checklist da skill `converter-suitescript-21` (fonte 021) e o [mapa oficial 1.0 → 2.x](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/chapter_4752722762.html).
4. Ligue o conector NetSuite só quando precisar consultar metadados no sandbox.

## Como testar

No sandbox, com o papel dedicado: conecte, peça uma consulta SuiteQL de leitura (ex.: os campos de um tipo de registro) e confira se o app pede aprovação. Confira qual URL funcionou e se o registro de integração precisou ser habilitado. Não peça escrita.
