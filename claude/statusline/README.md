# Status line

**Destino de instalação:** `usuario` (script em `~/.claude/`, chave `statusLine` mesclada em `~/.claude/settings.json`). Requer `jq`. Fonte 048: [Status line](https://code.claude.com/docs/en/statusline).

- [`linha-status.sh`](linha-status.sh) — mostra `[modelo] ctx N% | US$ custo | branch`. O custo vem de `cost.total_cost_usd`, **estimado a preço de tabela**; pode diferir da fatura.

Bloco para mesclar no `~/.claude/settings.json`:

```json
{
  "statusLine": {
    "type": "command",
    "command": "~/.claude/linha-status.sh"
  }
}
```

`/statusline` também ajuda a configurar. `refreshInterval` (opcional, mínimo 1) reexecuta o comando a cada N segundos.
