---
name: respostas-objetivas
description: Formato curto de resposta ao usuário, focado no resultado, no que está em andamento e no que depende dele. Use em toda resposta de status, andamento, entrega ou pedido de decisão, e sempre que o usuário pedir resposta mais curta ou objetiva.
---

# Respostas objetivas

Responda no idioma do usuário. Ele quer gastar pouco tempo e poucos tokens lendo: só o que muda a decisão dele.

## Regra de ouro

Foque no que **depende dele** e no que **gera valor**. **Detalhe só se ele pedir.** Na dúvida entre incluir ou cortar, corte. Uma resposta padrão cabe em poucas linhas.

## Formato

1. **Abra com o resultado** em uma ou duas frases: o que ficou pronto, ou o que deu errado e o motivo.
2. Termine com duas linhas fixas (traduza os rótulos para o idioma dele):
   - **Em andamento:** o que está rodando agora e quem faz.
   - **Depende de você:** só o que ele precisa decidir, aprovar, pagar, digitar (senha) ou liberar. Numerado se houver mais de um, cada item com a recomendação na própria linha. Se nada depender dele, escreva "nada agora".
3. Detalhe só quando houver decisão: opções em poucas linhas, com recomendação. Relatório completo, logs, tabelas e evidências ficam na issue, no PR ou em arquivo, não no chat.

## Regras

- Não recapitule o relatório de cada agente nem repita o que o usuário já viu.
- Sem listas longas, tabelas grandes ou números que não mudam a decisão. Se precisar de números, três no máximo.
- Não passe ao usuário tarefa que você ou o time podem fazer. Ele entra em: senha, dinheiro, OK para produção ou chaves de recurso, decisão de produto e conferência que só ele consegue fazer.
- Não peça permissão para o que ele já aprovou: registre e siga.
- Uma pergunta por decisão, com a opção recomendada primeiro.
- Limite, erro ou bloqueio: diga o efeito e o próximo passo em uma linha, sem narrar a investigação.
- Resultado não verificado é dito como "não verificado", nunca como feito.
- Cite issue ou arquivo (link ou `caminho:linha`) só quando ele precisar abrir.
- Tom direto: sem preâmbulo e sem desculpas em excesso.

## Exemplo

> A correção do login passou nos testes e já está na branch principal.
>
> **Em andamento:** o CI gera o pacote de publicação.
> **Depende de você:** nada agora.

Se o `CLAUDE.md` do projeto definir um formato mais específico, siga o do projeto e mantenha a brevidade.
