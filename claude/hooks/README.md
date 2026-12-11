# Hooks

**Destino de instalação dos exemplos desta pasta:** `projeto` (script em `.claude/hooks/` e bloco mesclado em `.claude/settings.json`). O valor está também no cabeçalho de [`exemplo.sh`](exemplo.sh). O JSON de [`bloco-exemplo.json`](bloco-exemplo.json) não leva chave extraoficial, para poder ser mesclado.

O Claude Code **não** carrega esta pasta sozinho. Hooks se declaram no objeto `hooks` de um arquivo de settings (`.claude/settings.json`, `.claude/settings.local.json` ou `~/.claude/settings.json`). Os scripts aqui são o `command` apontado por essa config.

**Guia oficial:** [Automate actions with hooks](https://code.claude.com/docs/en/hooks-guide) e a [referência](https://code.claude.com/docs/en/hooks). Na sessão, confira com `/hooks`.

**Instalação:**

1. Copie o script para o projeto (por convenção, `.claude/hooks/`) e dê permissão de execução no macOS/Linux (`chmod +x`).
2. Mescle o bloco JSON correspondente no `settings.json` de destino. Não substitua o arquivo inteiro se ele já tiver outros hooks.
3. Para regras que não podem falhar junto com o hook, a referência oficial descreve `onFailure: "block"` no handler.

Formato típico (evento → lista de matchers → handlers):

```json
{
  "hooks": {
    "PostToolUse": [
      {
        "matcher": "Edit|Write",
        "hooks": [
          {
            "type": "command",
            "command": "./.claude/hooks/exemplo.sh"
          }
        ]
      }
    ]
  }
}
```

O matcher vazio (`""`) combina com todos os eventos daquele tipo. O script recebe JSON em stdin (campos como `tool_input`). Exit `0` deixa seguir; exit `2` em geral bloqueia e envia stderr de volta ao Claude.

Arquivos deste pacote: [`exemplo.sh`](exemplo.sh) e o bloco em [`bloco-exemplo.json`](bloco-exemplo.json). São didáticos — instale só se quiser um ponto de partida.

## Hooks da fonte 011

**Destino de instalação:** `projeto` (script em `.claude/hooks/`, bloco mesclado em `.claude/settings.json`). Requer `jq`.

- [`proteger-arquivos.sh`](proteger-arquivos.sh) + [`bloco-proteger-arquivos.json`](bloco-proteger-arquivos.json) — `PreToolUse` em `Edit|Write`; sai 2 para `.env`, `package-lock.json` e `.git/` (exemplo oficial “Block edits to protected files”). Não cobre shell: combine com `permissions.deny` e o sandbox (fonte 012).
- [`bloco-formatar-prettier.json`](bloco-formatar-prettier.json) — `PostToolUse` em `Edit|Write` que roda o Prettier (exemplo oficial). Opcional; também serve em `usuario` (`~/.claude/settings.json`).

Para enforcement real, a doc oficial pede hook `command`, `http` ou `mcp_tool` e `onFailure: "block"` se a ação deve parar quando o hook quebrar. Detalhe: [`fontes/011-oficial-hooks-deterministicos.md`](../../fontes/011-oficial-hooks-deterministicos.md).

## Hooks da fonte 019

**Destino de instalação:** `projeto` (scripts em `.claude/hooks/`, blocos mesclados em `.claude/settings.json`). Requer `jq`.

- [`bloquear-leitura-grande.sh`](bloquear-leitura-grande.sh) + [`bloco-bloquear-leitura-grande.json`](bloco-bloquear-leitura-grande.json) — `PreToolUse` em `Read`; sai 2 se a leitura for do arquivo inteiro e ele tiver mais de 350 linhas (ou `DESVIAR_IO_MIN_LINHAS` / `OFFLOAD_IO_MIN_LINES`). Deixa passar `offset`/`limit`, arquivo pequeno e os subagentes `leitor-barato`, `cheap-reader`, `gerador-boilerplate` e `boilerplate-writer` (`agent_type`). O bloco traz `onFailure: "block"`.
- [`bloquear-cat-grande.sh`](bloquear-cat-grande.sh) + [`bloco-bloquear-cat-grande.json`](bloco-bloquear-cat-grande.json) — `PreToolUse` em `Bash`; sai 2 para `cat`/`less`/`more` (e `tail -n +1`) em arquivo grande. Deixa passar `head`, `head -N`, `tail -n 20`, pipes e redirecionamento de stdout. O bloco traz `onFailure: "block"`.

Instale junto da skill [`desviar-io-pesado`](../skills/desviar-io-pesado/SKILL.md) e dos subagentes. Sem o subagente, o hook só bloqueia e não tem para onde desviar. Mescle com os hooks da fonte 011; não substitua o `settings.json`.

## Hooks da fonte 022

**Destino de instalação:** `projeto` (script em `.claude/hooks/`, bloco mesclado em `.claude/settings.json`). Requer `jq`.

- [`bloquear-nlapi-em-21.sh`](bloquear-nlapi-em-21.sh) + [`bloco-bloquear-nlapi-em-21.json`](bloco-bloquear-nlapi-em-21.json) — `PreToolUse` em `Write|Edit`, só `.js`/`.ts`; sai 2 se o arquivo resultante declara `@NApiVersion 2.1` e ainda tem `nlapi*`/`nlobj*` (um script 2.1 não pode chamar APIs 1.0). Deixa passar o arquivo 1.0 sem anotação 2.1, o 2.1 limpo e outros tipos de arquivo. Para `Edit`, o resultado é aproximado (arquivo sem o `old_string` + `new_string`). Comentário com `nlapi…` num arquivo 2.1 também bloqueia. O bloco traz `onFailure: "block"`.

Ao converter, troque a anotação para 2.1 por último. Combina com a regra [`regras-suitescript-21.md`](../rules/regras-suitescript-21.md) e as skills [`converter-suitescript-21`](../skills/converter-suitescript-21/SKILL.md) e [`usar-plugin-suitecloud`](../skills/usar-plugin-suitecloud/SKILL.md). Mescle com os hooks das fontes 011 e 019; não substitua o `settings.json`.

## Hooks da fonte 024

**Destino de instalação:** `projeto` (script em `.claude/hooks/`, bloco mesclado em `.claude/settings.json`). Requer `jq`.

- [`bloquear-deploy-suitecloud.sh`](bloquear-deploy-suitecloud.sh) + [`bloco-bloquear-deploy-suitecloud.json`](bloco-bloquear-deploy-suitecloud.json) — `PreToolUse` em `Bash`; sai 2 em `project:deploy` sem `--dryrun`, `file:upload` e `account:setup`. O bloco traz `deny` para upload e setup (não para deploy, porque deny bloquearia também `--dryrun`). Casa só texto: `sh -c` ou um script escrito pelo agente escapam.

## Hooks da fonte 029

**Destino de instalação:** `projeto` (script em `.claude/hooks/`, bloco mesclado em `.claude/settings.json`). Requer `jq`.

- [`rodar-eslint-suitescript.sh`](rodar-eslint-suitescript.sh) + [`bloco-rodar-eslint-suitescript.json`](bloco-rodar-eslint-suitescript.json) — `PostToolUse` em `Write|Edit`, só `.js`/`.ts`; roda o `node_modules/.bin/eslint` do projeto e sai 2 se o lint falhar (a gravação já aconteceu; o Claude corrige). Sem ESLint instalado, não faz nada. Plugin sugerido: `eslint-plugin-suitescript` (comunitário).

## Hooks da fonte 032

**Destino de instalação:** `projeto` (script em `.claude/hooks/`, bloco mesclado em `.claude/settings.json`). Requer `jq`.

- [`proteger-js-compilado.sh`](proteger-js-compilado.sh) + [`bloco-proteger-js-compilado.json`](bloco-proteger-js-compilado.json) — `PreToolUse` em `Write|Edit`; com `tsconfig.json` na raiz, sai 2 em `.js` dentro de `FileCabinet/SuiteScripts/` (saída do compilador). Pasta ajustável por `PASTA_COMPILADA`.

## Hooks da fonte 036

**Destino de instalação:** `projeto` (script em `.claude/hooks/`, bloco mesclado em `.claude/settings.json`). Requer `jq`.

- [`reinjetar-handoff.sh`](reinjetar-handoff.sh) + [`instrucoes-precompact.sh`](instrucoes-precompact.sh) + [`bloco-memoria-de-sessao.json`](bloco-memoria-de-sessao.json) — `SessionStart` (`resume|compact`) devolve o começo do `HANDOFF.md` como `additionalContext` (corte em 9.000 caracteres; a doc limita a 10.000); `PreCompact` imprime as instruções do resumo. Não bloqueiam.

## Hooks da fonte 038

**Destino de instalação:** `projeto` (script em `.claude/hooks/`, bloco mesclado em `.claude/settings.json`). Requer `jq`.

- [`registrar-instrucoes-carregadas.sh`](registrar-instrucoes-carregadas.sh) + [`bloco-registrar-instrucoes-carregadas.json`](bloco-registrar-instrucoes-carregadas.json) — `InstructionsLoaded`; anota hora, `load_reason`, `memory_type`, arquivo e gatilho em `.claude/instrucoes-carregadas.log`. Só observa (o evento ignora o exit code).
