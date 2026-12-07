---
name: handoff
description: "Consolida uma sessão muito grande num documento de passagem, fora do repositório, para abrir uma sessão nova sem perder nada. Uso manual: /handoff <foco da próxima sessão>."
argument-hint: "Qual será o foco da próxima sessão?"
disable-model-invocation: true
---

Origem: adaptado de `mattpocock/skills` (skill `handoff`), licença MIT.

Objetivo: escrever um documento que resume a conversa atual para um agente novo continuar o trabalho. Se o usuário passou argumentos, trate-os como o foco da próxima sessão e adapte o documento a ele. Responda no idioma do usuário.

## Passo 1. Salvar fatos duráveis na memória do projeto

Antes de gerar o documento, salve na memória nativa **do projeto atual** os fatos duráveis novos (decisões do usuário, regras, preferências, estado da fila). A pasta de memória vem indicada no contexto da sessão; se não houver, pule este passo e registre os fatos na seção "Decisões e regras". Um arquivo por tópico, no formato dos já existentes, e atualize o índice `MEMORY.md`. Não repita no documento o que já está na memória: só referencie.

## Passo 2. Gerar o documento

Local: **fora do repositório**, no scratchpad da sessão ou na pasta temporária do sistema (`handoff-<data-hora>.md`). Nunca em `docs/` nem em pasta versionada.

Conteúdo (curto, sem colar logs nem diffs longos):

1. Objetivo e o último pedido do usuário (nas palavras dele).
2. Feito e verificado.
3. Em andamento: agentes, sessões, issues, quadros, commits e hashes.
4. Decisões e regras novas.
5. Pendências que dependem do usuário.
6. Links (issues, PRs, quadros) e arquivos tocados, com caminho completo.
7. Regras do projeto: o que o `CLAUDE.md` e a memória mandam (por exemplo, quem delega e quem executa). Só referencie.
8. Skills sugeridas para o próximo agente.
9. Memória: caminho do `MEMORY.md` e dos arquivos de tópico.

Não duplique o que já existe em specs, planos, issues, commits ou diffs: referencie por caminho ou URL.

## Redação de segredos

NUNCA copie tokens, chaves de API, senhas, conteúdo de `.env`, cabeçalhos de autorização, dados pessoais nem caminhos sensíveis. Troque por "[segredo omitido]".

## Final

Informe o caminho completo do arquivo e instrua: "Na sessão nova, aponte este arquivo e peça para continuar". Sugira `/compact` só se a sessão atual ainda for útil.
