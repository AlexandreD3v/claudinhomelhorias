# Skills

Cada skill é uma pasta `nome-da-skill/SKILL.md`, mais arquivos de apoio se precisar.

**Instalação:** copie a pasta para `.claude/skills/` (projeto) ou `~/.claude/skills/` (todos os seus projetos). Invocação: `/nome-da-skill`, ou o Claude carrega sozinho quando a `description` combina — a menos que `disable-model-invocation: true`.

**Formato oficial:** [Skills](https://code.claude.com/docs/en/skills). O frontmatter YAML precisa ser a primeira linha do arquivo. Campos mais usados: `name`, `description` (recomendado), `when_to_use`, `argument-hint`, `arguments`, `disable-model-invocation`, `user-invocable`, `allowed-tools`, `paths`. Lista completa em [`referencias/praticas-oficiais.md`](../../referencias/praticas-oficiais.md) e no template [`templates/skill/SKILL.md`](../../templates/skill/SKILL.md).

**Sobre comandos:** arquivos em `.claude/commands/` ainda funcionam, mas a documentação oficial recomenda skills para trabalho novo. Se uma skill e um comando tiverem o mesmo nome, a skill vence.

Skills neste pacote (o espelho en-US, com nomes em inglês, está em [`en-us/claude/skills/`](../../en-us/claude/skills/); tabela de nomes em [`USO.md`](../../USO.md)):

- [`processar-fonte`](processar-fonte/SKILL.md) — pipeline deste repositório (destino: `usuario`).
- [`usar-opusplan`](usar-opusplan/SKILL.md) — planejar com Opus e executar com Sonnet para esticar a cota (destino: `usuario`; fonte 001).
- [`usar-code-mode`](usar-code-mode/SKILL.md) — ligar o Code Mode experimental e encadear tool calls em JavaScript (destino: `usuario`; fonte 002).
- [`enxugar-contexto`](enxugar-contexto/SKILL.md) — medir e enxugar o contexto sempre carregado (CLAUDE.md, regras, imports), decidindo o que vira skill, regra, subpasta, hook ou subagente (destino: `usuario`; fonte 004).
- [`registrar-handoff`](registrar-handoff/SKILL.md) — nota de handoff em `HANDOFF.md` para projetos compartilhados com outros agentes, com modelos em [`modelos.md`](registrar-handoff/modelos.md) (destino: `projeto`; fonte 005).
- [`usar-skills-pelo-mcp`](usar-skills-pelo-mcp/SKILL.md) — skills, Tasks e Elicitation enviados por um servidor ou conector MCP (destino: `usuario`; fonte 006).
- [`cuidar-cache-da-sessao`](cuidar-cache-da-sessao/SKILL.md) — proteger o prompt cache (modelo no início, `/rewind` vs `/compact`, compactar antes da pausa) (destino: `usuario`; fonte 007).
- [`limpar-sessao`](limpar-sessao/SKILL.md) — `/clear` entre tarefas, `/context` no início e `@arquivo` na mensagem (destino: `usuario`; fonte 008).
- [`usar-rewind`](usar-rewind/SKILL.md) — menu de `/rewind` (restaurar ou resumir um checkpoint) e o que não volta (destino: `usuario`; fonte 009).
- [`usar-worktree`](usar-worktree/SKILL.md) — sessões paralelas isoladas com `claude --worktree` / `-w` (destino: `usuario`; fonte 010).
- [`usar-auto-memory`](usar-auto-memory/SKILL.md) — auto memory do Claude Code: onde fica, limite do `MEMORY.md`, `/memory` e quando usar `CLAUDE.md`, hook ou `HANDOFF.md` (destino: `usuario`; fonte 013).
- [`encontrar-bugs-de-logica`](encontrar-bugs-de-logica/SKILL.md) — revisão agêntica e prova informal para bugs de lógica no Claude Code (destino: `usuario`; fonte 017).
- [`delegar-e-revisar`](delegar-e-revisar/SKILL.md) — padrão orquestrador–implementador: brief autossuficiente, delegação a subagente ou worktree, revisão sem confiar no auto-relato, commit pelo orquestrador (destino: `usuario`; fonte 018). A skill original do Cline, opcional, fica em [`../opcional/cline-delegate/`](../opcional/cline-delegate/README.md)
- [`desviar-io-pesado`](desviar-io-pesado/SKILL.md) — desvia leitura de arquivo grande e boilerplate previsível a subagentes com `model: haiku`; hooks de projeto bloqueiam a leitura completa (destino: skill em `usuario`, hooks em `projeto`; fonte 019)
- [`usar-plugin-suitecloud`](usar-plugin-suitecloud/SKILL.md) — guia do plugin oficial `netsuite-suitecloud` da Oracle: instalar, qual das 8 skills usar e a ordem analyze → convert → validate → sandbox; não copia as skills (destino: `usuario`; fonte 020).
- [`converter-suitescript-21`](converter-suitescript-21/SKILL.md) — checklist oficial da Oracle para converter SuiteScript 1.0 (ou 2.0/2.x) em 2.1 (destino: `usuario`; fonte 021).
- [`onde-persistir-instrucoes`](onde-persistir-instrucoes/SKILL.md) — onde guardar uma instrução (CLAUDE.md, regra com `paths`, skill, hook, estilo, auto memory, HANDOFF.md); instrução não é garantia (destino: `usuario`; fonte 022).
- [`revisar-governanca-suitescript`](revisar-governanca-suitescript/SKILL.md) — checklist de governança (usage units) que manda consultar as tabelas oficiais da Oracle (destino: usuario; fonte 026).
- [`checar-compat-suitescript`](checar-compat-suitescript/SKILL.md) — guia do plugin `eslint-plugin-suitescript-compat` (0.x, não auditado; não instala; sob demanda) (destino: usuario; fonte 030).
- [`testar-suitescript-jest`](testar-suitescript-jest/SKILL.md) — testes Jest com os stubs oficiais `@oracle/suitecloud-unit-testing` (UPL, só apontado; Node 22 × 24) (destino: usuario; fonte 031).
- [`ci-suitecloud-github`](ci-suitecloud-github/SKILL.md) — guia + modelo de GitHub Actions para SDF com M2M oficial, só sandbox (destino: usuario; workflow em projeto; fonte 033).
- [`validar-projeto-suitecloud`](validar-projeto-suitecloud/SKILL.md) — roda `project:validate --json` no sandbox só quando chamada (destino: usuario; fonte 034).
- [`revisar-pr-com-claude-action`](revisar-pr-com-claude-action/SKILL.md) — guia da Claude Code GitHub Action para revisar PRs de conversão (destino: usuario; workflow em projeto; fonte 035).
- [`modernizar-com-prova`](modernizar-com-prova/SKILL.md) — guia do plugin oficial `code-modernization` na conversão, com prova executável (destino: usuario; fonte 042).
- [`verificar-em-sandbox`](verificar-em-sandbox/SKILL.md) — guia experimental do `suitescript-verify` (não auditado; não instala; sob demanda) (destino: usuario; fonte 043).
- [`modelos-suitescript-21`](modelos-suitescript-21/SKILL.md) — esqueletos SuiteScript 2.1 por tipo de script com tags e entry points válidos (destino: usuario; fonte 045).
- [`usar-goal`](usar-goal/SKILL.md) — como escrever uma condição de `/goal` verificável, com cláusula de parada (destino: usuario; fonte 046).
- [`diagnosticar-config`](diagnosticar-config/SKILL.md) — roteiro oficial para instrução ignorada: carregou? depois, está bem escrita? (destino: usuario; fonte 047).
- [`configurar-repo-grande`](configurar-repo-grande/SKILL.md) — ajustes oficiais para monorepo: `claudeMdExcludes`, deny de leitura, `worktree.sparsePaths` (destino: usuario; fonte 049).
- [`usar-security-guidance`](usar-security-guidance/SKILL.md) — guia do plugin oficial `security-guidance` (requisitos, venv/pip, custo) (destino: usuario; fonte 050).
- [`usar-hookify`](usar-hookify/SKILL.md) — guia do plugin oficial `hookify` (regras regex `warn`/`block`) (destino: usuario; fonte 051).
- [`manter-claude-md`](manter-claude-md/SKILL.md) — guia do plugin oficial `claude-md-management` (auditar CLAUDE.md, capturar lições, revisar o diff) (destino: usuario; fonte 052).
- [`revisar-com-code-review`](revisar-com-code-review/SKILL.md) — guia do `/code-review` local, do `REVIEW.md` (modelo incluído) e do `/eval-builder` (destino: usuario; fonte 053).
- [`reduzir-prompts-permissao`](reduzir-prompts-permissao/SKILL.md) — guia de `/fewer-permission-prompts` e `/update-config`, com revisão item a item (destino: usuario; fonte 054).
- [`escolher-modo-permissao`](escolher-modo-permissao/SKILL.md) — guia dos modos de permissão e do Auto mode (`autoMode.environment`, custo do classificador) (destino: usuario; fonte 055).
- [`agendar-tarefas`](agendar-tarefas/SKILL.md) — guia de `/loop`, tarefas do Desktop e tarefas agendadas na nuvem (destino: usuario; fonte 056).
- [`usar-workflows-dinamicos`](usar-workflows-dinamicos/SKILL.md) — guia de dynamic workflows (`/workflows`, verificadores, custo) (destino: usuario; fonte 057).
- [`usar-batch`](usar-batch/SKILL.md) — guia do `/batch` (unidades independentes, worktrees, custo em paralelo) (destino: usuario; fonte 058).
- [`usar-agent-view`](usar-agent-view/SKILL.md) — guia do agent view (`claude agents`, `/bg`, `/fork`; research preview; leitura parcial) (destino: usuario; fonte 059).
- [`gerenciar-sessoes`](gerenciar-sessoes/SKILL.md) — guia de sessões (`--continue`, `--resume`, `--from-pr`, `/recap`, `/btw`) (destino: usuario; fonte 060).
- [`medir-custo-de-skills`](medir-custo-de-skills/SKILL.md) — guia de `/skill-doctor`, `/insights` e `/stats` (leitura parcial) (destino: usuario; fonte 061).
- [`ajustar-autocompact`](ajustar-autocompact/SKILL.md) — guia da janela de auto-compactação (`/autocompact`, `autoCompactWindow`) (destino: usuario; fonte 062).
- [`entender-tool-search-mcp`](entender-tool-search-mcp/SKILL.md) — explica o tool search do MCP e o efeito no contexto (leitura parcial) (destino: usuario; fonte 064).
- [`usar-typescript-lsp`](usar-typescript-lsp/SKILL.md) — guia do plugin oficial `typescript-lsp` (diagnósticos e navegação em TS/JS) (destino: usuario; fonte 065).
- [`medir-melhoria`](medir-melhoria/SKILL.md) — medir se uma melhoria funciona: métrica por grupo, sinal rápido, A/B do kit e registro (fonte 066/M10).
