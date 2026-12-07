# Menores de idade e IA de terceiros

Não é parecer jurídico: base legal, faixas e países são decisão do dono com apoio jurídico. Políticas **(confirmar na loja)**.

## 1. Lei (antes de pensar em loja)
- **LGPD art. 14**: melhor interesse da criança e do adolescente; consentimento específico e destacado de um responsável para dados de criança, com esforço razoável de verificação; não condicionar a participação a dados além do necessário; informação clara, também para a criança.
- **ECA Digital (Brasil)**: app voltado ou provável de ser acessado por menores deve obter faixa etária (ex.: sinais de idade da loja) e **não ter caixa de recompensa aleatória**.
- **COPPA** (EUA, menores de 13) e **GDPR**: valem conforme os países de distribuição; restringir países reduz escopo.
- O bloqueio costuma ser a lei, não a loja: resolva consentimento, registro, exclusão e exportação antes de pagar conta de loja ou rodar piloto.

## 2. Play: Política Famílias
- Aplica-se se alguma faixa do público inclui criança. A faixa declarada tem de ser verdadeira; ficha que atrai criança com outro público declarado pode ser recusada.
- Anúncios: só SDKs certificados para Famílias, sem personalização; formatos limitados; público misto pede tela neutra de idade.
- Dados: sem ID de publicidade e identificadores de aparelho, telefone ou localização precisa; declarar tudo, inclusive de SDKs.
- Social: aviso de segurança, controle por adulto, sem chat com desconhecidos.

## 3. Apple: Kids e crianças
- **Kids Category (1.3)**: sem links externos ou compras sem portão parental; em geral sem analytics e anúncios de terceiros; não enviar dado pessoal a terceiros.
- **5.1.4**: fora da categoria Kids, não usar termos que sugiram público principal infantil.
- Tutor ou chat com IA de terceiros é provavelmente incompatível com Kids: avalie antes de escolher a categoria.
- Login só próprio ou educacional é dispensado do 4.8.

## 4. Checklist com menores
- [ ] Decidir Kids/Famílias ou público geral; faixa e países.
- [ ] Sem anúncio e sem compra é o caminho mais curto.
- [ ] Política simples para responsável e criança, citando os operadores.
- [ ] Sem dado real de menor em testes, capturas e issues.
- [ ] Testadores da Play são adultos do time ou responsáveis, não alunos reais.

## 5. IA de terceiros
### Apple
- **5.1.2(i)**: divulgar e pedir **permissão explícita antes** de enviar dado pessoal (texto, áudio, contexto) a IA de terceiros.
- **1.2**: conteúdo gerado por IA pede filtro, denúncia com resposta rápida, bloqueio e contato.
- Login Google ou Facebook pede opção equivalente (4.8); modo convidado não conta como equivalente na leitura conservadora. Remover um login já usado deixa contas sem acesso.

### Play
- Política de IA generativa: o desenvolvedor responde pelo que a IA gera. Testar os modelos com prompts de risco, oferecer denúncia no app e avisar que é IA.
- Data safety com tudo o que vai aos provedores; exclusão no app e na web.

### Riscos de produto
- Modelo gratuito ou de catálogo pode sumir: se todos falharem na revisão, é recusa (backend precisa estar vivo). Tenha reserva e teste a cada release.
- Restrinja no servidor os modelos aceitos; não repasse o que o cliente pedir (custo).
- Chave só no servidor, válida e monitorada.
- Leia os termos de retenção e treino de cada provedor antes de escrever a política.
- Não prometer "grátis para sempre" quando depende de terceiros.
