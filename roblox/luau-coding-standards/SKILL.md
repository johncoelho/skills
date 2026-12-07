---
name: luau-coding-standards
description: Padrões de código Luau e arquitetura Roblox (tipagem strict, cliente/servidor, RemoteEvents seguros, DataStore, performance, monetização). Use ao escrever ou revisar qualquer código .luau.
---

# Padrões Luau / Roblox

## Dados do projeto
Parâmetros do projeto: `docs/PROJECT_CONTEXT.md`. Se não existir, monte com o que achar no repositório, pergunte só o que faltar e grave. Nunca grave senha, chave ou token: só o nome do segredo.

Estrutura de pastas, bibliotecas, ids e histórico ficam no repositório do projeto (CLAUDE.md e docs/). Leia de lá; os caminhos abaixo são o padrão sugerido.

## Linguagem
- `--!strict` em todo arquivo; tipe parâmetros e retornos públicos; `export type`.
- `task.wait/spawn/defer/delay`, nunca `wait/spawn/delay`. Interpolação com crases: `` `Coins: {n}` ``.
- `game:GetService("X")` no topo. Use `workspace`, não `game.Workspace`.
- `table.freeze` em constantes. Evite globais.

## Arquitetura
- Servidor em `src/server/Services/*.luau`, cada um com `:Start()`; cliente em `src/client/Controllers/*.luau`.
- Comunicação só por `Shared/Remotes.luau`; nomeie eventos pelo fato (`CoinsChanged`, `PurchaseRequested`).
- O cliente pede, o servidor decide. Todo `OnServerEvent` valida tipos (`typeof`), limites, distância, cooldown por jogador e posse.
- Estado no servidor (tabela por `UserId`), espelhado em `leaderstats` ou atributos para a UI.

## Dados
- DataStoreService sempre em `pcall`, com retry exponencial; salvar em `PlayerRemoving` e `game:BindToClose`.
- Em produção, prefira ProfileStore (evita perda e duplicação).
- No Studio, DataStore exige **Game Settings > Security > Enable Studio Access to API Services** em place publicado.

## Performance
- Desconecte conexões e destrua o que não usa.
- Sem `while true` sem `task.wait`; prefira eventos com throttling.
- Efeitos no cliente; física e regras no servidor. `CollectionService` para muitos objetos iguais.

## Monetização
- Game Passes: `UserOwnsGamePassAsync` (em `pcall`) e `PromptGamePassPurchaseFinished`.
- Developer Products: `ProcessReceipt` idempotente, registrando `PurchaseId` processados.

## Conteúdo
Siga as Community Standards; texto escrito por jogadores passa por `TextService:FilterStringAsync`.

Em dúvida sobre uma API, consulte a documentação oficial (ou a cópia local indicada pelo projeto).
