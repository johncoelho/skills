# Ideia e lançamento

## Ideia
- Veredito sim, não ou testar antes de construir: demanda, substituto grátis, barreira, matemática (custo por instalação, retenção, receita por jogador) e política das lojas.
- Conferir se o diferencial já existe nos concorrentes e ler as avaliações deles. Marcar cada dado como verificado, de terceiros ou não verificado. Não copiar nome, arte ou texto.
- Definir país, idade, sistema e idioma: mudam loja, lei e ficha.
- Não contar com mídia paga para se pagar sem receita medida que prove.

## Escopo da primeira versão
- Multiplayer não pode depender de fila cheia: prever bot, partida assíncrona ou mesmo aparelho, e informar que há adversário virtual.
- Instrumentar antes de lançar: primeira abertura, convidado ou login, primeira partida, origem e contas de QA marcadas. Sem isso o convidado fica invisível.

## Testadores antes da produção
- A Play pode exigir um número mínimo de testadores por dias seguidos (confirmar na loja). Recrute desde o primeiro dia. Detalhe na skill `app-stores-release`.

## Página e ficha
- Site estático com privacidade e termos nos idiomas do app; página de download que detecta o aparelho e repassa `utm_*`, sem cookie nem pixel.
- Link que abre o app exige `/.well-known/` na raiz do domínio.
- Conferir a ficha pública: nomes iguais aos do app, tradução revisada e capturas no idioma certo.

## Campanha paga
- Nasce pausada; ligar exige OK do dono do produto com teto e prazo. O agente sozinho só pausa.
- Analisar por criativo, sem concluir com pouca amostra (ex.: menos de 1.000 impressões).
- Gravação real do jogo; nada de número, nota ou depoimento inventado.
- Medir instalação por criativo, não só clique.

## Push de campanha
- Segmentar por versão e plataforma; OK do dono a cada envio, registrado; horário de pico (ex.: almoço), no máximo um por dia.
- Medir o retorno, não só o envio.

## Medição
- Só agregados, sem contas internas e de teste. UTM padronizada, sem dado pessoal.
- Conferir se o contador já está na versão de produção. Dados das lojas atrasam dias: zero recente não é zero real.
