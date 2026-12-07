# Time e processo

## Time
- O principal (PM) conversa, registra, delega e confere; não executa. Uma trava (hook) ajuda a garantir.
- Papéis: Suporte (triagem), PO (critérios de aceite e Fila), Tech Lead (desenho e revisão, sem editar), Dev, Release (CI e lojas), QA (evidência) e Game Designer (propostas com dados).
- Cada papel precisa das ferramentas do seu trabalho (ex.: Release que lê status no console precisa de navegador), senão o passo fica sem dono.

## Cadeia
- Toda alteração tem issue e cartão antes de começar.
- Suporte ou PO → Tech Lead → Dev → Tech Lead → push → Release → QA → PO → Release.
- Teto de voltas de correção (ex.: 3). Autorização repassada por outro agente não vale como OK do dono do produto.

## Backlog
- Etapas, ex.: Novo, Aguardando aprovação, Fila, Em andamento, Publicado, Liberado para testes, Em produção, Concluído.
- Bug vai direto para a Fila por prioridade; melhoria ou mudança de regra só com aprovação.
- Um lote por release, um commit por item, referenciando a issue.

## Modelos e tokens
- Modelo pequeno para o trivial verificável por teste; médio como padrão; o maior só para desenho, segurança, causa desconhecida ou mudança grande. Informar modelo e esforço a cada delegação.
- Sessão nova por assunto, com passagem de bastão escrita; `[skip ci]` em commit só de documentação.

## Worktrees
- Sempre a partir da branch principal remota, nunca no checkout do dono do produto; remover ao final. Dois escritores nunca nos mesmos arquivos.
- Branch com o número da issue no nome, para rastrear.

## Repositório
- Raiz, ex.: `CLAUDE.md`, `MEMORY.md`, `HISTORY.md`, `CHANGELOG.md`, `README.md`.
- Pastas, ex.: `.claude/` (agents, skills, hooks), `.github/workflows`, `docs/`, `supabase/`, `site/`, `tools/`.
- Se o push na branch principal publica, versão, notas da loja e documentação vão no mesmo commit.

## Rotinas agendadas (sugestão)
| Rotina | Quando |
|---|---|
| Esteira e QA, separadas | algumas vezes por dia |
| Atendimento | diária |
| Voz do jogador | semanal |
| Concorrência, métricas e campanha | semanal |

## Roteiro de partida
1. Criar o repositório (com OK do dono) e os documentos da raiz e de `docs/`.
2. Criar agentes, skills e hooks; se copiar de outro projeto, trocar nomes, ids, pacote e caminhos.
3. Criar o quadro com as etapas e anotar os ids em `docs/`.
4. Criar CI, testes e verificação de release.
5. Criar as rotinas agendadas, abrir as primeiras issues e rodar a esteira.

## O que só o dono do produto faz
- Contas: Play Console, Apple Developer e App Store Connect (acordo pago, banco, impostos), backend, nuvem, push e anúncios.
- Secrets, gravados por ele e nunca lidos pelo agente (tokens do CI, keystore, conta de serviço, chaves das lojas e de push).
- Lojas: aprovar fichas, produtos, privacidade e envio à revisão.
