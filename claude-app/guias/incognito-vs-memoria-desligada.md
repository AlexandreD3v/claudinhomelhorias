# Chat incógnito versus desligar a Memory

**Destino de instalação:** `app-claude` (app Claude na web, Desktop ou mobile).

<!-- Fonte 015. Acesso 2026-12-02 14:17 (America/Sao_Paulo).
     - https://support.claude.com/en/articles/12260368-use-incognito-chats
     - https://support.claude.com/en/articles/11817273-use-claude-s-chat-search-and-memory-to-build-on-previous-context
     Status: NÃO testado no app Claude. -->

Duas formas de não usar a memória numa conversa. A diferença é se o chat fica guardado.

| | Incógnito (fantasma) | Memory desligada no “+” |
| --- | --- | --- |
| Fica no histórico | Não | Sim |
| Usa / alimenta a memória | Não | Não |
| Aparece na busca de chats anteriores | Não | Sim |
| Funciona em projeto | Não (sem fantasma) | Sim |
| Converte depois | Não | — |
| Planos | Todos, inclusive Free | Onde a memória existe e está ligada |

## Incógnito

1. Num chat novo **fora de projeto**, clique no fantasma no canto superior direito.
2. Borda preta e rótulo “Incognito chat” indicam o modo.
3. Para fechar, o “x”. Depois de fechado, não reabre: salve o que importa antes.

O que vale:

- Não entra no histórico nem na memória; a busca de chats anteriores não o vê; o recap mensal o deixa de fora (o tempo de uso ainda conta no gráfico “Time spent”).
- Não é usado para treino.
- **Ainda é retido** por 30 dias (padrão), ou mais conforme a retenção da organização (Enterprise).
- Instruções de perfil, estilos e preferências pessoais **continuam** valendo.
- Na experiência nova do Claude, o Claude não cria arquivos nem roda código no incógnito.
- Team e Enterprise: entra nos exports de dados da organização e no Compliance API (Enterprise).

## Só desligar a Memory

1. Chat novo → menu “+”.
2. Desligue **Memory** antes da primeira mensagem (depois ela trava; aparece um ícone de memória riscada ao lado do título).

O Claude não usa nem acrescenta memória nesse chat e não busca chats anteriores a partir dele; o chat fica no histórico e outras conversas podem achá-lo. Em projeto, o chat não usa nem a sua memória nem a do projeto. Se a memória já está desligada na conta ou na organização, ou o plano não a tem, a opção não aparece; também não aparece no incógnito.

## Qual usar

- Assunto que não deve ficar nem no histórico: incógnito (lembrando da retenção de 30 dias).
- Quer guardar a conversa, mas sem contaminar a memória: Memory desligada.
- Dentro de projeto: só a segunda.

## Como testar (quando for testar)

1. Abra um incógnito, diga algo marcante, feche. Num chat normal, peça para buscar aquilo: não deve achar.
2. Abra um chat com Memory desligada, diga outra coisa, feche. Ele deve estar no histórico; a memória não deve registrar.

Não testado neste checkout.
