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
