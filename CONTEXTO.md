# Contexto de trabalho

Este arquivo é o contexto persistente do repositório. Qualquer sessão futura deve lê-lo **antes** de processar um site novo, e atualizá-lo quando uma decisão ou convenção mudar.

Última atualização: 11 de dezembro de 2026, 20:25 (America/Sao_Paulo).

## Objetivo

Ler sites (links enviados por Alexandre) sobre Claude e Claude Code da Anthropic e transformá-los em instruções úteis para **aperfeiçoar o uso do Claude Code** (pacote `claude/`) **e do app Claude** — chat, Claude Desktop no Mac e no Windows, claude.ai (pacote `claude-app/`). O passo a passo e todos os arquivos gerados vivem neste repositório: [AlexandreD3v/claudinhomelhorias](https://github.com/AlexandreD3v/claudinhomelhorias).

O escopo do app Claude entrou em 26 de novembro de 2026 (veja Premissas). O que já foi processado está em [`fontes/INDICE.md`](fontes/INDICE.md).

## Perfil relevante

- Nome: Alexandre Jackson Correa.
- Idioma de trabalho neste repo: pt-BR (versão en-US espelhada em `en-us/`).
- GitHub: [AlexandreD3v](https://github.com/AlexandreD3v).
- Contexto profissional útil para exemplos futuros (não inventar artefatos NetSuite sem fonte): desenvolvimento NetSuite / SuiteScript, atua na Qlik, mantém o SuiteScript Toolkit, transição para PJ.
- Uso pretendido dos artefatos: no Claude Code, um projeto (`.claude/`) ou `~/.claude` (todos os projetos); no app Claude, o app, um Projeto do claude.ai ou as Configurações. Cada artefato declara o destino explicitamente (`projeto` ou `usuario` em `claude/`; `app-claude`, `projeto-claudeai` ou `configuracoes` em `claude-app/`).

## Convenções

- Textos em português brasileiro, com espelho en-US em `en-us/` (nomes em inglês). Nomes de arquivos, skills, comandos e agentes em kebab-case ASCII (`processar-fonte`, não `processarFonte` nem `processar_fonte`).
- Numeração de fontes: `001`, `002`, … (três dígitos). Slug curto derivado do título ou do domínio, sem acento. Cada fonte tem um **tema** (`claude-code`, `claude-app` ou `ambos`), na nota e na coluna `Tema` do índice.
- Arquivo de notas: `fontes/NNN-slug.md`, criado a partir de `templates/fonte.md`.
- Artefatos do Claude Code: em `claude/`, no subdiretório do tipo. Artefatos do app Claude (guias, instruções de projeto, estilos, prompts, configurações): em `claude-app/`, no subdiretório do tipo. As duas pastas ficam lado a lado no `main`. Cada artefato cita a fonte (`NNN` + URL) e declara o **destino de instalação**: `projeto` (`.claude/` do projeto, ou `./CLAUDE.md` / `./.mcp.json` na raiz) ou `usuario` (`~/.claude/`, ou `~/.claude.json` para MCP pessoal). Convenção do campo: `templates/README.md`.
- Preferir skill a comando avulso para trabalho novo. Manter `.claude/commands/` só quando o usuário já tiver esse hábito ou o material da fonte for claramente um atalho de uma linha.
- `CLAUDE.md` (projeto ou usuário) fica curto, concreto e só com o que o Claude não descobre lendo o repositório. Alvo oficial: menos de 200 linhas por arquivo. Procedimento de vários passos vai para skill. Instrução que vale só para certos arquivos vai para `.claude/rules/` com `paths`.
- O que não pode falhar (nunca ler `.env`, sempre formatar, nunca editar pasta gerada) vira hook, `permissions.deny` ou setting gerenciado — não uma linha de `CLAUDE.md`.
- Não duplicar artefato existente: antes de gravar, procurar em `claude/`, em `claude-app/` e no índice. Se for aprimoramento, edite o artefato e registre a fonte adicional.
- Não colar texto substancial de artigos protegidos. Resumir, extrair o acionável e citar a URL.
- Conferir caminhos, frontmatter e formato na documentação oficial vigente (links em `referencias/praticas-oficiais.md`) antes de gravar.
- Commits na branch padrão `main`, com mensagens claras em pt-BR. Uma fonte isolada gera um commit; vários links de uma vez geram **um único commit para o lote**. Este é um repositório pessoal; commits diretos são o modo de trabalho combinado. O status `publicado` só vale depois do push no GitHub.
- Datas neste repo, quando forem locais, usam o fuso **America/Sao_Paulo** e deixam o fuso explícito.

## Premissas

Premissas vigentes, confirmadas por Alexandre em **25 de novembro de 2026** (America/Sao_Paulo), inclusive as que estavam em aberto. Qualquer mudança futura entra no diário e nesta seção.

### Combinadas

- **Objetivo.** Transformar sites indicados por Alexandre sobre Claude e Claude Code (Anthropic) em instruções úteis para aperfeiçoar o uso do Claude Code. O processo e todos os arquivos gerados vivem em [AlexandreD3v/claudinhomelhorias](https://github.com/AlexandreD3v/claudinhomelhorias).
- **Público.** Alexandre Jackson Correa. Os artefatos servem ao uso dele no Claude Code. Cada um declara se a instalação é no projeto (`.claude/`) ou em `~/.claude`. O contexto profissional (NetSuite / SuiteScript, Qlik, SuiteScript Toolkit, transição para PJ) informa exemplos futuros; não se inventa artefato NetSuite sem fonte.
- **Idioma.** Textos do repositório em pt-BR, que é o canônico; desde 26 de novembro de 2026, artefatos instaláveis, notas e arquivos de processo também em en-US, em `en-us/` (veja abaixo). Nomes de arquivos, skills, comandos e agentes em kebab-case ASCII.
- **Onde os artefatos vivem.** Pacote instalável do Claude Code canônico em `claude/`, no subdiretório do tipo. Pacote do app Claude em `claude-app/` (sem instalação por cópia: o app não lê o repositório). A pasta `.claude/` deste repo é só ponte para carregar skills/agentes/estilos daqui (e via `--add-dir`). A instalação em outro lugar segue o campo `destino` do artefato e o README de instalação.
- **Tipos de artefato.** Claude Code: trecho de `CLAUDE.md`, regra (`paths`), skill (preferida para trabalho novo), comando legado, subagente, estilo de saída, hook e/ou `permissions.deny`/settings, MCP, plugin (só se houver pacote de verdade). App Claude: guia de uso, instrução de projeto, estilo ou preferência, prompt, configuração. Classificação e destinos: tabelas em [`GUIA-ANALISE-SITE.md`](GUIA-ANALISE-SITE.md).
- **Oficial prevalece no formato.** Caminhos, frontmatter e comportamento do produto seguem a documentação oficial vigente (`code.claude.com` para o Claude Code; `claude.com/resources`, `support.claude.com` e `anthropic.com/news` para o app Claude; atalhos em `referencias/praticas-oficiais.md`). Dica de blog que contradisser o oficial não dita o artefato; a divergência vai para a nota. Fluxo extraoficial acionável que não contradiz o oficial pode ser gravado, com atribuição, sem ser apresentado como doc da Anthropic.
- **Citação e direitos autorais.** Cada artefato e a nota da fonte citam `NNN`, URL e data de acesso (America/Sao_Paulo). Não se cola texto substancial de artigo protegido: resume-se, extrai-se o acionável e aponta-se a seção.
- **Deduplicação.** Antes de gravar, busca-se em `claude/` e no índice. Aprimoramento edita o artefato existente e registra a fonte adicional.
- **Qualidade.** Artefato só entra se for conciso, acionável, conferido no oficial, sem duplicata, com atribuição, sem cópia substancial e instalável (critérios em [`PROCESSO.md`](PROCESSO.md)).
- **Captura incompleta.** Paywall, login, bloqueio, vídeo sem transcrição ou PDF inacessível: não se inventa o conteúdo; pede-se recorte ou outro acesso ao Alexandre.
- **Versionamento.** Repositório pessoal; commits diretos em `main`, mensagens em pt-BR. Uma fonte isolada gera um commit; vários links enviados de uma vez geram um único commit para o lote. Datas locais com fuso America/Sao_Paulo explícito.
- **“Pronto” para uma fonte.** Nota completa, índice atualizado, artefatos (se houver) com destino declarado e validados, relatório no formato do guia, commit em `main` e, para status `publicado`, **push no GitHub**. Sem teste no Claude Code (artefato de `claude/`) ou no app Claude (artefato de `claude-app/`), a fonte permanece `parcial`. Fonte `descartada` ainda assim ganha commit (nota + índice).

### Confirmadas por Alexandre em 25 de novembro de 2026

- **Links vizinhos.** Se o site for sobretudo sobre Cursor, outro agente ou prompting genérico, extrair **só o que se aplica ao Claude Code** — e, desde 26 de novembro de 2026, também ao app Claude (veja a seção abaixo). Não recusar o link de cara e não forçar artefato fora de escopo.
- **Destino de instalação.** Cada artefato indica explicitamente se vai no projeto (`.claude/`, ou `./CLAUDE.md` / `./.mcp.json` na raiz) ou em `~/.claude` (ou `~/.claude.json` para MCP pessoal). O campo é obrigatório nos templates e nos artefatos; valores: `projeto` ou `usuario`.
- **Status `publicado`.** Só depois do push no GitHub. Commit local não basta. Enquanto o push estiver pendente, a fonte não vai para `publicado` (fica `parcial` se o restante já estiver pronto).
- **Conflito entre fontes.** Mostrar os dois lados no relatório e na nota da fonte, **sem escolher silenciosamente**. Pode-se recomendar o alinhamento com a documentação oficial vigente, mas os dois lados permanecem visíveis.
- **Artefato não testado.** A checagem mecânica (frontmatter, JSON, `bash -n`, links) é sempre obrigatória. Se o artefato ainda não foi testado numa sessão do Claude Code (`claude/`) ou no app Claude (`claude-app/`), a fonte fica `parcial` até o teste.
- **Vários links de uma vez.** Um commit só para o lote (todas as fontes daquele pedido), não um commit por link.
- **Fonte descartada.** Reservar o número e commitar a nota e o índice mesmo assim, para o motivo do descarte não se perder. Desde 26 de novembro de 2026, só se descarta o que não serve nem ao Claude Code nem ao app Claude.

### Confirmadas por Alexandre em 26 de novembro de 2026

- **Escopo ampliado ao app Claude.** O conteúdo do app Claude (chat e Claude Desktop, Mac e Windows, claude.ai) também passa a ser guardado, numa pasta nova `claude-app/` no `main`, ao lado de `claude/`, que continua sendo o pacote do Claude Code. Sem branch.
- **Regra de extração.** De cada site, extrair o que se aplica ao Claude Code (vai para `claude/`) ou ao app Claude (vai para `claude-app/`). Descartar só o que não serve a nenhum dos dois. Isso ampliou a premissa dos links vizinhos de 25 de novembro, que falava só do Claude Code.
- **Artefatos do app.** Guias de uso, instruções de projeto ou estilo, prompts e configurações do app. Cada um indica o destino: `app-claude` (app Claude Mac/Windows), `projeto-claudeai` (Projeto do claude.ai) ou `configuracoes` (Configurações). O README de [`claude-app/`](claude-app/) explica o que entra e como usar.
- **Tema no índice.** A tabela de [`fontes/INDICE.md`](fontes/INDICE.md) ganha a coluna `Tema` (`claude-code`, `claude-app` ou `ambos`).
- **Dois idiomas.** Pedido de Alexandre em 26 de novembro de 2026: tudo o que é instalável sai em pt-BR (em `claude/` e `claude-app/`) e em en-US (espelho em `en-us/claude/` e `en-us/claude-app/`), para comparar o uso das duas versões e compartilhar. Skills, agentes e estilos en-US têm `name` em inglês diferente, para coexistirem em `~/.claude/`. Nesse primeiro passo, notas de `fontes/`, guia, `PROCESSO.md`, `CONTEXTO.md` e templates ficaram só em pt-BR, e [`README.en-US.md`](README.en-US.md) apresentou o repositório em inglês (a premissa seguinte estendeu a tradução a eles).
- **Como usar.** Cada fonte com artefato instalável tem uma seção em [`USO.md`](USO.md) e [`en-us/USAGE.md`](en-us/USAGE.md): o que faz, comando de cópia, invocação e teste.
- **Notas e processo também em en-US.** Pedido de Alexandre em 26 de novembro de 2026, depois da versão en-US dos artefatos: as notas de `fontes/`, o índice, o guia, `CONTEXTO.md`, `PROCESSO.md`, os templates, `referencias/praticas-oficiais.md` e o `CLAUDE.md` da raiz ganham versão en-US em `en-us/` (tabela de caminhos em [`en-us/README.md`](en-us/README.md)). O pt-BR continua canônico e no mesmo lugar. Daqui em diante, nota e arquivo de processo novos ou alterados saem nos dois idiomas no mesmo commit.
- **Demais premissas.** Valem também para o app: destino declarado, conferência na doc oficial, dois lados em conflitos, `publicado` só após push, não testado deixa a fonte `parcial`, um commit por lote.

## Estado do repositório na montagem

- O repositório GitHub foi criado em 25 de novembro de 2026, 20:57 (America/Sao_Paulo) (`2026-11-25T23:57:13Z`). Estava **vazio**: sem commits, sem arquivos, branch padrão `main`, visibilidade privada.
- Nada foi apagado. A estrutura abaixo é a primeira população.

## Diário de decisões

### 2026-11-25 — Estrutura inicial e práticas oficiais

- Fontes oficiais consultadas (docs em inglês, síntese em pt-BR): `code.claude.com` — melhores práticas, memória/CLAUDE.md, skills, subagentes, hooks, diretório `.claude`, visão de extensões, estilos de saída, MCP e plugins. Detalhe e URLs: [`referencias/praticas-oficiais.md`](referencias/praticas-oficiais.md).
- O desenho pedido (`README`, `CONTEXTO`, `PROCESSO`, `fontes/`, `claude/`, `templates/`) foi mantido e **ampliado** com `claude/rules/`, `claude/output-styles/`, `templates/mcp.json` e `referencias/`, porque a documentação oficial trata esses mecanismos no mesmo conjunto de customização.
- Hooks não têm uma pasta mágica lida pelo Claude Code. A configuração vive em `settings.json` (projeto, local ou usuário); os scripts podem ficar em `claude/hooks/` e são referenciados pelo campo `command`.
- Comandos customizados foram fundidos em skills. Arquivos em `.claude/commands/` continuam válidos; para artefato novo, gravar skill em `claude/skills/<nome>/SKILL.md`. Para impedir invocação automática, usar `disable-model-invocation: true`.
- A pasta `claude/` é o pacote portátil (visível no GitHub). A pasta `.claude/` deste repo é uma ponte fina para o Claude Code carregar skills e agentes quando a sessão abre aqui ou quando se usa `--add-dir`.
- Foi incluída a skill `processar-fonte` e o subagente `extrator-fonte` para o próprio pipeline — não vêm de um site externo, vêm deste processo.
- O `CLAUDE.md` de `claude/` é um starter curto inspirado nas práticas oficiais, para copiar com critério para um projeto ou para `~/.claude/CLAUDE.md`. O `CLAUDE.md` da raiz vale só para trabalhar **neste** repositório.

### 2026-11-25 — Premissas e guia de análise (antes do primeiro link)

- Alexandre pediu para confirmar as premissas e ter um artefato com o passo a passo de análise de um site, ainda antes do primeiro link.
- As premissas foram extraídas de `CONTEXTO.md`, `PROCESSO.md` e da pesquisa oficial de 25 de novembro de 2026, e listadas na seção Premissas deste arquivo. Ainda nesta data, Alexandre confirmou as que estavam em aberto (entrada seguinte do diário).
- O passo a passo operacional passou a viver em [`GUIA-ANALISE-SITE.md`](GUIA-ANALISE-SITE.md). `PROCESSO.md` ficou como contrato curto e aponta para o guia, para não haver dois fluxos divergentes.
- O conteúdo da montagem inicial foi publicado no GitHub em `aac9603` (sobre um commit de README do dono). O histórico git deste checkout local diverge; o conteúdo dos arquivos é o mesmo.

### 2026-11-25 — Premissas em aberto confirmadas por Alexandre

- Links vizinhos: extrair só o que se aplica ao Claude Code.
- Destino de instalação: campo obrigatório em todo artefato e template (`projeto` = `.claude/` do projeto; `usuario` = `~/.claude`).
- Status `publicado` só depois do push no GitHub; commit local não basta.
- Conflito entre fontes: mostrar os dois lados na nota e no relatório, sem escolher silenciosamente.
- Artefato não testado no Claude Code: a fonte fica `parcial` até o teste.
- Vários links de uma vez: um único commit para o lote.
- Fonte descartada: commitar nota e índice mesmo assim.
- O guia, o processo, os templates e a skill `processar-fonte` foram alinhados a essas decisões.

### 2026-11-26 — Escopo ampliado ao app Claude

- Alexandre confirmou que o conteúdo do app Claude (chat/Desktop, Mac e Windows) também passa a ser guardado, na pasta nova `claude-app/`, no `main`, ao lado de `claude/`. Sem branch.
- Regra nova: de cada site, extrair o que se aplica ao Claude Code (`claude/`) ou ao app Claude (`claude-app/`); descartar só o que não serve a nenhum dos dois. Ela substitui a regra de 25 de novembro de “só o que se aplica ao Claude Code”.
- Destinos do app: `app-claude`, `projeto-claudeai`, `configuracoes`. Sem instalação por cópia de arquivo.
- Índice com a coluna `Tema`. Preenchido: 001 `claude-code`, 002 `claude-code`, 003 `claude-app`.
- Fonte 003 (9to5Mac, Install as app), antes `descartado`, foi reprocessada: virou guia em `claude-app/guias/` e passou a `parcial`, porque não foi testada no app Claude.
- O guia de análise, o processo, os templates, a skill `processar-fonte` e o subagente `extrator-fonte` foram alinhados ao escopo novo.
### 2026-11-26 — Lote 004 e 005

- Duas fontes da XDA, ambas `claude-code`, processadas em um único commit: 004 (instruções fora da sessão principal) e 005 (pasta compartilhada entre agentes).
- Lições da conferência oficial que valem como convenção: `@` import não reduz contexto (só skill, regra com `paths` e `CLAUDE.md` de subpasta carregam sob demanda); o Claude Code lê `AGENTS.md` sozinho desde a v2.1.277 quando não há `CLAUDE.md`; comentário de leitor em artigo não é fonte.
- O starter `claude/CLAUDE.md` ganhou dois acréscimos (004). Novos: skill `enxugar-contexto` (usuario), skill `registrar-handoff` (projeto) e snippet `compartilhar-agents-md` (projeto). Todos `parcial`, sem teste no Claude Code.

### 2026-11-26 — Versão en-US e “como usar”

- Alexandre pediu uma versão pt-BR e outra en-US de tudo o que foi produzido (fontes 001 a 005), para testar a diferença de uso e compartilhar. Perguntou também se cada fonte tinha um artefato explicando o que faz e como usar: só a 003 tinha (o guia do app já traz requisitos, passo a passo e teste); nas outras, o como instalar e testar estava espalhado entre a nota, os READMEs e o corpo da skill.
- Estrutura escolhida: espelho `en-us/claude/` e `en-us/claude-app/`, mantendo os caminhos pt-BR intactos (notas, índice e patches anteriores continuam válidos) e deixando a versão en-US numa pasta só, fácil de compartilhar. Sufixo no nome do arquivo (`SKILL.en.md`) não serve: o Claude Code só lê `SKILL.md`.
- Nomes en-US: `use-opusplan`, `use-code-mode`, `trim-context`, `write-handoff`, `process-source`, `source-extractor`, `concise-en-us`, `share-agents-md` (tabela completa em `USO.md`).
- “Como usar” num arquivo por idioma (`USO.md` na raiz e `en-us/USAGE.md`), com uma seção por fonte e a seção “Como comparar pt-BR e en-US” (tokens no `/context`, aderência e qualidade, com as versões isoladas por `CLAUDE_CONFIG_DIR`).
- O guia (passos 8 a 10, validação, relatório e checklist), `PROCESSO.md`, os templates e a skill `processar-fonte` ganharam a regra dos dois idiomas. Nenhum artefato foi testado; as fontes seguem `parcial`.

### 2026-11-26 — Notas e arquivos de processo em en-US

- Alexandre pediu para traduzir também as notas e os arquivos de processo. Versão en-US em `en-us/`, com nomes em inglês, coerente com `en-us/claude-app/guides/`: `en-us/sources/` (notas e `INDEX.md`), `en-us/SITE-ANALYSIS-GUIDE.md`, `en-us/CONTEXT.md`, `en-us/PROCESS.md`, `en-us/templates/`, `en-us/references/official-practices.md`.
- O `CLAUDE.md` da raiz virou `en-us/CLAUDE.en-US.md`, e não `en-us/CLAUDE.md`: um `CLAUDE.md` em subpasta carrega sob demanda quando o Claude lê um arquivo ali, e duplicaria as instruções do repositório na sessão.
- Os links da versão en-US apontam para os equivalentes en-US; o que só existe em pt-BR (nenhum arquivo, por ora) apontaria para o original.
- Regra nova no guia (passo 10 e checklist), em `PROCESSO.md`, no `CLAUDE.md`, nos templates e nas skills `processar-fonte`/`process-source`: notas, índice e arquivos de processo novos ou alterados saem nos dois idiomas.


### 2026-11-26 — Fonte 006 (Skills over MCP)

- Alexandre aprovou processar agora o artigo oficial da Anthropic (24/11) sobre Skills over MCP, Tasks, Elicitation e File Uploads, apesar da cota semanal alta.
- Tema `ambos`: skill `usar-skills-pelo-mcp` (usuario) e guia `claude-app/guias/skills-pelo-mcp.md` (app-claude), com espelho en-US (`use-mcp-skills`, `guides/skills-over-mcp.md`). Status `parcial`.
- Divergências registradas na nota: o artigo ainda diz “em breve no Enterprise”, a tabela oficial já lista Team e Enterprise como Admin-enabled; a doc cita v2.1.331+, o changelog anuncia o recurso na 2.1.332; File Uploads “em rollout” no artigo e já documentado em beta com restrições.

### 2026-11-27 — Dez dicas, uma fonte por vez; fonte 007 (cache da sessão)

- Alexandre aprovou adicionar as 10 dicas da pesquisa (`/workspace/claudinho-dicas-10.md`), **uma de cada vez**, na ordem da lista, para observar a utilização de cada uma antes da seguinte.
- Primeira: fonte 007, artigo oficial “Maximizing the value of your Claude Code sessions”. Tema `claude-code`, status `parcial`. Skill `cuidar-cache-da-sessao` (usuario) e snippet opcional `instrucoes-de-compact.md`. Espelho en-US: `protect-session-cache`, `compact-instructions.md`.
- Conflito com a 001 registrado nos dois lados: `opusplan` troca de modelo ao entrar/sair do plan mode e quebra o cache; ligar no início da sessão (ou após `/clear`), não no meio.

### 2026-11-27 — Fonte 008 (limpar a sessão; dica 2 de 10)

- Segunda dica da lista, depois de o Alexandre pedir para seguir e testar a 007 depois. Mesmo artigo oficial da 007; skill `limpar-sessao` (usuario), espelho `clean-session`. Status `parcial`.
- Distinção registrada com a 004: `@` import no `CLAUDE.md` não economiza contexto; `@arquivo` na mensagem anexa só naquele turno. Cruzamento também com a 007 (`/rewind` / `/compact` / cache depois do `/clear`).

### 2026-11-27 — Fonte 009 (/rewind e checkpoints; dica 3 de 10)

- Terceira dica da lista, depois de o Alexandre pedir para seguir. Doc oficial de checkpointing e commands. Skill `usar-rewind` (usuario), espelho `use-rewind`. Status `parcial`.
- Limites oficiais na nota e na skill: arquivo só no Bash e a maior parte das edições de subagente não voltam — use Git. Cruzamento com a 007: `/rewind` preserva o prompt cache; `/compact` não.

### 2026-12-02 — Fonte 010 (worktrees; dica 4 de 10)

- Quarta dica da lista, depois de o Alexandre aprovar seguir. Doc oficial “Run parallel sessions with worktrees”. Skill `usar-worktree` (usuario), espelho `use-worktree`. Status `parcial`.
- Distinção explícita da fonte 005: handoff sequencial na mesma pasta versus sessões paralelas isoladas em worktrees. A nota e a skill registram flags (`--worktree`, `-w`), caminho padrão (`.claude/worktrees/<nome>/`), limpeza, retomada, isolamento e subagentes com `isolation: worktree`.
### 2026-12-02 — Fontes 011 a 016 (dicas 5 a 10, lote único)

- O Alexandre aprovou as dicas 5 a 10 de uma vez; pela premissa do lote, um commit só. Todas `parcial` (nada testado).
- 011 hooks (`proteger-arquivos.sh` + blocos; projeto) amplia a 004; 012 deny + sandbox estrito (settings; projeto e usuario); 013 skill `usar-auto-memory` (usuario), espelho `use-auto-memory`. Tema `claude-code`.
- 014 projetos com memória isolada, 015 incógnito vs Memory desligada, 016 Research: guias em `claude-app/guias/` (app-claude). Tema `claude-app`. A 014 registra o conflito oficial Help Center × doc de Cowork sobre sincronização, com os dois lados.

### 2026-12-03 — Fonte 017 (bugs de lógica; artigo de pesquisa da Anthropic)

- Artigo “Finding logic bugs without general-purpose bug oracles”. Skill `encontrar-bugs-de-logica` (usuario), espelho `hunt-logic-bugs`. Tema `claude-code`, status `parcial`.
- Veredito: aproveitada. As duas técnicas simples (revisão agêntica no Claude Code e prova informal de correção) são um fluxo acionável; o artigo recomenda aplicá-las no próprio código antes de tooling especializado.

### 2026-12-04 — Fonte 018 (Cline Delegate; padrão orquestrador–implementador)

- Página do TypingMind e skill original `cline-delegate` de amElnagdy (MIT), lida no repositório de origem. Skill adaptada `delegar-e-revisar` (usuario, sem Cline), espelho `delegate-and-review`, mais o modelo de brief. Tema `claude-code`, status `parcial`.
- Decisão do Alexandre: adaptar **e** incluir a skill original do Cline como opcional. Local escolhido: `claude/opcional/cline-delegate/`, com os arquivos originais **idênticos** (`cmp`), o `LICENSE` MIT original e um README de crédito (destino, pré-requisitos, avisos: `--auto-approve` ligado por padrão no modo act; `--plan` é só leitura; `--lane` precisa da skill `delegate-setup`, não incluída). O espelho en-US é só o README em `en-us/claude/opcional/cline-delegate/`, apontando para os originais (já em inglês): duplicar o `SKILL.md` com o mesmo `name` colidiria na instalação.
- Cuidado: a doc oficial diz que um subagente disparado da conversa principal começa em segundo plano por padrão; a skill adaptada registra como pedir para esperar. O que for do Claude Code só vale se consta da doc oficial.
- Não testado no Claude Code nem no Cline CLI.

### 2026-12-05 — Fonte 019 (shunt; desviar I/O pesado no Claude Code puro)

- Plugin `shunt` do Spotify (Apache 2.0), lido no repositório de origem. O print era um repost de Shubham Saboo; o post original é de Dimitri Mazmanov (3 de setembro de 2026). Skill `desviar-io-pesado` (usuario), espelho `offload-heavy-io`; subagentes `leitor-barato`/`cheap-reader` e `gerador-boilerplate`/`boilerplate-writer` (`model: haiku`); hooks de projeto `bloquear-leitura-grande` e `bloquear-cat-grande` (e espelhos). Tema `claude-code`, status `parcial`.
- Decisão do Alexandre: adaptar para Claude Code puro, **sem** README de crédito do original e **sem** os hooks originais (instalá-los sem Portal bloquearia a leitura e não teria para onde desviar). Os hooks desta fonte corrigem o bug do original em `head -N` (leitura pontual passa; `tail -n +1` em arquivo grande continua bloqueado). Os hooks foram testados localmente com JSON simulado; o fluxo no Claude Code ainda não.
- Os 90% do post valem só para leitura em lote no arranjo original (Portal/AiKA, média de três cenários). Nesta adaptação o Haiku ainda gasta cota do Claude Code; o que se poupa é o contexto do modelo principal.

### 2026-12-05 — Fontes 020–023 (conversão SuiteScript 2.1: plugin Oracle, processo oficial, steering e conector MCP)

- Pedido do Alexandre: persistir melhor memória e o seguimento de instruções na conversão de SuiteScript com Claude e Claude Code. Ele escolheu os 10 candidatos (C1–C10) da pesquisa; montados num commit só. Agrupamento por origem distinta: **020** plugin e skills da Oracle no marketplace (C1+C10); **021** processo oficial no Oracle Help Center (C2); **022** steering oficial da Anthropic (C3 hook, C4 regra com `paths`, C5 onde persistir, C7 trecho de CLAUDE.md, C8 estilo de saída); **023** conector MCP do NetSuite (C6) com o projeto do app (C9), que só reaproveita a memória isolada da 014 e usa o conector. Todas `parcial`.
- Alvo sempre SuiteScript 2.1. As skills da Oracle **não** foram copiadas (UPL permitiria): só guias apontando. Conflitos registrados com os dois lados: 2.0/2.x × 2.1 (testar as preferências 2.1 em sandbox antes de trocar a anotação), nomes de skill no exemplo da Oracle × pastas reais, conector que pode criar e alterar registros (papel não-Administrador dedicado; Administrator não é suportado), URL `/all` × URL da SuiteApp.
- Hook `bloquear-nlapi-em-21` (e espelho) no padrão da 011 (`jq`, saída 2, `onFailure: "block"`), modo 100755, testado com JSON simulado: 2.1 com `nlapi` bloqueia; 2.1 limpo passa; 1.0 sem anotação 2.1 passa. Nada testado dentro do Claude Code nem numa conta NetSuite.

### 2026-12-11 — Fontes 024–065 (42 candidatos, um commit por fonte)

- Alexandre escolheu os 42 candidatos da pesquisa de 11/12 (A1–A22 pacote SuiteScript → 024–045; B1–B20 Claude Code geral → 046–065) e pediu **um commit por fonte**, exceção explícita à premissa de lote. Todas `parcial`.
- **024** — hook `bloquear-deploy-suitecloud` (deploy só com `--dryrun`; upload e setup bloqueados; deny para upload/setup). Testado com JSON simulado: 6/6.
- **025** — fragmento `negar-escrita-mcp-netsuite` **inativo** (servidor de mentira); nomes `ns_*` de fonte comunitária, confirmar com `/mcp`.
- **026** — skill `revisar-governanca-suitescript` + regra `governanca-suitescript` (tabelas oficiais de limites/custo/desempenho; sem números de memória).
- **027** — subagente `revisor-governanca` (somente leitura, tabela de riscos de unidades).
- **028** — subagente `inventariar-suitescripts` (só a ideia; pacote npm de referência com repositório 404, não recomendado).
- **029** — hook `rodar-eslint-suitescript` (PostToolUse; usa o ESLint do projeto; exit 2 leva o erro ao Claude). Testado com ESLint falso: 4/4.
- **030** — skill-guia `checar-compat-suitescript` (plugin 0.x não auditado; não instala por padrão).
- **031** — skill `testar-suitescript-jest` (stubs oficiais UPL só apontados; conflito Node 22 × 24 registrado).
- **032** — hook `proteger-js-compilado` (só com `tsconfig.json`; bloqueia `.js` compilado). Testado com JSON simulado: 3/3.
- **033** — skill `ci-suitecloud-github` + `modelo-workflow.yml` (M2M oficial; validate no servidor no CLI 4.0; typo `.suitecoud-sdk` registrado).
- **034** — skill `validar-projeto-suitecloud` sob demanda (`disable-model-invocation: true`; validate no servidor no CLI 4.0).
- **035** — skill-guia `revisar-pr-com-claude-action` (action oficial; custo por PR; não é teste).
- **036** — hooks `reinjetar-handoff` (SessionStart `resume|compact`, `additionalContext` ≤ 9.000 caracteres) e `instrucoes-precompact` (PreCompact). Testados com JSON simulado: JSON válido, corte em 9.053 bytes, texto padrão e arquivo próprio.
- **037** — trecho `claude-md-licoes-aprendidas` (importa `@licoes-aprendidas.md`; prática pessoal, não oficial).
- **038** — hook `registrar-instrucoes-carregadas` (InstructionsLoaded; só observa). Testado com JSON simulado: linha TSV gravada, exit 0.
- **039** — subagente `revisor-conversao-memoria` (`memory: project`; conflito: memory acrescenta Write/Edit).
- **040** — regra `consultas-suitescript` (limites oficiais de `runPaged`; peculiaridades comunitárias de SuiteQL fora).
- **041** — guia `ferramentas-customtool-netsuite` (`toolset`, não `tool`; só leitura).
- **042** — skill-guia `modernizar-com-prova` (plugin oficial; piloto; prova executável).
- **043** — skill-guia `verificar-em-sandbox` (pacote 3.0.0 de 9 dez, autor único, não auditado; não instala).
- **044** — `claude-app/projetos/instrucoes-conversao-suitescript.md` (primeiro item de `projetos/`; limites de conhecimento não lidos).
- **045** — skill `modelos-suitescript-21` (esqueletos próprios; tags e entry points pelas páginas oficiais).
- **046** — skill-guia `usar-goal` (avaliador só lê a conversa; cláusula de parada).
- **047** — skill `diagnosticar-config` (roteiro oficial: carregou? → bem escrita?).
- **048** — script `linha-status` (statusLine; custo estimado). Testado com JSON simulado, inclusive JSON vazio.
- **049** — skill-guia `configurar-repo-grande` (`claudeMdExcludes`, deny de leitura, `sparsePaths`).
- **050** — skill-guia `usar-security-guidance` (venv e pip na primeira execução; revisão por turno consome tokens).
- **051** — skill-guia `usar-hookify` (regras regex `warn`/`block`).
- **052** — skill-guia `manter-claude-md` (`claude-md-improver`, `/revise-claude-md`; revisar o diff).
- **053** — skill-guia `revisar-com-code-review` + `modelo-review.md` (REVIEW.md da branch padrão; v2.1.333+).
- **054** — skill-guia `reduzir-prompts-permissao` (revisar allowlist; manter deny).
- **055** — skill-guia `escolher-modo-permissao` (modos; Auto mode; classificador conta como uso).
- **056** — skill-guia `agendar-tarefas` (`/loop` expira em 30 dias; nuvem em research preview).
- **057** — skill-guia `usar-workflows-dinamicos` (verificadores; custo alto; Pro liga em `/config`).
- **058** — skill-guia `usar-batch` (5–30 unidades; worktree por unidade; cota em paralelo).
- **059** — skill-guia `usar-agent-view` (research preview). Leitura parcial.
- **060** — skill-guia `gerenciar-sessoes` (`--from-pr`, `/recap`, `/btw`).
- **061** — skill-guia `medir-custo-de-skills` (`/skill-doctor` v2.1.252+; session-report só descrição). Leitura parcial.
- **062** — skill-guia `ajustar-autocompact` (precedência; mínimo 100K; subagente v2.1.296+).
- **063** — esqueleto `claude/opcional/plugin-esqueleto/` (inativo; rules `paths`, snippets e settings fora do plugin).
- **064** — skill-guia `entender-tool-search-mcp`. Leitura parcial.
- **065** — skill-guia `usar-typescript-lsp` (instalação global; não roda na nuvem).

### 2026-12-11 — Fonte 066: kit de medição (M1–M14, um commit por artefato)

- Alexandre aprovou o plano de medição (pergunta t28u) e pediu os 14 artefatos, um commit cada. Decisão: o kit leva o número 066 (convenção: todo site processado tem número; o kit nasce das páginas oficiais de monitoring, costs, statusline, headless, cli-reference, env-vars, hooks, sessions, eval-builder e analytics). Arquivos em `medicao/` (destino `repo`), `claude/` e `claude-app/`. Status `parcial`.
- **M8** — receita OTel local: settings de usuário inativo (sem `OTEL_LOG_USER_PROMPTS`) + Collector com exporter de arquivo em `medicao/otel/`.
- **M5** — hook `registrar-sinais` (JSONL de compactações, paradas, falhas; nada no stdout).
- **M6** — status line `linha-status-medicao` (foto final por sessão, desenha com a 048).
- **M7** — biblioteca `lib-registrar-bloqueio` e log nos hooks 011/022/024/032; mesmos códigos e stderr nos 15 casos simulados.
- **M1** — corpus `medicao/corpus/` (8 scripts 1.0 originais, gabarito, C1–C5, teste `node --test` na s08).
- **M3** — avaliador `avaliar-resultado.py` (estático + `node --test`; CSV com colunas em inglês).
- **M2** — harness `rodar-benchmark.sh` + `claude-falso.sh` (32 execuções simuladas OK).
- **M4** — relatório `relatorio.py` (mediana, vitórias por script, OTel opcional).
- **M9** — coletor `coletar-transcritos.py` (deduplica como o ccusage; só conferência).
- **M14** — guia `medicao/eval-builder.md` (Recall/Noise; assinatura, telemetria, cota).
- **M12** — guia do app `medir-melhorias-no-app` (sem telemetria do app verificada; rubrica + avaliador M3).
- **M10** — skill `medir-melhoria` / `measure-improvement` (métrica por grupo; avisa antes de gastar cota).
- **M11** — modelo `templates/medicao.md`, `medicao/resultados/` e seção "Medição" em `templates/fonte.md`.
- **M13** — coluna `Medição` no índice (65 antigas `não medido`) e critério novo de `publicado` no PROCESSO (push + teste + medição).

## Como retomar uma sessão

1. Ler este arquivo (incluindo a seção Premissas) e a última entrada do diário.
2. Abrir [`fontes/INDICE.md`](fontes/INDICE.md) e ver o que já foi processado ou ficou em andamento.
3. Seguir [`GUIA-ANALISE-SITE.md`](GUIA-ANALISE-SITE.md) para o próximo link. [`PROCESSO.md`](PROCESSO.md) é o contrato curto (qualidade e estados) e aponta para o guia.
4. Se a documentação oficial tiver mudado, atualizar `referencias/praticas-oficiais.md` e o diário antes de gravar artefatos com formato novo.
