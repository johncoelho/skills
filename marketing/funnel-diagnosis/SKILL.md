---
name: funnel-diagnosis
description: Diagnostica, etapa por etapa, por que uma campanha ou página não vende. Use quando há gasto e cliques mas poucas conversões.
---

# Diagnosticar funil

## Dados do projeto
Parâmetros do projeto: `docs/PROJECT_CONTEXT.md`. Se não existir, monte com o que achar no repositório, pergunte só o que faltar e grave. Nunca grave senha, chave ou token: só o nome do segredo.

Conta de anúncios, eventos de conversão, plataforma de checkout e histórico ficam no repositório do projeto (CLAUDE.md e docs/). Leia de lá.

## Método
1. Coletar por criativo: gasto, cliques, visitas à página, início de checkout, formulários e compras.
2. Verificar o rastreamento (gerenciador de eventos, pixel e API de conversões) antes de culpar a oferta. Rastreamento certo não cria venda.
3. Calcular a taxa de cada etapa e localizar o maior vazamento. Ex.: muitos inícios de checkout e poucos formulários apontam o checkout.
4. Com pouco volume, declarar "dados insuficientes".

Saída: causa principal, 1 ação e o que **não** fazer.

A análise é só leitura: ligar, mudar orçamento ou publicar exige OK do dono do produto.
