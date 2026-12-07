---
name: campaign-monitoring
description: Rodada recorrente de acompanhamento de uma campanha de mídia paga, com leitura por criativo, regras de corte, pedido de variações e relatório. Use quando a rotina agendada disparar ou o dono do produto perguntar como está a campanha.
---

# Acompanhar campanha

## Dados do projeto
Parâmetros do projeto: `docs/PROJECT_CONTEXT.md`. Se não existir, monte com o que achar no repositório, pergunte só o que faltar e grave. Nunca grave senha, chave ou token: só o nome do segredo.

Conta de anúncios, campanhas, regra de corte, base de verdade da copy, quadro e histórico ficam no repositório do projeto (CLAUDE.md e docs/). Leia de lá; não adivinhe. Padrão sugerido: `docs/campanhas/<campanha>/acompanhamento.md`; acompanhe as que estiverem com `status: ativo`.

Quem coordena delega e revisa. Os papéis abaixo (tráfego, arte, copy) podem ser agentes ou a mesma pessoa.

## 1. Ler o estado (tráfego)
No gerenciador de anúncios da conta indicada:
- status da campanha, do conjunto e de cada anúncio (pausado, em análise, rejeitado, veiculando);
- por anúncio, desde o início e no último dia: gasto, impressões, alcance, frequência, cliques no link, CTR do link, CPC, retenção de vídeo (3 s, 25%, 50%, 75%, 95%), reações, comentários e compartilhamentos;
- conversões ou instalações por UTM (`utm_content` = criativo), se houver acesso.

Campanha pausada e sem gasto: registre só o status e encerre.

## 2. Diagnosticar por criativo
Compare os criativos entre si, não a campanha inteira.
- **Gancho fraco:** retenção de 3 s baixa em relação aos outros.
- **Meio fraco:** queda grande de 25% para 75% (corte lento ou pouca ação).
- **Clique fraco:** retenção boa e CTR baixo (texto, título ou CTA).
- **Fadiga:** frequência acima de 2,5 com CTR caindo dia a dia.

Antes de 1.000 impressões por criativo, registre "dados insuficientes".

## 3. Ajustar (limites rígidos)
**Pode sem perguntar** (só reduz gasto):
- pausar criativo que atingiu a regra de corte registrada no projeto (sem regra registrada, apenas proponha);
- pausar anúncio rejeitado e registrar o motivo.

**Só com OK explícito do dono do produto no chat:**
- ligar campanha, conjunto ou anúncio; subir orçamento; mudar datas, público ou posicionamentos;
- publicar criativo ou texto novo.

**Variações nascem pausadas:**
- gancho, meio ou visual fraco: novo corte, só com material real do produto;
- clique fraco: 1 ou 2 variações de texto e título, só com a base de verdade;
- subir pausadas no mesmo conjunto e listar para aprovação.

## 4. Revisar e reportar
Confira: números batem com a tela, nada foi ligado, pausas corretas, variações honestas (sem número, prêmio, depoimento ou cena inventada). Depois:
- entrada datada no `acompanhamento.md` (tabela por criativo, decisões, pendências);
- resumo de 5 linhas no quadro do projeto, com decisões de dinheiro e aprovações na primeira linha;
- commit conforme a regra do projeto.

Passada a data de término e sem gasto novo, marque `status: encerrado` e proponha o próximo passo.
