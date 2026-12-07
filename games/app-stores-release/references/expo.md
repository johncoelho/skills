# Expo / React Native: o que conferir antes das lojas

Padrões do Expo mudam por SDK: confirmar na documentação da versão do projeto.

## Decidir primeiro
- **EAS (nuvem) ou build local/CI próprio.** Define assinatura, versão e envio. EAS tem planos pagos e login do dono; build local precisa de plugin de assinatura, keystore fora do repositório e um caminho de envio (ex.: Gradle Play Publisher ou manual).
- iOS exige macOS: EAS Build ou runner macOS com `expo prebuild`.

## `app.json` / `eas.json`
- [ ] `android.package` e `ios.bundleIdentifier` definitivos.
- [ ] `android.versionCode` e `ios.buildNumber` (ou fonte remota do EAS), com trava no CI para a versão igual em todos os arquivos.
- [ ] Perfil `submit` (Play: conta de serviço e `.aab`; Apple: id do app no ASC e chave da API).
- [ ] `ios.infoPlist`: exportação e frases de permissão claras (microfone, câmera etc.).
- [ ] Plugin e capability de Entrar com a Apple; conferir as entitlements no `.ipa`.
- [ ] Ícone final, não o do template.
- [ ] `targetSdk` vigente conferido no `.aab` **(confirmar na loja)**.

## Armadilhas
- O bundle JS é legível: **nenhum segredo no cliente**. Chave que já foi publicada ou commitada precisa ser rotacionada.
- Textos como "Google Play", "Android" ou "beta" no código chegam ao `.ipa`: rodar a varredura de termos no bundle.
- `ios.supportsTablet: true` significa revisão e capturas no iPad. Adaptar o ensaio de revisão (ex.: Maestro no simulador).
- Login Google no build de loja precisa dos SHA-1 do Play App Signing ([play.md](play.md)).
- Atualização OTA é camada nova: só com decisão do dono.
