---
name: wordpress-sales-page
description: Cria ou ajusta página de vendas no WordPress em um único bloco HTML. Use ao montar, redesenhar ou corrigir landing page em WordPress.
---

# Página de vendas no WordPress

## Dados do projeto
Parâmetros do projeto: `docs/PROJECT_CONTEXT.md`. Se não existir, monte com o que achar no repositório, pergunte só o que faltar e grave. Nunca grave senha, chave ou token: só o nome do segredo.

Site, produto, links de checkout ou afiliado, avisos legais, identidade visual e histórico ficam no repositório do projeto (CLAUDE.md e docs/). Leia de lá.

## Montagem
- Um único bloco `core/html` com `<style>` e marcação, criado como **rascunho**.
- Largura total: `width:100vw; margin-left:calc(50% - 50vw); max-width:none`.
- Esconder header e footer do tema; zerar a margem do `entry-content`.
- CSS grid com media queries, SVG inline, barra de CTA fixa.
- Esconder o CTA fixo enquanto o banner de cookies estiver aberto.

## Conteúdo
- Nunca inventar depoimento, bônus, número, prêmio ou escassez.
- Link de afiliado: `rel="nofollow sponsored noopener"` e avisos exigidos (afiliação, saúde, plataforma de venda).

## Conferência
- Testar em desktop e em 400 px de largura.
- Se a atualização retornar erro de resposta grande demais ("result exceeds maximum tokens"), a gravação pode ter ocorrido: confira visualmente antes de repetir.
- Publicar ou alterar página no ar só com OK do dono do produto.
