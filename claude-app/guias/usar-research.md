# Research no app Claude

**Destino de instalação:** `app-claude` (web, Claude Desktop ou Claude Mobile).

<!-- Fonte 016. Acesso 2026-12-02 14:17 (America/Sao_Paulo).
     - https://support.claude.com/en/articles/11088861-use-research-on-claude (data do artigo: 30 de outubro de 2026)
     Status: NÃO testado no app Claude. -->

Com Research, o Claude investiga a pergunta a fundo: várias buscas que se encadeiam, decide o próximo passo pelo que acha, explora ângulos e trabalha as questões em aberto com método. Use quando a pergunta merece investigação, não para um fato pontual.

## Requisitos

- Plano pago: Pro, Max, Ultra, Team ou Enterprise.
- **Busca web ligada** (obrigatório).
- Team/Enterprise: se o admin desligou os dois modelos que o Research usa para o seu papel, ele não funciona.

## Ligar

1. Botão “+” no canto inferior esquerdo da caixa de mensagem → **Research**.
2. Aparece um indicador azul. Clique de novo para desligar.

Se o Claude não parece pesquisar, peça: “Claude, please use the research tool to…”.

## O que ele usa

- A web e as tools conectadas: Google Workspace (Gmail, Calendar, Docs) e os conectores ligados no chat.
- **Atenção:** durante o Research, o Claude usa tools dos conectores **sem pedir aprovação a cada vez**. Ligue só os conectores que você aceita que ele use assim.
- **Mobile:** só a web. Os conectores são pulados **sem aviso**. Para incluí-los, comece o Research na web ou no Desktop.
- Não usa tools de servidores MCP locais configurados no Claude Desktop.
- Modelo: o artigo diz que roda em Claude Opus 5.5, com fallback para Claude Opus 4.8, independentemente do modelo escolhido no chat.

## Custo

Mesmos limites de uma conversa comum, mas gasta mais rápido (muitas fontes, resposta longa).

## Como testar (quando for testar)

1. Ligue a busca web e o Research, faça uma pergunta aberta e veja as buscas encadeadas.
2. Com um conector ligado, compare web/Desktop e mobile: no mobile, ele não deve usar o conector.

Não testado neste checkout.
