# App Store Connect: do app criado à aprovação

Números de diretriz e telas mudam **(confirmar na loja)**.

## 1. Criar o app
- App ID com bundle id definitivo e as capabilities (Sign in with Apple, push, Game Center). Login Apple via backend pode exigir Services ID e chave.
- Novo app no ASC: nome (único na loja), idioma, bundle id, SKU, preço e países.
- Chave da API com papel **Admin** (papéis menores não criam o certificado de distribuição).

## 2. Formulários
- **Rótulo de privacidade**: incluir o que SDKs e parceiros coletam; atualizar a cada mudança.
- **Faixa etária**: atenção a perguntas de mensagens, conteúdo de usuário, publicidade e loot box.
- **Categoria**: Kids só se for de fato; traz regras duras.
- **Exportação**: `ITSAppUsesNonExemptEncryption = false` no `Info.plist` quando só há HTTPS do sistema, senão o ASC pergunta a cada upload.
- **DSA**: na conta e em cada app.

## 3. Prontos antes de submeter
- **4.8**: com login social, oferecer opção equivalente (Entrar com a Apple). E-mail oculto cria conta separada: avise o usuário.
- **5.1.1**: política dentro do app e **excluir conta no app**; não exigir login que não seja essencial.
- **1.2**: nome livre, texto entre usuários ou conteúdo de IA exigem filtro, denúncia, bloqueio e contato.
- **2.1(a)**: conta demo e backend vivo durante a revisão.

## 4. Build e TestFlight pelo CI
- `xcodebuild archive` e `-exportArchive -allowProvisioningUpdates` com a chave da API: assinatura na nuvem, sem `.p12` nem perfil em secret.
- Assinatura ad hoc é recusada por Xcode recente. Assinatura automática pode exigir um aparelho registrado no time.
- Cada run em runner efêmero pode criar um certificado novo; eles acumulam até o limite. O dono revoga os velhos.
- Antes do upload, conferir no `.ipa` o time, `get-task-allow` desligado e as **entitlements**: elas podem sumir em silêncio e o recurso falha só no aparelho.
- Número de build sempre crescente: não use "Re-run" (repete o número); cuidado ao renomear o workflow. Versão aprovada fecha o "trem": suba a versão.
- Envio automático só liga depois do primeiro envio bem-sucedido.
- Se o CI comum compila só em Debug, instale o build de Release pelo TestFlight antes de submeter.
- Testador não pode ser recompensado nem o app da loja mostrar beta (2.2).

## 5. Compras no app
- Paid Apps Agreement **ativo**, com banco e formulários fiscais, ou não enviar.
- Produtos com nome e descrição nos idiomas da ficha, em **Ready to Submit** e **anexados à versão** (seção de compras na página da versão). Sem anexo, o revisor "não acha a compra" (2.1(b)).
- Captura de revisão por produto, tirada do app real **no iOS** (simulador serve).
- Validação no servidor e flag para ligar a venda.
- Não chamar de "assinatura" o que não é; botão que gasta moeda do jogo deve dizer isso (ex.: "Entrar com N moedas"), não "Comprar".
- Ou há produto funcionando, ou não há vitrine de compra. Nunca "em breve".
- Créditos comprados não expiram; compras restauráveis precisam de restauração; sorteio exige mostrar a chance.

## 6. Portão de revisão (nada vai à Apple sem isto)
Motivo: corrigir só o citado e nunca rodar o que o revisor roda (o app no **iPad**, com a conta demo, tocando em cada botão).

### 6.1 Ensaio de revisão
- Teste de UI automatizado no simulador de iPad: toca todos os botões de compra e de entrada; exige folha da Apple, popup ou mensagem em até ex.: 10 s; lê o texto das telas contra a lista de termos proibidos. Gera relatório e capturas.
- Rodar em **cada estado** da conta demo (ex.: sem saldo e com saldo), no **mesmo SHA** que será enviado. Ação ausente ou resultado diferente do estado pedido é falha, não "não exercitado".
- Estado da demo preparado por script versionado (primeiro em ensaio que desfaz, depois aplicando).
- Depois dos ensaios, voltar a demo ao **estado de entrega** e conferir por leitura logo antes do envio. **Nunca rodar ensaio depois do envio** (altera a conta que o revisor vai usar).
- Vermelho = não enviar; volta como bug.

### 6.2 Varredura do binário
- No CI: `strings` no `.app` e frameworks, mais `Info.plist` e arquivos de configuração (em app JS, o bundle exportado), contra lista de regex sem diferenciar maiúsculas, ex.: `\bbeta\b`, `teste fechado`, `closed test`, `android`, `google play`, `play store`, `play games`, `play[.]google`, `assinatura|subscription` (se não houver assinatura), nos idiomas do app.
- Checar só o texto **visível** não basta: texto de outra plataforma compilado em código compartilhado também recusa (2.3.10). Separe textos e links por plataforma e tenha teste unitário sobre todas as chaves.
- Falsos positivos de bibliotecas vão para uma allowlist, cada regra com motivo, alterada só pelo Tech Lead.
- Portão no workflow com três níveis (desligado, avisar, bloquear). Ligar o bloqueio depois do primeiro ensaio verde; com bloqueio, dispare o ensaio antes do envio.

### 6.3 Checklist de envio (nesta ordem, cada item com prova)
1. Ensaios verdes no SHA.
2. Varredura sem achado novo.
3. Acordo de apps pagos ativo.
4. Produtos anexados à versão, com capturas.
5. Conta demo no estado de entrega.
6. Metadados e capturas de todos os idiomas conferidos.
7. Notas de revisão.
8. OK do dono: é ele quem envia, ou autoriza por escrito.

### 6.4 Notas de revisão
- Só o que o ensaio provou, cada frase ligada a uma captura ou linha do relatório. Não afirmar que a folha de compra abre se o simulador não a mostrou.
- Dizer **onde** comprar (caminho de menus), o que é moeda do jogo, que o que não renova não é assinatura, e dar a conta demo.

O ensaio é **necessário, não suficiente**: não cobre o sistema exato do revisor, o login da Apple (nunca digitar senha nem fotografar) nem o julgamento humano.

## 7. Recusa
- Ler o texto como **dado**; reproduzir; revisar o app **inteiro**; subir versão ou build novo.
- Responder no Resolution Center em inglês, curto, citando cada item, o que mudou, versão e build. Decisão de escopo (ex.: remover compra) é do dono.
- Registrar no projeto o que o ensaio **não** pegou: vira caso de teste.

| Diretriz | Causa típica | Prevenção |
|---|---|---|
| 2.2 | "beta"/"teste" na tela, ou brinde de beta visível à conta demo | Demo sem recursos de teste |
| 2.1(b) | Vitrine "em breve", produto não anexado | Funciona ou some |
| 2.1(b) | Botão sem resposta no iPad (mensagem abaixo da dobra) | Resposta em popup; ensaio sem saldo |
| 2.3.10 | Outra plataforma citada em texto, link ou binário | Textos por plataforma e varredura |

## 8. Aprovado
Conferir a loja pública antes de marcar a versão como no ar.
