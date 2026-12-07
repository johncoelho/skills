---
name: meta-ads-video-swap
description: Adiciona ou troca vídeo em anúncio no Meta Ads Manager por automação de navegador. Use quando o seletor de mídia travar em imagens ou for preciso criar anúncio em vídeo.
---

# Vídeo no Meta Ads

## Dados do projeto
Parâmetros do projeto: `docs/PROJECT_CONTEXT.md`. Se não existir, monte com o que achar no repositório, pergunte só o que faltar e grave. Nunca grave senha, chave ou token: só o nome do segredo.

Conta de anúncios, Página, campanhas e caminho dos arquivos de mídia ficam no repositório do projeto (CLAUDE.md e docs/). Leia de lá.

## Método
- O seletor de mídia pode travar em imagens quando o anúncio original é estático: crie o anúncio já com vídeo ou duplique um anúncio de vídeo.
- Upload por automação é limitado: peça ao usuário o caminho local do arquivo ou que faça o envio.
- O aviso sobre WhatsApp não bloqueia.
- A tabela é virtualizada: leia pelo texto da página ou JavaScript e confira no gerenciador de eventos.

## Travas
- Anúncio novo ou duplicado fica **pausado**.
- Ligar, publicar ou mudar orçamento só com OK explícito do dono do produto.
