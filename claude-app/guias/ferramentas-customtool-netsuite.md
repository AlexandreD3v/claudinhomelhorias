# Ferramentas próprias (CustomTool) para o conector NetSuite

**Destino de instalação:** `app-claude` (este guia); o código vai num projeto SDF (`projeto`).

<!-- Fonte 041. Acesso 2026-12-11 17:59 (America/Sao_Paulo).
     - https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_162020236.html (fluxo de criação)
     - https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_1185045525.html (tipo de script Custom Tool)
     Status: NÃO testado. O código da Oracle não é copiado aqui: siga as páginas. -->

## Para que serve

O conector MCP do NetSuite (fonte 023) traz ferramentas padrão que **podem criar e alterar registros**. Em vez de liberar essas, você pode escrever ferramentas próprias, só de leitura, e expor apenas elas ao Claude.

## Como funciona (pela Oracle)

- Script SuiteScript 2.1 com `@NScriptType CustomTool`; entry points assíncronos; esquema de entrada e saída em JSON (estilo JSON-RPC).
- Objeto SDF **`toolset`** (scriptid com prefixo `custtoolset`) com `exposetoaiconnector="T"` para aparecer no conector.
- O objeto antigo `tool` será descontinuado no NetSuite 2027.1 e, desde a versão de setembro de 2026, não aceita deploy: use `toolset`.
- `N/http`, `N/https`, `N/llm` e `N/sftp` não funcionam numa custom tool.
- Depois do deploy, o arquivo não pode ser editado no File Cabinet; mude pelo SDF.
- O alcance continua limitado ao papel do usuário conectado.

## Passo a passo

1. Num projeto SDF de sandbox, siga [o fluxo da Oracle](https://docs.oracle.com/en/cloud/saas/netsuite/ns-online-help/article_162020236.html) para criar o script e o `toolset`.
2. Escreva só ferramentas de leitura (consulta SuiteQL parametrizada, leitura de um registro).
3. Faça o deploy (uma pessoa; ver fonte 024) e confira no app (Settings › Connectors) se as ferramentas aparecem.
4. Desligue no app as ferramentas padrão de escrita, se o seu plano permitir escolher ferramentas por conector.

## Limites

- Exige conhecimento de SDF e deploy; não é recurso do app em si.
- Não testado nesta sessão (sem conta NetSuite).
