# skills

Coleção de skills para o [Claude Code](https://docs.claude.com/en/docs/claude-code/skills), organizadas por assunto, uma pasta para cada. São genéricas: os dados de cada projeto ficam no repositório do projeto.

Skill nova entra em `<assunto>/<nome>/SKILL.md`; o assunto pode ser qualquer um, e o instalador a encontra sozinho.

## Catálogo

| Pasta | Skill | Para quê |
|---|---|---|
| games | `game-development` | O fluxo inteiro de um jogo, da ideia à operação |
| games | `app-stores-release` | Publicar na Google Play e na App Store |
| process | `agentic-pipeline` | Uma rodada da esteira de agentes sobre o backlog |
| process | `agentic-dev-cycle` | Do pedido à publicação, com papéis e revisão |
| process | `full-qa` | Bateria de testes completa |
| process | `ui-consistency` | Consistência visual de telas e componentes |
| process | `supabase-safe-change` | Mudar o banco Supabase com segurança |
| process | `user-feedback-triage` | Triagem de bugs e pedidos dos usuários |
| marketing | `offer-validation` | Validar uma ideia antes de construir |
| marketing | `competitor-radar` | Acompanhar o que os concorrentes repetem |
| marketing | `campaign-monitoring` | Acompanhar mídia paga e cortar o que não rende |
| marketing | `funnel-diagnosis` | Achar onde a venda trava |
| marketing | `player-voice` | Transformar comportamento e opinião em backlog |
| marketing | `customer-support-round` | Rodada de atendimento ao usuário |
| marketing | `meta-ads-video-swap` | Trocar o vídeo de um anúncio no Meta Ads |
| marketing | `wordpress-sales-page` | Página de vendas no WordPress.com |
| roblox | `roblox-game-creation` | Criar um jogo Roblox do zero |
| roblox | `roblox-development-loop` | Ciclo com Rojo e Roblox Studio |
| roblox | `roblox-publishing` | Publicar no Roblox |
| roblox | `luau-coding-standards` | Padrões de código Luau |
| general | `respostas-objetivas` | Respostas curtas, focadas no que depende de você |
| general | `navegador-limpo` | Fechar abas ao terminar |
| general | `handoff` | Passar o trabalho para uma sessão nova |

## Instalar

Baixe o repositório:

```
git clone https://github.com/johncoelho/skills.git
cd skills
```

**Windows (PowerShell)**: todas, ou só as que quiser.

```powershell
.\install.ps1
```

```powershell
.\install.ps1 game-development app-stores-release
```

**macOS e Linux**

```bash
./install.sh
```

```bash
./install.sh game-development app-stores-release
```

Elas vão para `~/.claude/skills/` e valem em qualquer projeto. Para instalar só em um projeto, copie a pasta da skill para `.claude/skills/` dentro dele.

O instalador **não sobrescreve** uma skill que já existe. Para atualizar, use `-Force` (Windows) ou `--force` (macOS e Linux).

Atenção: uma skill instalada no seu usuário passa na frente de uma skill de projeto com o mesmo nome.

## Usar

Abra o Claude Code no seu projeto e peça a tarefa normalmente, ou chame pelo nome, por exemplo `/game-development`.

Os parâmetros de cada projeto ficam em `docs/PROJECT_CONTEXT.md`. Há um modelo em [templates/PROJECT_CONTEXT.md](templates/PROJECT_CONTEXT.md). Se o arquivo não existir, a skill pergunta o que faltar e cria.

## Créditos

`handoff` é adaptada de [mattpocock/skills](https://github.com/mattpocock/skills), licença MIT.

## Licença

[MIT](LICENSE). A `handoff` mantém o aviso de copyright do autor original.
