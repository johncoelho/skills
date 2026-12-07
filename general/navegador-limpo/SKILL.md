---
name: navegador-limpo
description: Gerencia o uso do navegador do usuário. Fecha as abas e o grupo de abas quando o trabalho termina e deixa aberta só a aba que depende dele (login, 2FA, senha, pagamento, termos, conferência). Use ANTES de abrir qualquer aba no Chrome (claude-in-chrome) ou no navegador interno, ao delegar tarefa de navegador a um subagente, e SEMPRE antes de encerrar um turno em que alguma aba foi aberta.
---

# Navegador limpo

Duas metas: **gastar menos memória** e **o usuário ver de relance o que espera por ele**.

**Regra de ouro:** grupo de abas aberto = tem algo esperando o usuário. Trabalho terminado = nenhuma aba, nenhum grupo.

## Antes de abrir

1. Precisa mesmo do navegador? Se uma CLI, uma API, um conector MCP ou um arquivo resolve, use isso.
2. No Chrome, chame `tabs_context_mcp` primeiro. Aba desta sessão que já serve é reaproveitada (`navigate`).
3. Meta: **uma aba de trabalho**. Segunda aba só quando as duas precisam ficar lado a lado, e fecha assim que a comparação acabar.

## Durante

- Anote o `tabId` de cada aba que abrir e para quê. Aba aberta por clique ou popup conta como sua.
- Terminou o uso de uma aba: feche na hora, não no fim.
- Espera longa (build, revisão, processamento, agente trabalhando): **feche** e guarde a URL. Reabra para conferir.
- Delegou a um subagente: escreva no briefing "feche as abas que abrir; se uma ficar aberta, devolva URL e motivo". Quem abriu fecha; você confere.

## Antes de encerrar o turno (obrigatório)

Vale também para turno que terminou em erro, bloqueio ou interrupção.

1. `tabs_context_mcp` para listar o que sobrou no grupo desta sessão.
2. Para cada aba, uma pergunta: **o usuário precisa fazer algo nesta tela, agora?**
   - **Não**: `tabs_close_mcp`. Fechar a última remove o grupo.
   - **Sim**: mantenha, no máximo **uma aba por pendência**, já na tela exata da ação.
3. Se fechou várias, chame `tabs_context_mcp` de novo para confirmar.
4. No navegador interno (`mcp__Claude_Browser__*`), mesma regra: `tabs_context` e `tabs_close`. Pare com `preview_stop` o servidor que você subiu e não usa mais.

## O que justifica manter uma aba

Mantém: login, senha ou 2FA; pagamento ou aceite de termos; botão final que só o usuário pode clicar; download ou arquivo que ele precisa escolher; formulário preenchido esperando a revisão dele; tela que ele pediu para ver.

Não mantém: "pode ser útil depois", resultado que cabe em uma frase ou link, documentação ou pesquisa, status em processamento, página de erro.

## Marcar a pendência

Na aba que ficar, marque o título (`javascript_tool`), no idioma do usuário:

```js
document.title = "🔴 VOCÊ: <ação em até 3 palavras> · " + document.title.replace(/^🔴 VOCÊ:.*? · /, "")
```

É melhor esforço: se o site sobrescrever o título ou o script for negado, siga sem insistir. Nunca altere mais nada na página por causa disso.

## Como avisar

No fim da resposta, diga em uma linha o que fazer na aba aberta. Ex.: "Na aba **🔴 VOCÊ: fazer login**, entre na conta e me avise." Se nada ficou aberto, não narre a limpeza.

Quando o usuário disser que resolveu: conclua o passo, confira e **feche a aba**.

## Limites

- Só feche abas do grupo **desta sessão**. Nunca feche abas pessoais nem tente alcançar as de outra sessão.
- Não feche aba com formulário preenchido ou envio em andamento que se perderia: conclua ou mantenha como pendência.
- Esta skill não autoriza nada novo: login, senha, pagamento, termos e publicação continuam com as mesmas regras de aprovação.
