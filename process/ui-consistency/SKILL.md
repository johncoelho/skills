---
name: ui-consistency
description: Garante a consistência visual do produto. Use ao criar ou alterar qualquer tela, popup, componente, cor, texto de interface, ícone ou animação, e para incluir no design system algo que ele ainda não tinha.
---

# Design system

Responda no idioma do usuário.

## Dados do projeto

Parâmetros do projeto: `docs/PROJECT_CONTEXT.md`. Se não existir, monte com o que achar no repositório, pergunte só o que faltar e grave. Nunca grave senha, chave ou token: só o nome do segredo.

Os detalhes ficam no repositório do projeto (`CLAUDE.md` e `docs/`, por exemplo `docs/DESIGN_SYSTEM.md`) e esta skill os lê de lá: arquivos de tokens e componentes, papéis das cores, regras de layout, vocabulário, idiomas suportados, capturas de referência e onde o design system é publicado.

## Fontes em sincronia

1. **Código** (fonte da verdade): tokens e componentes compartilhados.
2. **Documento** no repositório: regras e tabelas.
3. **Vitrine** externa, se houver: tokens, prévias de componentes e capturas reais.

## Antes de desenhar

Leia o documento do design system e veja o contexto real (capturas de referência ou o app rodando).

## Ao construir

- Só tokens: nenhuma cor, tamanho de fonte ou espaçamento solto na tela. Cor por papel (estrutura, ação, perigo, identidade).
- Componente existente antes de criar outro.
- Uma ação principal em destaque por tela.
- Ação destrutiva sempre com confirmação e saída segura ao lado.
- Texto por chave de tradução, em todos os idiomas suportados, com o vocabulário do produto.
- Siga o estilo definido de ícones, arte, formas e sombras.
- Animação só quando informa algo.

## Quando o sistema não tem o que você precisa

1. Crie o componente compartilhado e parametrizado, ou o token. Token novo precisa de papel claro e não duplica outro.
2. Atualize o documento (cores, tipografia, componentes).
3. Atualize a vitrine, se houver: quando usar, o que o consumidor fornece, estados, arquivo de origem e prévia. Envie só o que mudou, lendo antes o índice atual para não sobrescrever o trabalho de outros. Publicar em local acessível a terceiros exige aprovação.
4. Registre no changelog e, se for decisão de identidade, no registro de decisões.

## Conferência final

- Captura da tela comparada às de referência: margens, hierarquia, destaque único.
- Contraste e legibilidade de texto sobre cada fundo.
- Todos os idiomas cabem sem cortar.
