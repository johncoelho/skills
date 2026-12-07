# Push, retenção, QA e operação

## Push
- Fila no banco e envio por função; falha de push nunca derruba a ação do jogo. Token anônimo vinculado no login, desvinculado no logout; token morto é marcado.
- Pedir permissão no menu, uma vez; oferecer "testar notificação" e avisar quando bloqueada. No iPhone, não condicionar recurso à permissão.
- Teto no servidor por tipo (ex.: aviso de amigo online 1 por par a cada 3 h e 5 por dia), sem o teto engolir aviso importante.
- Campanha: horário de pico, ex.: 1 por dia e 7 dias entre repetições; contar o público antes e registrar o OK do dono do produto.
- Segmentar por versão e plataforma; não prometer o que o aparelho não tem.
- Toque abre a tela certa nas duas plataformas, sem descartar trabalho não salvo.
- Guardar o idioma junto do token, para não enviar tudo num idioma só.
- Link universal exige `/.well-known/` na raiz do domínio; hospedagem em subpasta não serve.

## Retenção
- Lembrete local de retorno com teto (ex.: 1 por semana); um prêmio após alguns dias fora, com carência, e depois silêncio. Medir o efeito antes de ampliar.

## Métricas
- Atividade por dia desde o dia 1: só o "último acesso" superestima D1 e D7.
- Funil como contador diário sem identificador, nomes fechados, célula pequena oculta e expurgo.
- Marcar contas internas e de teste: compra do próprio time parece receita e o CI suja os contadores.

## Feedback e moderação
- Feedback dentro do app com versão, plataforma e idioma.
- Havendo nome livre ou texto entre jogadores: filtro, denúncia e bloqueio antes de ir à loja; ação automática só com vários denunciantes distintos, o resto é decisão humana.
- Política de privacidade acompanha cada coleta nova.

## Banco e segurança
- SQL versionado no repositório é a fonte da verdade; migrar antes de publicar o app.
- RLS (ou equivalente) em tudo, escrita sensível só por função do servidor, auditar o que o acesso anônimo alcança.
- A flag serve de botão de emergência e não congela partida em andamento.
- Segredo nunca no cliente: o pacote publicado pode ser lido por qualquer um.

## QA
- Plano versionado com identificadores e prioridade, dois aparelhos, build da loja (a minificação só quebra no release) e limpeza dos dados de teste.
- Teste rápido de regressão antes de promover.
- Tela estreita (320/360 dp) com fonte grande, todos os idiomas, plural com 1; tablet se o app roda nele.
- Simulador no CI não substitui aparelho real para login social, push, permissão e teclado.

## Release
- O CI recusa release sem versão nova, notas ou changelog.
- O banco distingue "em teste" de "em produção"; marcar produção só depois de conferir a loja.
- Recusa de loja: skill `app-stores-release`. Revisar o app inteiro, não só o item citado.

## Erros que custam caro
| Erro | Prevenção |
|---|---|
| Sala antiga dá vitória falsa | Sinal de vida e expiração |
| Os dois jogadores travados em "aguarde" | Validar a vez e reconstruir pelo log |
| Modo novo cai numa tela de outro modo | Jornada inteira a cada modo novo |
| Tela carregando para sempre numa plataforma | Paridade entre plataformas e estado de erro |
| Idioma fixo para público estrangeiro | Idioma do aparelho |
| Toque atravessa o popup | Popup único que consome o toque |
| Recusas seguidas da loja | Revisar tudo antes de reenviar |
