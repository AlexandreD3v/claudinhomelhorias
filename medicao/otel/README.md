# OTel local (fonte 066, M8)

**Destino de instalação:** `usuario` para o settings ([`claude/settings/telemetria-local.exemplo.json`](../../claude/settings/telemetria-local.exemplo.json), mesclado em `~/.claude/settings.json`) e `repo` para o Collector (esta pasta, rodada na sua máquina). **Inativo por padrão:** `CLAUDE_CODE_ENABLE_TELEMETRY` vem `"0"` (a doc só documenta `1` para ligar; se quiser garantia, simplesmente não mescle o arquivo). Status: parcial, não testado.

## Por que settings de usuário

A doc de variáveis de ambiente diz que settings de projeto e local **não** definem as variáveis de exportador OpenTelemetry. Por isso o bloco vai para `~/.claude/settings.json` (ou para o shell, com `export`).

## O que fica gravado

- `OTEL_LOG_TOOL_DETAILS=1`: nomes de skills, ferramentas e comandos Bash nos eventos (sem isso, skills próprias aparecem como `custom_skill`). **Comandos Bash podem conter dados**; desligue se o projeto tiver segredos na linha de comando.
- `OTEL_LOG_USER_PROMPTS` **não aparece de propósito**: o padrão é desligado, e o texto dos seus pedidos não é gravado.
- `OTEL_LOG_ASSISTANT_RESPONSES="0"`: mantém as respostas redigidas (valor documentado).
- Nada vai para terceiros: o Collector escuta só em `127.0.0.1` e grava em `./dados/`.

## Ligar

```bash
cd "$REPO/medicao/otel" && mkdir -p dados && docker compose up -d
# no ~/.claude/settings.json mesclado: "CLAUDE_CODE_ENABLE_TELEMETRY": "1"
```

Para verificar, a doc manda procurar a métrica `claude_code.session.count`, emitida quando a sessão começa: `grep -c session.count dados/metricas.jsonl`. Se nada chegar, rode `claude --debug-file /tmp/claude-debug.log` e procure erros `[3P telemetry]`.

## Ler

`dados/eventos.jsonl` traz os eventos (`claude_code.compaction`, `claude_code.hook_execution_complete` com `num_blocking`, `claude_code.skill_activated`, `claude_code.tool_result`…). O relatório (M4) lê esse arquivo com `--otel`. Para painel, a comunidade tem o dashboard Grafana 25255 (Prometheus); não testado.

## Desligar

`"CLAUDE_CODE_ENABLE_TELEMETRY": "0"` (ou remova o bloco) e `docker compose down`.
