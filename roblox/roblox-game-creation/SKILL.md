---
name: roblox-game-creation
description: Cria um jogo Roblox do zero, do pedido até a primeira versão jogável e testada. Use quando pedirem para criar ou começar um jogo (obby, tycoon, simulador etc.).
---

# Criar um jogo novo

## Dados do projeto
Parâmetros do projeto: `docs/PROJECT_CONTEXT.md`. Se não existir, monte com o que achar no repositório, pergunte só o que faltar e grave. Nunca grave senha, chave ou token: só o nome do segredo.

Template, scripts, pastas e convenções ficam no repositório do projeto (CLAUDE.md e docs/). Leia de lá; os caminhos abaixo são o padrão sugerido.

## 1. Design curto
Escreva `games/<slug>/DESIGN.md`: gênero, loop principal (o que se faz a cada 30 s), progressão, monetização opcional e MVP de no máximo 5 itens. Resuma ao usuário em poucas linhas e siga, salvo mudança.

## 2. Scaffold
Use o script de criação do projeto (ex.: `scripts/new-game.ps1 -Name "<Nome>"`). Sem ele, monte um projeto Rojo com Services, Controllers, Remotes e Config.

## 3. Implementar o MVP
- Seguir a skill `luau-coding-standards`.
- Servidor: um ModuleScript por sistema em `src/server/Services/`. Cliente e UI: `src/client/Controllers/`. Compartilhado: `src/shared/`.
- Mapa: `execute_luau` no Studio ou código gerador no servidor; para modelos complexos, as ferramentas de geração e de assets do MCP.
- API incerta: consultar a documentação.

## 4. Validar
Rodar o check do projeto e depois a skill `roblox-development-loop`.

## 5. Entregar
Dizer o que funciona, o que foi de fato testado e o que ficou fora. Oferecer `roblox-publishing`; nunca publicar sem confirmação.
