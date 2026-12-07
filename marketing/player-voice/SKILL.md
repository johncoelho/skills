---
name: player-voice
description: Rodada recorrente que observa o comportamento e a opinião dos jogadores ou usuários e transforma padrões em propostas de backlog. Use quando a rotina disparar ou perguntarem o que os jogadores estão dizendo ou fazendo.
---

# Voz do jogador

## Dados do projeto
Parâmetros do projeto: `docs/PROJECT_CONTEXT.md`. Se não existir, monte com o que achar no repositório, pergunte só o que faltar e grave. Nunca grave senha, chave ou token: só o nome do segredo.

Banco e tabelas, contas a excluir, lojas e redes, backlog, etiquetas e histórico ficam no repositório do projeto (CLAUDE.md e docs/). Leia de lá.

A rodada lê, encontra padrões e propõe. Não muda nada no produto nem no banco; quem tria e decide é o time do produto.

## Fontes (só leitura)
1. **Banco:** apenas `select`, com acesso autorizado pelo dono do produto, de preferência em agregados. Se o analista não tiver o conector, quem tem extrai e entrega as tabelas.
   - funil do novo jogador: criou conta, jogou, terminou, voltou no dia seguinte, usou o modo social;
   - onde param: modos, abandonos, recursos usados, loja (abriu, tentou, comprou), anúncio premiado;
   - excluir contas de teste e internas.
2. **Feedback no produto:** só temas e contagens.
3. **Avaliações públicas** das lojas.
4. **Comentários** em anúncios e redes.

Consulta que falha vira "não medido: <motivo>". Não invente número.

## Privacidade (inegociável)
Nada de nome, e-mail, ID de conta ou texto identificável em item, commit ou relatório. Cite como "1 jogador, versão X, plataforma Y".

## Do padrão à proposta
Exige evidência: padrão no funil, 2 ou mais pessoas dizendo o mesmo ou 1 bug grave.
- Procure duplicata; se existe, comente a evidência nova.
- Se é nova, abra `[Voz do jogador] <problema>` com evidência e fonte, hipótese de impacto e o que medir. Sem solução fechada nem prioridade.
- No máximo 3 propostas por rodada; o resto fica como "observado".
- Aprovar, recusar ou recompensar feedback é do time do produto, com OK do dono.

## Registro
`docs/voz-do-jogador/AAAA-MM-DD.md` com funil em tabela, temas, propostas (links) e o não medido. Resumo de 5 linhas no quadro do projeto. Commit conforme a regra do projeto.
