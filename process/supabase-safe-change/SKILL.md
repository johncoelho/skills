---
name: supabase-safe-change
description: Como mudar um banco Supabase com segurança (tabelas, RPCs, RLS, gatilhos, Edge Functions, configuração). Use sempre que for criar ou alterar SQL, função, política RLS ou configuração em um projeto Supabase.
---

# Mudança no Supabase

Trate o banco como produção, com usuários reais, salvo indicação clara em contrário. Responda no idioma do usuário.

## Dados do projeto

Parâmetros do projeto: `docs/PROJECT_CONTEXT.md`. Se não existir, monte com o que achar no repositório, pergunte só o que faltar e grave. Nunca grave senha, chave ou token: só o nome do segredo.

Os detalhes ficam no repositório do projeto (`CLAUDE.md` e `docs/`) e esta skill os lê de lá: qual é o projeto Supabase, onde ficam os arquivos SQL, contas de teste, fuso horário das regras, tabela de configuração e funções auxiliares. Confirme o projeto alvo antes de aplicar qualquer coisa.

## Regras

1. **O arquivo SQL no repositório é a fonte da verdade.** Mude o arquivo primeiro e aplique uma migração com o mesmo conteúdo (`apply_migration`, nome em snake_case que descreva a mudança). Se a aplicação for barrada, guarde o patch fora do repositório e não faça commit até aplicar.
2. Regra que envolve saldo, pontos, recompensa ou permissão roda no servidor, em RPC `security definer set search_path = public`; o cliente só pede. Valide quem chama dentro da função. `revoke all ... from public` (e de `anon`, que pode ter permissão própria) e `grant execute` só ao papel necessário.
3. RLS ligado em toda tabela nova, com a política mínima.
4. Mesma assinatura: `create or replace function`. Mudou o retorno: `drop` + `create`, avisando, porque clientes antigos chamam a função.
5. Número ajustável vai para configuração no banco, com valor padrão e seed idempotente (`on conflict do nothing`).
6. Regras baseadas em "dia" usam o fuso definido pelo projeto.
7. Compatibilidade: a versão anterior do cliente continua em uso. A mudança funciona com ela ou é feita em duas etapas.
8. Apagar ou alterar dados em massa, ou remover tabela ou coluna, exige OK explícito do usuário.
9. Segredos só nos secrets do Supabase, nunca no repositório nem no cliente.

## Testar antes de anunciar

Monte o cenário e chame a RPC como cada usuário dentro de um bloco que **desfaz tudo**:

```sql
do $$
declare a uuid; r record; out text := '';
begin
  select id into a from auth.users where email = '<conta de teste>';
  -- monte o cenário (insert ...)
  perform set_config('request.jwt.claims', json_build_object('sub', a, 'role', 'authenticated')::text, true);
  select * into r from minha_rpc();
  out := out || format('resultado: %s | ', r);
  raise exception 'RESULTADO (rollback): %', out;
end $$;
```

O erro devolvido traz o resultado e nada fica gravado (efeitos externos ao banco e sequências não são desfeitos). Use contas de teste, nunca dados de usuário real. Esse bloco não testa RLS se rodar com um papel que a ignora: para testar políticas, assuma o papel com `set local role authenticated`.

## Depois

- Rode os advisors do Supabase para achar falhas de segurança e desempenho.
- Registre no changelog e, se for regra de produto, na documentação e nas decisões.
- Mudou algo coberto por testes: ajuste o plano de testes.
