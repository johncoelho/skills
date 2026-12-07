---
name: game-development
description: Fluxo completo de um jogo, da ideia à operação, em 10 fases. Use ao começar um jogo ou app gamificado novo (inclusive "aprender jogando"), e ao trabalhar em ideia, mecânica, progressão, ranking, economia, multiplayer, bot, push, menus, onboarding, time de agentes, QA, publicação, lançamento ou operação de um jogo.
---

# Game development

- Números (tetos, prazos, prêmios) são exemplos ("ex.:"), não padrão balanceado.
- Plano ou recurso desligado não é regra.
- Antes de afirmar o estado atual do projeto, confira no código da branch principal.

## Dados do projeto

Parâmetros do projeto: `docs/PROJECT_CONTEXT.md`. Se não existir, monte com o que achar no repositório, pergunte só o que faltar e grave. Nunca grave senha, chave ou token: só o nome do segredo.

Ids, pacote, caminhos, flags, valores de economia, histórico e provas ficam no repositório do projeto (`CLAUDE.md` e `docs/`). Leia de lá antes de agir e registre lá o que for novo. Esta skill guarda só o que vale para qualquer jogo.

## Jogo novo

1. Pergunte só o que é do produto: **nome, regras do jogo, plataformas, monetização, público** (há menores? é para aprender?).
2. Dê o veredito da ideia (sim, não ou testar) antes de construir: [ideia-lancamento.md](references/ideia-lancamento.md).
3. Mostre o escopo da primeira versão e espere o OK do dono do produto.
4. Monte repositório, time, backlog e esteira: [time-processo.md](references/time-processo.md).

Padrões sugeridos (não obrigatórios): Kotlin Multiplatform com Compose ou Expo, Supabase, mais de um idioma desde o início, GitHub Issues e Projects.

## As fases

| Fase | Leia |
|---|---|
| 1. Ideia | [ideia-lancamento.md](references/ideia-lancamento.md) |
| 2. Desenho do jogo, 3. Gamificação e economia, 4. Telas | [jogo.md](references/jogo.md) |
| 5. Base técnica | [jogo.md](references/jogo.md) e [operacao.md](references/operacao.md) |
| 6. Time e processo | [time-processo.md](references/time-processo.md) |
| 7. QA | [operacao.md](references/operacao.md) |
| 8. Publicação nas lojas | skill `app-stores-release` |
| 9. Lançamento | [ideia-lancamento.md](references/ideia-lancamento.md) |
| 10. Operação | [operacao.md](references/operacao.md) |
| Aprender jogando ou público com menores | [aprender-jogando.md](references/aprender-jogando.md) |

Leia só o arquivo da fase em questão.

## Dez regras que valem desde o primeiro dia

1. O servidor decide moeda, pontos, missão e prêmio, e paga uma vez só.
2. Estado oculto do jogo nunca desce ao aparelho do adversário.
3. Recurso novo nasce desligado por flag do servidor (desligado, teste, ligado), com versão mínima do app.
4. O servidor continua compatível com o app antigo.
5. Nada de prêmio ou compra aleatória; idade desconhecida conta como menor.
6. Medir desde antes do login, sem contar contas internas, de QA e de CI.
7. Ambiente de teste separado do de produção.
8. Textos em todos os idiomas, inclusive os enviados pelo servidor.
9. Todo modo novo percorre a jornada inteira no QA, na versão de release.
10. O jogo precisa crescer por convite e compartilhamento; não conte com anúncio pago se pagando.

## Só o dono do produto aprova

Melhoria e prioridade, tecnologia ou dependência nova, dinheiro, secrets e workflows, flags de produção, promoção e envio às lojas, resposta negativa a jogador, contas, senhas e termos.

## Manter viva

Aprendizado que valha para outro jogo entra no arquivo da fase, como regra e motivo. A prova (arquivo, issue, data) fica no repositório do projeto.
