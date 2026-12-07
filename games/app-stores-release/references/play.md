# Google Play Console: do app criado à produção gradual

Menus e políticas mudam **(confirmar na loja)**.

## 1. Criar o app e assinar
- Criar app: nome, idioma padrão, app ou jogo, grátis ou pago, declarações. `applicationId` definitivo e fixo no build (pode diferir do namespace interno; nunca deixar um virar o outro).
- **Play App Signing**: o Google re-assina; você guarda a chave de **upload** em cofre.
- Keystore PKCS12: declarar `storeType = "PKCS12"` no Gradle (como JKS dá `BadPaddingException` que parece senha errada) e usar **a mesma senha** para store e key.
- `targetSdk`/`compileSdk` no mínimo exigido **(confirmar na loja)**; ao subir, instalar os pacotes novos também no CI.

## 2. Declarações (App content)
Todas verdadeiras e coerentes entre si (classificação não pode contradizer anúncios, compras e público).

| Declaração | Cuidado |
|---|---|
| Privacidade | URL pública, atualizada com o que o app faz hoje |
| Acesso ao app | Havendo login, conta demo e instruções ao revisor |
| Anúncios e ID de publicidade | Declarar **antes** do `.aab` com o SDK |
| Classificação (IARC) | Responder com honestidade; erro pode levar a remoção; refazer só com OK do dono |
| Público-alvo | Incluir criança aciona a Política Famílias ([menores-e-ia.md](menores-e-ia.md)) |
| Segurança dos dados | Obrigatória mesmo sem coleta; incluir o que os SDKs coletam |
| Exclusão de conta | Botão no app e link web |
| Governo, financeiro etc. | Responder conforme a verdade |
| Permissões sensíveis | Pedir só o que usa; algumas exigem declaração (ex.: rede local) |
| DSA (UE) | Comerciante ou não: decisão do dono |

## 3. Publicação pelo CI
- Antes do CI, no **mesmo commit** da mudança: `versionCode` +1 (obrigatório em todo release; a Play só recusa depois do build inteiro), `versionName`, notas da loja (até 500 caracteres) e changelog.
- Um script de verificação no começo do CI reprova o push sem isso e sem alinhar a versão do iOS.
- O CI gera o `.aab` assinado e publica na faixa de teste (ex.: Gradle Play Publisher). Guarde o `.aab` também como artefato, para envio manual.
- Secrets: keystore em base64, senhas, alias e o JSON da conta de serviço. Sem eles, o CI pula a publicação.
- **Conta de serviço** (o dono cria): Google Cloud > criar conta e chave JSON; Play Console > Users and permissions > convidar o e-mail dela > permissões **só deste app** (releases, e relatórios se for ler vitals). Sem admin. O JSON nunca passa pelo chat nem pelo repositório.
- Nome real da faixa na API pode diferir do painel: liste as faixas antes de assumir.
- Envio manual (reserva): só um rascunho por faixa; se "Create new release" estiver cinza, use "Edit release". Depende do dono logado e do arquivo local: usar o navegador dele.
- Atualização de app já aprovado costuma ser revisada mais rápido que o primeiro envio.

## 4. Login Google no build da loja
- O SHA-1 do OAuth é o do **certificado de assinatura do app** (Play App Signing), não o da chave de upload.
- Registrar a chave atual **e cada chave anterior** (seção de chaves antigas, fácil de não ver), usando a clássica, não a pós-quântica. Faltando uma, o erro aparece para o app como "usuário cancelou", sem mensagem.
- Um cliente OAuth Android por certificado; incluir os ids na lista permitida do backend, mantendo o Web Client ID.
- Campo de painel controlado por JavaScript pode parecer salvo sem salvar: recarregar a página para conferir.
- Cliente novo pode levar de minutos a horas para valer.

## 5. Produtos, licença e países
- Produtos: id exato, status ativo, preço-base e preços locais derivados.
- Perfil de pagamentos e impostos antes da primeira venda.
- **Teste de licença** (nível da conta): só contas de QA compram sem cobrança; testadores comuns pagam de verdade, salvo decisão contrária do dono. Antes de tirar alguém da lista, conferir que não será cobrado por engano.
- Escolher países; alguns exigem licença local para jogo online.

## 6. Produção gradual (ex.: 20% → 50% → 100%)
- Produção é passo separado, manual, depois do QA aprovar a versão. Automatize com a Play Developer API (`edits`, `tracks`), com ações promover, avançar, pausar, retomar e status, e modo de ensaio.
- `versionCode` sempre **explícito**: "promover o último da faixa" promove a coisa errada.
- Travas: variável que só liga depois da primeira produção publicada; versão concluída no teste e maior que a de produção; notas copiadas da faixa testada.
- Não há duas liberações parciais ao mesmo tempo: concluir antes de trocar.
- O tempo entre etapas (ex.: 24 h) conta do **publicado** na atividade de envio, não do fim do CI.
- Conflito de edição com outro upload: tentar de novo com espera.
- **Vitals**: ler falha e ANR por versão (Reporting API); limites ex.: falha > 1,09%, ANR > 0,47%, com amostra mínima ex.: 100 usuários no dia **(confirmar na loja)**. Sem dados ou poucos usuários não é alarme.
- Em alarme ou bug grave: desligar a flag da funcionalidade e pausar. Pausar não tira a versão de quem já recebeu.
- Marcar "produção" no banco só para a versão que chegou a 100%.

## 7. Aviso de versão nova dentro do app
- Tabela no servidor com versão, notas por idioma e indicador por plataforma, preenchida a cada release. No Android, a In-App Update API confirma se a atualização chegou ao aparelho; no iPhone, o indicador só liga com a loja pública oferecendo a versão.
- Se houver tela de novidades no app, um teste deve falhar quando faltar a entrada da versão: tela manual fica esquecida.

## 8. Build publicado diferente do local
1. Pergunte o que mudou desde que funcionava (assinatura, minificação, permissões), antes de revisar configurações ao acaso.
2. Veja os logs do servidor: nenhuma requisição significa falha no aparelho.
3. Capture o log real (`adb pair`, `adb connect`, `adb logcat -v time`) com o usuário reproduzindo.
4. Leia **a janela de tempo** do erro, não só palavras-chave: a linha decisiva pode vir de outra tag.
5. Desconfie de `catch` que engole erro (mensagem vazia, não nula, tratada como cancelamento).

## 9. Antes de pedir produção
- [ ] Requisito de testadores cumprido ([testadores.md](testadores.md)).
- [ ] Declarações coerentes e política no ar; conta demo se há login.
- [ ] Produtos ativos, licença conferida, compra de teste feita.
- [ ] OK do dono registrado.
