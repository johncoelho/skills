# Desenho do jogo

## Mecânicas
- Nenhuma mecânica disfarça o estado real do jogo: o jogador lê como bug.
- Regra de jogo em funções puras com teste; bug de lógica ganha teste de regressão.
- Mudar regra que já vale é melhoria, não bug: exige aprovação do dono do produto.
- Desafio diário igual para todos: uma tentativa, sem recompensa de carreira, compartilhamento que não revela a solução.

## Progressão e gamificação
- Separe as trilhas: XP e patente (carreira), pontos ranqueados (temporada), medalhas calculadas da própria partida. Mostre a medalha não ganha com o requisito.
- Ranqueada de soma zero, usando a força do adversário antes da partida, com limite diário contra o mesmo rival. Bônus soltos inflam o ranking.
- Missões e prêmios: valores em configuração no servidor, "dia" em fuso fixo, prêmio visível antes do resgate.
- Temporada com adesão grátis ou paga em moeda do jogo.

## Economia, anúncios e compras
- Saldo autoritativo no servidor, crédito idempotente, fila de reenvio.
- Partida que o servidor não vê não paga moeda. Vitória sem combate ou por ausência não paga prêmio farmável.
- Separe moeda (comprável) de energia (limita partidas, com teto). Revanche também gasta energia.
- Anúncio só premiado e opcional, com limite diário e confirmação servidor a servidor; desligado para robôs de teste.
- Registre o desfecho de cada anúncio desde o início: sem isso, recompensa pendente não tem causa identificável.
- A loja do jogo não mostra "beta" nem "em breve": motivo de recusa na revisão.

## Multiplayer
- Só listar e aceitar sala viva, com expiração. Sala fantasma dá vitória falsa.
- Validar de quem é a vez e reconstruir a partida pelo log. Turnos divergentes travam os dois lados.
- Tratar ausência em todas as fases, inclusive na preparação.
- Informação oculta fica no servidor, nunca viaja entre aparelhos.

## Bots
- Público pequeno pede bot desde o início: sem ele, salas rápidas ficam sem par.
- O bot segue a mesma jornada do humano, com tempo de pensar variável, e tem teste próprio.
- Meça a taxa de vitória do jogador antes de confiar na dificuldade.
- Ponto ranqueado contra bot precisa de limite, senão o prêmio vira disputa de volume.
- Seja transparente: bot disfarçado gera reclamação; selo no resultado e replay da jogada ajudam.
- Resultado declarado pelo aparelho exige partida emitida pelo servidor, duração mínima e valores limitados.

## Menus e telas
- Mapa explícito do botão Voltar; dentro da partida ele não navega.
- Um padrão único de popup, cujo fundo consome o toque.
- Tokens e componentes compartilhados; um botão principal por tela, fixo no rodapé em tela pequena.
- Tela de resultado clara sobre o que é seu e o que é do adversário.
- Toda tela que carrega tem estado de erro; sessão vencida não pode parecer "sem rede".
- Toda ação tem resposta visível sem rolar a tela (inclusive em tablet).

## Onboarding
- Primeira partida guiada, curta, pulável, contra IA fácil, ensinando a regra que mais causa abandono.
- Gancho no fim da primeira partida: voltar amanhã, revanche ou convidar.
- Pedir avaliação só depois de vitórias, nunca na primeira partida, com intervalo e teto.

## Áudio e efeitos
- Som informa (ex.: alarme só quando você é atingido); variantes no som mais repetido.
- Animação só quando diz o que aconteceu, onde e de quem; vibração na ação principal.
- Parar a música em segundo plano, deixar escolher a trilha e mostrar o crédito.

## Idiomas
- Os idiomas lado a lado no mesmo arquivo desde o começo.
- Abrir no idioma do aparelho, com inglês como reserva.
- Testar marcadores, singular e plural e frases montadas.
