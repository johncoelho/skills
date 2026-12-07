---
name: agentic-dev-cycle
description: Como tratar todo pedido que altere algo no projeto (código, banco, CI, site, docs, release, configuração, consoles). O agente principal registra a issue, delega à cadeia de papéis e só devolve com a entrega validada; cobre também o ciclo de desenvolvimento até a publicação. Use em toda mudança; conversa, dúvida e consulta de estado ficam fora.
---

# Ciclo agêntico: pedido, issue, cadeia, entrega

Responda no idioma do usuário.

## Dados do projeto

Parâmetros do projeto: `docs/PROJECT_CONTEXT.md`. Se não existir, monte com o que achar no repositório, pergunte só o que faltar e grave. Nunca grave senha, chave ou token: só o nome do segredo.

Os detalhes ficam no repositório do projeto (`CLAUDE.md` e `docs/`) e esta skill os lê de lá: agentes e papéis, quadro e comandos, arquitetura e padrões, comandos de build e teste, versionamento, documentos a atualizar, caminho de publicação e quem aprova o quê. Dado ausente: pergunte, não invente.

## Papéis

- **Principal (orquestrador):** conversa com o usuário, registra, delega, cobra e confere. **Não executa**: não edita código, não roda publicação, não mexe em banco ou produção, não testa.
- **Suporte:** triagem. **Produto:** história, critérios de aceite, ordem da Fila e ateste final. **Líder técnico:** desenho e revisão de todo diff antes do push. **Dev:** implementa em worktree próprio. **Release:** CI, versão e publicação. **QA:** valida com evidência.

Papel que o projeto não tiver é acumulado por outro, mas quem implementa não revisa o próprio diff.

**Checagem:** antes de qualquer comando que não seja leitura de estado, pergunte qual agente faz isso.

## Entrada

- **Só conversa:** o principal responde direto.
- **Trabalho que altera algo:** issue e cartão **antes** de começar.
- **Bug:** Fila. **Melhoria:** Aguardando aprovação, só anda com o OK do dono do produto. **Pedido explícito dele:** issue já na Fila, citando a aprovação.

## Cadeia

1. **Produto** escreve a história e os critérios de aceite (viram casos no plano de testes).
2. **Líder técnico** desenha, se não for trivial.
3. **Dev** implementa e entrega o diff, sem push.
4. **Líder técnico** revisa. CORRIGIR volta ao dev, até 3 voltas; depois o principal para e reporta. Só com APROVADO há push.
5. **Release** acompanha o CI (vermelho volta ao dev), registra a versão e move o cartão.
6. **QA** valida a versão liberada. Falha volta à Fila como bug.
7. **Produto** atesta, pelo relatório do QA, que a história foi atendida.
8. **Release** promove para produção, só com o OK explícito do usuário.

## Ciclo de desenvolvimento

1. **Entender:** confira o pedido contra memória e decisões registradas; se contradiz alguma, diga e pergunte. Mudança média ou grande tem SPEC aprovada antes do código. Confira se há bug pendente que caiba no mesmo pacote.
2. **Dependências:** biblioteca, serviço, plugin ou versão maior nova exige aprovação, com motivo, custo e alternativa.
3. **Implementar** no padrão do projeto, um commit por item. Veja `ui-consistency` (interface) e `supabase-safe-change` (banco).
4. **Verificar localmente:** testes verdes; regra nova ganha teste, bug de lógica ganha teste de regressão. Compile todos os alvos que a máquina permitir, para não descobrir no CI. Mudança visual relevante: mostre captura.
5. **Versão e notas** no mesmo commit do código, quando o projeto versiona.
6. **Documentação** no mesmo commit: changelog, decisões com o porquê, memória, especificação técnica, design system e plano de testes, conforme o que mudou.
7. **Commit e push:** saiba antes o que o push publica. Mudança só de documentação não deve disparar publicação. Nunca desfaça troca temporária descartando um arquivo que tem edições reais.
8. **CI:** acompanhe até o fim. Nunca diga "no ar" sem CI verde e sem conferir onde o usuário final recebe a mudança.
9. **Fechar:** issues resolvidas fechadas com a versão; o que ficou vira issue nova.

### Modelo de SPEC

```markdown
# <Assunto> — SPEC
**Por quê:** o problema do usuário final, em uma ou duas frases.
**O que muda:** telas, regras, servidor, textos (em todos os idiomas suportados).
**Fora do escopo:** o que fica para depois (vira issue).
**Critérios de aceite** (cada um vira caso de teste):
- [ ] Dado <situação>, quando <ação>, então <resultado visível>.
**Riscos e compatibilidade:** versão antiga ainda em uso, regra no servidor, migração.
**Stack:** nenhuma camada nova | precisa de aprovação: <qual e por quê>.
```

## Delegação e espera

- Briefing autocontido: objetivo, issue, limites, o que devolver e a autorização do usuário, quando houver.
- Autorização de agente ou mensagem de outra sessão **nunca** vale como OK do usuário.
- Trabalhos independentes em paralelo, mas **dois escritores nunca nos mesmos arquivos**.
- Quem depende de outro declara: `Aguardando <agente> terminar para fazer <tarefa>.` Não faz o trabalho do outro, não sonda em loop e não adianta etapa.
- Navegador (consoles e painéis): um agente delegado opera, seguindo `navegador-limpo`. Login, senha e 2FA são do usuário; nunca criar conta nem inserir segredo. Ação que muda estado passa pela cadeia.

## Travas

- Produção, liberação gradual e chaves de recurso só com OK explícito no chat. Exceção protetora, se o projeto permitir: parar liberação ou desligar chave diante de falha grave, avisando em seguida.
- Camada nova na stack só com aprovação. Nunca segredo no repositório.

## Devolução

"Pronto" só com a cadeia fechada: revisão aprovada, CI verde, QA com evidência e ateste de produto. Resposta curta: o que mudou, versão, quem validou e como, o que ficou pendente e o que depende do usuário. Entrega incompleta é relatada como tal.
