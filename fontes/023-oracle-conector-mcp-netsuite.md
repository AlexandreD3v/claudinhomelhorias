# Fonte 023 — conector MCP oficial do NetSuite (NetSuite AI Connector) no app Claude e no Claude Code

- **URL:** https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_0714082142.html
- **Acesso:** 2026-12-05 20:01 (America/Sao_Paulo)
- **Autor / site:** Oracle NetSuite Help Center: [conectar um cliente de IA](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/section_0714082142.html), [Standard Tools](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_143403258.html), [instalação](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_0902023450.html), [FAQ](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_4160616848.html) e [skills do conector no app Claude](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_0611102646.html). Doc oficial do Claude Code: [MCP](https://code.claude.com/docs/en/mcp).
- **Tema:** ambos
- **Status:** parcial

## Resumo

O NetSuite AI Connector Service é um servidor MCP remoto da Oracle (HTTP streamable, OAuth 2.0 com PKCE). Pré-requisitos na conta: Server SuiteScript, OAuth 2.0 e REST Web Services ligados; a SuiteApp de Standard Tools instalada; um papel **não-Administrador** com as permissões MCP Server Connection, OAuth 2.0 Access Tokens e REST Web Services (o papel Administrator não é suportado). As ferramentas incluem SuiteQL só leitura, relatórios, buscas salvas, arquivos e **criar, ler, atualizar e transformar registros**. No app Claude: adicionar o conector (busca e ferramentas › Add connectors, ou Settings › Connectors › Add custom connector) e, se quiser, subir as skills do conector. No Claude Code: `claude mcp add --transport http` e autenticar em `/mcp`. Para conversão, o uso é consultar IDs de registro e campo reais do sandbox, e não inventar.

## O que foi lido

- As páginas acima. Da FAQ: requisitos do cliente (MCP remoto, protocolo 2025-06-18, HTTP streamable, OAuth 2.0 com PKCE; “Claude Pro e ChatGPT” citados como suportados), papel e permissões, registro de integração criado sozinho na primeira conexão (pode ficar pendente até ser habilitado), serviço gratuito (o cliente de IA pode exigir plano pago) e o aviso de que, sem `/all` no fim da URL, a conexão aparece desconectada.
- Skills do conector no app: ligar execução de código (Settings › Capabilities; em plano de time, o owner da organização), depois Customize › Skills › + Create skill › enviar o ZIP. Skills enviadas são privadas até serem compartilhadas. As skills citadas são `netsuite-ai-connector-instructions` e `netsuite-finance-analyst`.
- A FAQ cita uma página “How to Connect Claude Code to NetSuite Using the NetSuite AI Connector” no SuiteAnswers (exige login; não lida).

## Insights acionáveis

### Insight 1 — Conectar o NetSuite com papel dedicado, não-Administrador (C6)

- **Ação:** crie um papel próprio para o conector, com só as permissões exigidas e acesso de registro mínimo, de preferência num **sandbox**. Conecte no app Claude pelo conector NetSuite ou, no Claude Code, com `claude mcp add --transport http netsuite https://<accountid>.suitetalk.api.netsuite.com/services/mcp/v1/all` e `/mcp` para o OAuth.
- **Quando importa:** antes de deixar qualquer cliente de IA ver dados reais da conta.
- **Tipo de artefato:** guia do app (e seção de Claude Code no `USO.md`)
- **Destino de instalação:** `configuracoes` (conector) e `app-claude` (guia)
- **Seção de origem:** FAQ (papel, permissões, URL), página de conexão (caminho no claude.ai), Standard Tools (escrita).
- **Conferido na doc oficial:** sim (Oracle; e a doc de MCP do Claude Code para o comando). Não testado: não há conta NetSuite nesta sessão.

### Insight 2 — Projeto do app dedicado à conversão (C9)

- **Ação:** um Projeto do claude.ai só para conversão, com memória isolada (fonte 014), o checklist da fonte 021 como conhecimento do projeto e o conector NetSuite ligado só para consulta de metadados no sandbox.
- **Quando importa:** quem converte pelo app, não pelo Claude Code.
- **Tipo de artefato:** guia do app
- **Destino de instalação:** `app-claude`
- **Conferido na doc oficial:** o mecanismo de memória isolada é o da fonte 014; o resto é composição de peças oficiais, sem recurso novo.

## Artefatos gerados

- `claude-app/guias/conector-netsuite-e-projeto-de-conversao.md` — destino: `app-claude` (conector em `configuracoes`).
- Espelho en-US: `en-us/claude-app/guides/netsuite-connector-and-conversion-project.md`.
- A parte de Claude Code (comando `claude mcp add`) está neste guia e em `USO.md` / `en-us/USAGE.md`; não há arquivo de configuração MCP versionado, porque a URL depende do ID da conta.

## Conflitos

- **O conector pode criar e alterar registros.** Um lado: o uso aqui é só consultar metadados (SuiteQL só leitura). Outro lado: as Standard Tools incluem criar, atualizar e transformar registros, com o alcance do papel usado. Use um papel não-Administrador dedicado (o Administrator nem é suportado), de preferência em sandbox, e confira cada chamada de escrita antes de aprovar.
- **URL `/all` × URL da SuiteApp.** A página de conexão mostra `…/services/mcp/v1/suiteapp/com.netsuite.mcpstandardtools`; a FAQ diz para chamar `…/services/mcp/v1/all` e que, sem `/all`, a conexão aparece desconectada. Os dois lados são da Oracle; teste primeiro `/all`.
- **Clientes suportados.** A FAQ cita “Claude Pro e ChatGPT”; não cita o Claude Code nominalmente, embora aponte para um artigo do SuiteAnswers sobre ele (não lido). O comando do Claude Code segue a doc de MCP da Anthropic e não foi testado.
- **Fonte 006** (skills pelo MCP): as skills do conector chegam por upload de ZIP no app, não pelo próprio MCP.
- **Fonte 014:** a memória isolada do projeto é a de lá; aqui só se aplica à conversão.

## Pendências

- Não testado: falta uma conta (sandbox) NetSuite com a SuiteApp, o papel dedicado e um cliente conectado. Conferir qual URL funciona (`/all` ou a da SuiteApp) e se o registro de integração precisa ser habilitado à mão.
