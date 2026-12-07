---
name: roblox-publishing
description: Publica ou atualiza um jogo no Roblox, pelo Studio ou pela Open Cloud Place Publishing API. Use quando pedirem para publicar, subir, lançar ou atualizar o jogo.
---

# Publicar no Roblox

## Dados do projeto
Parâmetros do projeto: `docs/PROJECT_CONTEXT.md`. Se não existir, monte com o que achar no repositório, pergunte só o que faltar e grave. Nunca grave senha, chave ou token: só o nome do segredo.

`universeId`, `placeId`, pastas e histórico de versões ficam no repositório do projeto (CLAUDE.md, docs/ e `publish.json` do jogo). Leia de lá. A chave de API fica só no `.env`, fora do git.

Publicar é público e afeta a conta do usuário: **confirme antes**, dizendo qual place e versão.

## Pré-checagem
O check do projeto passa e o playtest (skill `roblox-development-loop`) está ok.

## A. Primeira publicação (Studio)
1. Abra o `.rbxl` gerado ou o place com Rojo conectado.
2. O usuário faz **File > Publish to Roblox** (nome, descrição, gênero) e define público ou privado em **Game Settings**.
3. Anote em `games/<slug>/publish.json`: `{ "universeId": 0, "placeId": 0 }`.

## B. Atualizações (Open Cloud)
1. O **usuário** cria a API key no Creator Dashboard, com `universe-places: write` só para essa experiência, e salva em `games/<slug>/.env` como `ROBLOX_API_KEY=...`. Nunca peça a chave no chat nem a digite.
2. Confira que o `.gitignore` inclui `.env`.
3. Publique:
```powershell
$cfg = Get-Content games/<slug>/publish.json | ConvertFrom-Json
$key = ((Get-Content games/<slug>/.env) -match '^ROBLOX_API_KEY=') -replace '^ROBLOX_API_KEY=', ''
Invoke-RestMethod -Method Post `
  -Uri "https://apis.roblox.com/universes/v1/$($cfg.universeId)/places/$($cfg.placeId)/versions?versionType=Published" `
  -Headers @{ 'x-api-key' = $key } -ContentType 'application/octet-stream' `
  -InFile "games/<slug>/build/<slug>.rbxl"
```
A resposta traz `versionNumber`. `versionType=Saved` salva sem publicar.
