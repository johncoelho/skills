# Testadores: Play e TestFlight

## Requisito da Play **(confirmar na loja)**
- Conta **pessoal** nova (criada a partir do fim de 2023) precisa de teste fechado com ex.: **12 testadores inscritos por 14 dias seguidos** antes de pedir produção. Quem sai e volta reinicia a contagem.
- Não presuma que vale só para o primeiro app nem que outro tipo de conta é isento: confira e recrute desde o dia 1.
- Contas de QA entram na lista para testar, mas **não contam** como testadores reais.
- Número oficial: card de acesso à produção no painel do app. Ler o texto da página.

## Lista da Play
- Play Console > app > Testing > Closed testing > faixa > Testers. O link `play.google.com/apps/testing/<applicationId>` só funciona para e-mail já na lista.
- Não há API para a lista de e-mails: adicionar ou remover no console quando o dono pedir, salvar e conferir a confirmação de salvo.
- Se o servidor depende de saber quem é testador, espelhe a lista no banco **no mesmo dia**, direto no banco. Nunca e-mail em arquivo, commit, issue ou log.
- Quem ainda não entrou: cruzar a lista com as contas criadas; reportar só contagens e apelidos.
- Ver quem instalou (opcional): validação de push sem entrega indica app desinstalado; "sem token" não prova que não instalou.

## Brindes de testador
- Decidir antes o que o testador ganha e o que acontece no lançamento. Depois da produção, brinde vale só para quem o dono definir; o que já foi ganho permanece.
- Validar brinde no servidor, não pela compra da loja (quem não está no teste de licença seria cobrado).
- Mudança em massa de marcação de contas: ensaio que só conta antes de aplicar.

## Contas internas, QA e robôs
- Três coisas diferentes: **teste** (muda o que a conta vê no jogo), **interna** (só sai das métricas e da receita) e **robô** (pré-lançamento da Play: fora de ranking, anúncios e métricas).
- Conta de QA ou do time já nasce marcada; lista guardada só no banco.
- Alerta para compra real de conta não marcada: conferir se é do time antes de contar como receita.

## TestFlight (iPhone)
- Grupo externo com **link público**: sem convite por e-mail; a pessoa instala o TestFlight e abre o link. O primeiro build externo passa por revisão de beta **(confirmar na loja)**.
- Não misturar com a lista da Play (é só Android).
- Antes de prometer uma versão, conferir qual build está no grupo.
- A Apple não exige período mínimo de teste **(confirmar na loja)**.

## Relatório ao dono
Quem entrou desde a última vez, pendentes, total inscrito e o que falta para a produção.
