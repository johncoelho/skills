---
name: roblox-development-loop
description: Ciclo de desenvolvimento Roblox com Rojo e MCP do Roblox Studio (sincronizar, playtest, console, screenshot, input simulado, correção). Use ao testar, depurar ou verificar qualquer mudança em um jogo Roblox.
---

# Editar, sincronizar, testar

## Dados do projeto
Parâmetros do projeto: `docs/PROJECT_CONTEXT.md`. Se não existir, monte com o que achar no repositório, pergunte só o que faltar e grave. Nunca grave senha, chave ou token: só o nome do segredo.

Caminho dos jogos, scripts de validação, porta e instalação das ferramentas ficam no repositório do projeto (CLAUDE.md e docs/). Leia de lá; `games/<slug>` e `scripts/check.ps1` são o padrão sugerido.

## Pré-requisitos (verifique, não assuma)
1. Studio aberto: `list_roblox_studios` no MCP do Studio. Se falhar, peça ao usuário para abrir o Studio, logar, ligar **Assistant > Manage MCP Servers > Enable Studio as MCP server** e reiniciar o Claude Code. Enquanto isso, valide só com o script de check.
2. Um place aberto (Baseplate serve).

## Sincronizar
Em background, pois o servidor não termina:
```powershell
rojo serve games/<slug>/default.project.json
```
No Studio, o plugin Rojo precisa de **Connect** (porta padrão 34872); na primeira vez peça ao usuário. Confirme com `search_game_tree` (ex.: `ServerScriptService.Server`). Sem Rojo, abra o `.rbxl` gerado pelo build.

## Playtest
1. `get_studio_state`: garanta modo Edit.
2. `start_stop_play` para iniciar.
3. `get_console_output`: erros e `warn`; confirme que os serviços iniciaram.
4. `screen_capture`; `character_navigation`, `user_keyboard_input`, `user_mouse_input` para agir como jogador.
5. `execute_luau` para verificações rápidas.
6. `start_stop_play` para parar.

## Corrigir
Edite os arquivos em `src` (não no Studio), deixe o Rojo sincronizar e repita. Reporte só o que foi observado.
