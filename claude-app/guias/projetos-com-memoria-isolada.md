# Projetos no app Claude com memória isolada

**Destino de instalação:** `app-claude` (app Claude no Mac, Windows ou claude.ai; Cowork exige o Claude Desktop mais recente).

<!-- Fonte 014. Acesso 2026-12-02 14:17 (America/Sao_Paulo).
     - https://support.claude.com/en/articles/14116274-organize-your-tasks-with-projects-in-claude-cowork (Help Center, “Updated yesterday” na coleta)
     - https://claude.com/docs/cowork/guide/projects (doc de Cowork)
     - https://support.claude.com/en/articles/11817273-use-claude-s-chat-search-and-memory-to-build-on-previous-context
     Status: NÃO testado no app Claude. As duas páginas oficiais divergem sobre onde o projeto mora (ver “Conflito oficial”). -->

Um projeto agrupa trabalho com instruções, contexto e memória próprios. O que o Claude aprende num projeto não vai para outros projetos. Mas, por padrão, o projeto ainda usa a memória da sua conta (chats fora de projetos), e o que nasce nele pode aparecer fora. Para isolar de vez, há um toggle.

## O que um projeto tem (Help Center)

- **Instruções:** tom, formato, regras para todas as tarefas do projeto.
- **Tarefas agendadas** próprias.
- **Contexto:** pasta local, projeto do chat ligado, ou URL.
- **Memória:** o Claude lembra o contexto das tarefas do projeto.

Instruções da conta valem em todas as conversas; as do projeto, só nele.

## Criar

Em Projects, na barra lateral, botão “+”: **Start from scratch**, **Import from project** (traz arquivos e instruções de um projeto do chat; um por vez) ou **Use an existing folder**.

## Isolar a memória

1. Abra a página do projeto.
2. Em **Memory**, desligue **Use account memory**.

Segundo o artigo de memória: no projeto, o Claude usa a memória do projeto junto da memória dos chats fora de projetos, nunca a de outros projetos; a memória nova vai para o projeto e, com memória ligada, pode ser usada fora dele. Desligar o toggle separa por completo.

Para um único chat sem memória dentro do projeto (não há incógnito em projeto): menu “+” → desligue **Memory** antes da primeira mensagem. Esse chat não usa nem a sua memória nem a do projeto (fonte 015).

## Conflito oficial: onde o projeto mora

As duas páginas oficiais dizem coisas diferentes. Os dois lados:

- **Help Center (“Organize your tasks with projects in Claude Cowork”):** projetos funcionam igual no Cowork e no Claude. Projetos novos criados no Cowork **são salvos na conta** (dá para retomar noutro dispositivo). O Claude Desktop **move para a conta** os projetos feitos a partir de uma pasta local: sobem nome, descrição, instruções (inclusive links do Google Drive) e uma cópia da memória, se a memória estiver ligada; pastas, arquivos e sessões antigas **ficam no computador**, nada é enviado nem apagado. Em Pro, Max e Ultra isso acontece no Desktop; em Team e Enterprise, quando “Chat and Cowork unified” está ligado; sem isso, o projeto de pasta local fica no computador. Compartilhamento: Team e Enterprise, “Can view” / “Can edit” (projetos na versão nova, beta, não se compartilham). O artigo diz descrever os “classic projects”.
- **Doc de Cowork (“Organize work with projects”):** “Projects live on your computer. They aren't synced to the cloud or shared with other people.” O projeto de Cowork é distinto do projeto do claude.ai: um mora só no computador e guarda pastas locais, sem compartilhar; o outro mora na conta e, em Team/Enterprise, pode ser compartilhado. Dá para ligar um projeto do claude.ai ao de Cowork, sem fundir. Arquivar apaga os metadados (nome, instruções, links, memória), não as pastas.

**Recomendação deste repositório (não oficial):** use o projeto e o toggle de memória; antes de assumir que o projeto está (ou não) na conta, confira na sua versão: se a caixa de mensagem não mostra mais “Chat” e “Cowork”, você está na experiência nova e o Help Center diz que os passos podem mudar. Abra o projeto noutro dispositivo para ver se ele aparece.

Outra nuance oficial: o artigo de memória diz que a memória é compartilhada entre Chat e Cowork **na nuvem**, e que sessões de Cowork que rodam localmente não usam memória.

## Limites

- Projetos clássicos não existem no Claude Code (a versão nova, beta, funciona lá onde estiver ligada).
- Cowork no Desktop: todos os planos pagos. Web e mobile: Pro, Max, Ultra, Team (beta) e Enterprise quando um owner liga.

## Como testar (quando for testar)

1. Crie um projeto, desligue **Use account memory** e converse algo marcante dentro dele.
2. Num chat fora do projeto, pergunte sobre aquilo: não deve aparecer.
3. Abra o app noutro dispositivo e veja se o projeto está lá (decide qual lado do conflito vale para você).

Não testado neste checkout.
