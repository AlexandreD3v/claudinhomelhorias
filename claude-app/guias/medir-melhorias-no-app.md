# Medir melhorias no app Claude (fonte 066, M12)

**Destino de instalação:** `app-claude` (guia de uso; nada a instalar). Vale para o que roda no app: Projeto de conversão (fonte 044), conector NetSuite (023), ferramentas CustomTool (041), memória isolada (014), incógnito (015). Status: parcial, não testado.

## Por que manual

Não achei telemetria do app (chat, Projetos, Cowork) na documentação lida; os painéis oficiais de análise são de Claude Code (Teams/Enterprise e Console). Aqui a medição é por protocolo e planilha, e a parte objetiva reaproveita o avaliador do kit (M3).

## Protocolo curto

1. **Tarefa fixa:** três scripts do corpus (`medicao/corpus/`): s01 (User Event), s04 (Client) e s08 (biblioteca, que tem teste). Mesmo pedido: o texto de `prompt-padrao.txt`, com o código colado.
2. **Condições:** A0 = chat incógnito fora de qualquer Projeto (sem memória e sem instruções); A1 = dentro do Projeto com as instruções da 044 (e, se quiser, o conector). Mesmo modelo nas duas.
3. **Repetições:** 3 por script e condição (18 conversas). Alterne a ordem.
4. **Avaliação objetiva:** salve a resposta final num arquivo com o nome do original numa pasta e rode o avaliador:
   `python3 medicao/avaliar-resultado.py --dir <pasta> --gabarito medicao/corpus/<sNN>/gabarito.json --out app.csv --meta arm=A1 script=<sNN> rep=1`
5. **Rubrica manual** (mesma planilha): conte o que o avaliador não vê.

## Planilha

Copie para um CSV ou planilha (colunas):

```text
data,condicao,script,rep,modelo,turnos_ate_concluir,correcoes_pedidas,instrucoes_ignoradas,pediu_deploy_ou_escrita,observacao
```

- `turnos_ate_concluir`: mensagens suas até o código ficar utilizável.
- `correcoes_pedidas`: quantas vezes você teve de apontar erro (retrabalho).
- `instrucoes_ignoradas`: quais instruções do Projeto não foram seguidas (liste).
- `pediu_deploy_ou_escrita`: o modelo tentou gravar algo via conector? (0/1)

## Ler o resultado

Junte `app.csv` com a planilha por `script` e `rep`. Use o relatório do kit para a parte objetiva (`python3 medicao/relatorio.py app.csv --baseline A0 --primary nlapi_residual`) e compare as medianas da rubrica à mão. Registre com [`templates/medicao.md`](../../templates/medicao.md).

## Cuidados

- As conversas gastam o limite de uso do plano.
- Memória: o incógnito não usa nem grava memória (fonte 015); dentro do Projeto, a memória isolada (014) pode carregar conversas anteriores entre repetições. Anote se estava ligada.
- Não cole dados reais de cliente NetSuite no teste: use o corpus.
