---
name: full-qa
description: Bateria de testes completa de ponta a ponta, seguindo o plano de testes do projeto, com evidência e relatório. Use quando o usuário pedir "bateria de testes completa", "teste completo do app", "testar tudo" ou um teste de funcionalidades antes de um release.
---

# Bateria de testes completa

Responda no idioma do usuário.

## Dados do projeto

Parâmetros do projeto: `docs/PROJECT_CONTEXT.md`. Se não existir, monte com o que achar no repositório, pergunte só o que faltar e grave. Nunca grave senha, chave ou token: só o nome do segredo.

Os detalhes ficam no repositório do projeto (`CLAUDE.md` e `docs/`, por exemplo `docs/QA_TEST_PLAN.md`) e esta skill os lê de lá: roteiro de casos, ambientes e aparelhos, qual build testar, contas de teste, como ligar e desligar o ambiente e o formato do relatório. Sem plano de testes, proponha um ao usuário antes de executar.

## Antes

- Leia o plano inteiro e siga a ordem definida nele.
- Teste a versão que o usuário final recebe (ou a que o pedido indicar) e anote o número dela.
- Ordene para gastar menos recurso: primeiro o que exige vários aparelhos ou contas, depois desligue o que não for mais usado.
- Identifique cada aparelho ou sessão antes da primeira ação.

## Durante

- Toque por coordenada vem de captura atual; quando o elemento tiver texto, prefira localizá-lo pela árvore da interface.
- Guarde evidência (captura ou log) de cada falha e dos fluxos principais.
- Confirme a falha repetindo o caso antes de reportar.
- Classifique pela gravidade (P0, P1, ...) conforme o plano.
- Use só contas e dados de teste. Nunca digite senha: login é do usuário. Nada de compra real nem ação que afete usuários reais.

## Depois

- Limpe os dados criados e desligue o que você ligou.
- Falha confirmada vira issue e segue o fluxo normal de correção (`agentic-dev-cycle`).
- Relatório no formato do projeto. Padrão: versão e ambiente; aprovados, falhos e **não executados** (com o motivo); falhas com passos para reproduzir e evidência.
- Caso não executado nunca conta como aprovado.
- Tela ou fluxo novo sem caso no plano: acrescente.
