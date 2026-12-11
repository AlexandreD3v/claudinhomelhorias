# Fonte 066 — Kit de medição: provar se as melhorias funcionam

- **URL:** https://code.claude.com/docs/en/monitoring-usage (principal; demais páginas abaixo)
- **Acesso:** 2026-12-11 18:50 (America/Sao_Paulo)
- **Autor / site:** Documentação oficial do Claude Code (monitoring, costs, statusline, headless, cli-reference, env-vars, hooks, sessions, eval-builder, analytics)
- **Tema:** ambos
- **Status:** parcial

## Resumo

As fontes 001–065 dizem o que fazer, mas nada mostrava se funciona. A doc oficial dá os sinais: OpenTelemetry com custo, tokens, compactações e bloqueios de hook; `/usage`; o JSON da status line; e `claude -p --output-format json` com `total_cost_usd`. Também dá como rodar sem as customizações (`--bare`, `--safe-mode`), o que permite uma linha de base. O kit junta isso com um corpus SuiteScript 1.0 próprio, um avaliador objetivo (nlapi residual, anotação 2.1, regras-canário, testes) e um relatório A/B, e grava o veredito de cada fonte na nova coluna `Medição` do índice. Plano aprovado por Alexandre em 11/12.

## O que foi lido

- [Monitoring](https://code.claude.com/docs/en/monitoring-usage): variáveis `CLAUDE_CODE_ENABLE_TELEMETRY`, `OTEL_*`; métricas `claude_code.*`; eventos `compaction`, `hook_execution_complete` (`num_blocking`), `skill_activated`, `tool_result`; `prompt.id`.
- [Manage costs](https://code.claude.com/docs/en/costs): `/usage` (`/stats`), linha `Prompt cache (main)`, `/insights` (gasta uso do plano; relatório em `~/.claude/usage-data/`).
- [Status line](https://code.claude.com/docs/en/statusline): campos `cost.*`, `context_window.*`, `prompt_cache`, `session_id`.
- [Headless](https://code.claude.com/docs/en/headless): `--output-format json` com `total_cost_usd`; `--bare` (pula hooks, skills, CLAUDE.md e auto memory; exige `ANTHROPIC_API_KEY`).
- [CLI reference](https://code.claude.com/docs/en/cli-reference): `--safe-mode`, `--max-budget-usd`, `--max-turns`, `--no-session-persistence`, `--permission-mode`, `--model`, `--setting-sources`.
- [Environment variables](https://code.claude.com/docs/en/env-vars): settings de projeto e local não definem as variáveis de exportador OpenTelemetry nem `CLAUDE_CONFIG_DIR`.
- [Hooks](https://code.claude.com/docs/en/hooks): entradas de `PreCompact` (`trigger`), `SessionStart` (`source`), `SessionEnd` (`reason`), `PostToolUseFailure` (`tool_name`).
- [Sessions](https://code.claude.com/docs/en/sessions): transcritos JSONL em `~/.claude/projects/`; formato interno.
- [Eval builder](https://code.claude.com/docs/en/eval-builder): Recall/Noise do `/code-review`; beta; exige assinatura e telemetria; gasta uso.
- [Analytics](https://code.claude.com/docs/en/analytics): painéis só para Teams/Enterprise e Console.
- [OpenTelemetry Collector — file exporter](https://github.com/open-telemetry/opentelemetry-collector-contrib/tree/main/exporter/fileexporter): `path` obrigatório; distribuições core e contrib.
- [ccusage](https://github.com/ccusage/ccusage): lê os JSONL locais e agrega tokens e custo (só a documentação; não rodado).

## Insights acionáveis

### Insight 1 — sinais oficiais em vez de impressão

- **Ação:** ligar OTel (local, sem prompts), gravar o snapshot da status line e um log de eventos por hook; usar `/usage` e o JSON do `-p`
- **Quando importa:** sempre que se quiser comparar sessões
- **Tipo de artefato:** settings + hook + script
- **Destino de instalação:** usuario (settings OTel, status line), projeto (hooks)
- **Seção de origem:** Monitoring; Status line; Hooks
- **Conferido na doc oficial:** sim

### Insight 2 — A/B com linha de base e avaliador objetivo

- **Ação:** mesmo corpus, braço sem melhorias (`--bare` ou `--safe-mode`) contra um grupo por vez; avaliar os arquivos finais, não a conversa
- **Quando importa:** antes de chamar uma melhoria de "funciona"
- **Tipo de artefato:** corpus + scripts do repositório
- **Destino de instalação:** repo (pasta `medicao/`)
- **Seção de origem:** Headless; CLI reference
- **Conferido na doc oficial:** sim (flags); o protocolo é nosso

### Insight 3 — registrar o veredito por fonte

- **Ação:** seção "Medição" na nota e coluna `Medição` no índice; `publicado` passa a exigir medição ou "não mensurável"
- **Quando importa:** ao fechar uma fonte
- **Tipo de artefato:** processo (template, PROCESSO.md, índice)
- **Destino de instalação:** repo
- **Seção de origem:** — (decisão do repositório)
- **Conferido na doc oficial:** não se aplica

## Decisão de numeração

O kit tem número de fonte (066) porque a convenção do repositório numera cada site processado e o kit nasce da leitura de páginas oficiais ainda não registradas. Os artefatos ficam em três áreas: `medicao/` (destino `repo`: corpus, scripts e resultados; espelho `en-us/measurement/`), `claude/` (hooks, status line, settings, skill) e `claude-app/` (guia do app). Um commit por artefato (M1–M14), exceção pedida por Alexandre.

## Artefatos gerados

Cada item tem espelho en-US (nomes em [`USO.md`](../USO.md)).
- **M8** — [`claude/settings/telemetria-local.exemplo.json`](../claude/settings/telemetria-local.exemplo.json) (usuario; inativo; sem `OTEL_LOG_USER_PROMPTS`) e [`medicao/otel/`](../medicao/otel/README.md) (repo; Collector local com exporter de arquivo)
- **M5** — [`claude/hooks/registrar-sinais.sh`](../claude/hooks/registrar-sinais.sh) + [`bloco-registrar-sinais.json`](../claude/hooks/bloco-registrar-sinais.json) (projeto; JSONL de SessionStart, PreCompact, Stop, PostToolUseFailure e SessionEnd)
- **M6** — [`claude/statusline/linha-status-medicao.sh`](../claude/statusline/linha-status-medicao.sh) (usuario; grava `~/.claude/medicao/ultimo-<sessão>.json` e desenha com a 048)
- **M7** — [`claude/hooks/lib-registrar-bloqueio.sh`](../claude/hooks/lib-registrar-bloqueio.sh) (projeto) e uma linha de log antes de cada `exit 2` em `proteger-arquivos`, `bloquear-nlapi-em-21`, `bloquear-deploy-suitecloud` e `proteger-js-compilado`; códigos de saída e mensagens iguais (retestado)
- **M1** — [`medicao/corpus/`](../medicao/corpus/README.md) (repo; 8 scripts 1.0 originais, `gabarito.json`, prompt padrão, regras-canário C1–C5, braços de exemplo, teste `node --test` da s08)
- **M3** — [`medicao/avaliar-resultado.py`](../medicao/avaliar-resultado.py) (repo; avaliador) e [`medicao/autoteste/lib_calc_21.js`](../medicao/autoteste/lib_calc_21.js) (conversão de referência da s08, para autoteste)
- **M2** — [`medicao/rodar-benchmark.sh`](../medicao/rodar-benchmark.sh) (repo; harness A/B) e [`medicao/autoteste/claude-falso.sh`](../medicao/autoteste/claude-falso.sh) (teste sem API)
- **M4** — [`medicao/relatorio.py`](../medicao/relatorio.py) (repo; mediana e faixa por braço, vitórias por script, compactações e bloqueios do OTel, veredito sugerido)
- **M9** — [`medicao/coletar-transcritos.py`](../medicao/coletar-transcritos.py) (repo; só conferência; formato interno)
- **M14** — [`medicao/eval-builder.md`](../medicao/eval-builder.md) (projeto; Recall/Noise do `/code-review`; exige assinatura e telemetria; gasta cota)
- **M12** — [`claude-app/guias/medir-melhorias-no-app.md`](../claude-app/guias/medir-melhorias-no-app.md) (app-claude; protocolo com 3 scripts do corpus, avaliador M3 e rubrica manual)
- **M10** — [`claude/skills/medir-melhoria/SKILL.md`](../claude/skills/medir-melhoria/SKILL.md) (usuario; métrica por grupo de fontes, sinal rápido, A/B, registro)
- **M11** — [`templates/medicao.md`](../templates/medicao.md), [`medicao/resultados/`](../medicao/resultados/README.md) com `RESUMO.md`, e a seção "Medição" em [`templates/fonte.md`](../templates/fonte.md) (repo)
- **M13** — coluna `Medição` em [`fontes/INDICE.md`](INDICE.md) (65 fontes antigas como `não medido`) e seção nova em [`PROCESSO.md`](../PROCESSO.md): `publicado` exige veredito de medição; passo 2 do fechamento em [`GUIA-ANALISE-SITE.md`](../GUIA-ANALISE-SITE.md) cita a coluna

## Conflitos

- **Linha de base `--bare` × `--safe-mode`:** `--bare` é a mais limpa (pula hooks, skills, CLAUDE.md e auto memory), mas exige `ANTHROPIC_API_KEY`, ou seja, **API paga**. `--safe-mode` usa a assinatura, mas a doc diz que parte da configuração gerenciada continua ligada. O harness aceita as duas; registre qual usou.
- **OTel × transcritos × ccusage:** OTel é o canal oficial; os transcritos têm formato interno que pode mudar (a doc avisa); ccusage lê os transcritos. O relatório usa OTel e o JSON do `-p`; o coletor de transcritos (M9) só confere.
- **Custo:** o valor do Claude Code é estimativa a preço de tabela, não cobrança. Na assinatura, serve como medida de tokens.
- **Comandos que gastam cota:** `/insights` e `/eval-builder` consomem uso do plano; `/eval-builder` não funciona com API key e exige telemetria ligada.
- **OTel no settings de projeto:** o repositório costuma sugerir settings de projeto, mas as variáveis de exportador OTel só valem em settings de usuário (ou gerenciado). M8 vai para `usuario`.
- **M7 altera hooks publicados (011, 022, 024, 032):** a mudança só acrescenta uma linha de log antes de cada bloqueio; sem a biblioteca instalada, o hook se comporta como antes. Retestado com os mesmos casos.
- **M13 × premissa "publicado = push + teste":** a premissa continua; M13 acrescenta a medição (ou "não mensurável") como terceira condição. Fontes antigas ficam `não medido` até alguém medir.
- **Testes do corpus com `node --test` × Jest (031):** o corpus usa o executor nativo do Node para não depender de pacote; num projeto real, o padrão continua o Jest da fonte 031.

## Pendências

Nada foi executado contra o Claude Code real: o harness, o avaliador e o relatório foram testados com um `claude` falso e dados simulados. Falta o piloto (1 script × 2 braços × 3 repetições), conferir que o braço A0 sai limpo (`/status`, `/hooks`, log 038 vazio), subir o Collector do M8 e medir as fontes. Campos do JSON do `-p` além de `total_cost_usd` e `session_id` não foram verificados (o harness grava `null` se faltarem).
