# my-skills

Skills pessoais para uso nos meus projetos. Este repo é o source of truth; a instalação é por symlink, então `git pull` atualiza tudo.

Padrões e inspiração adaptados de [mattpocock/skills](https://github.com/mattpocock/skills) (repo de referência clonado em `~/Projetos-pessoais/skills`).

## Skills

| Skill | O que faz | Invocação |
| --- | --- | --- |
| [grill-me](skills/grill-me/SKILL.md) | Entrevista implacável em rodadas que afia decisões de arquitetura e regras de negócio antes do código ser escrito. Dispara sozinha nos momentos decisivos; stateless, sinaliza ADR no fim. | Automática (model-invoked) |
| [rfc](skills/rfc/SKILL.md) | Escreve, revisa adversarialmente e evolui RFCs antes de designs não triviais — proposta com alternativas descartadas, veredito binário, extração de ADRs e disciplina de status (`draft/accepted/rejected/superseded`). | Automática (model-invoked) |
| [learn](skills/learn/SKILL.md) | Sessão completa de ensino técnico que amplia conhecimento sobre qualquer assunto de tecnologia: recall espaçado na entrada, calibração, deep dive por primeiros princípios (deriva o conceito das primitivas, ex. containers via cgroups/namespaces), quiz de recall e cheatsheet persistente. Perfil leve portátil em `$LEARNING_HOME` (default `~/Projetos-pessoais/learning`); tema recorrente promove a workspace completo. Exportação opcional de cada cheatsheet para o Anytype — MCP `@anyproto/anytype-mcp` quando conectado, senão API local direta (`127.0.0.1:31009`, pede para abrir o app se fechado); config em `$LEARNING_HOME/anytype.json`. | Automática (model-invoked) |
| [code-review](skills/code-review/SKILL.md) | Revisão focada e pós-refactor sobre diff ou range de commits: roda gate local (Fresh Evidence), delega olhos frescos ao subagente `reviewer` e classifica achados (`BLOCKING`/`SHOULD-FIX`/`NIT`). Somente leitura por padrão. | Automática (model-invoked) |
| [simplify](skills/simplify/SKILL.md) | Simplifica código preservando comportamento exato — reduz aninhamento, mistura de abstrações, violações de CQS, nomes vagos e *slop*, validando cada passo com os testes existentes. | Automática (model-invoked) |
| [tdd](skills/tdd/SKILL.md) | AI-TDD pragmático e planejamento de verificação (`Evidence Path → Red → Green → Simplify`): exige teste falhando pelo motivo certo antes do código, bloqueia testes *vacuous* e fecha com Fresh Evidence. | Automática (model-invoked) |
| [codebase-design](skills/codebase-design/SKILL.md) | Identifica atrito arquitetural e propõe aprofundamento de módulos (*deep modules*, *seams*, *deletion test*) respeitando ADRs existentes e integrando com `grill-me` e `rfc`. | Automática (model-invoked) |
| [reflect](skills/reflect/SKILL.md) | Revisa sessões e fricções repetidas para sugerir a menor melhoria útil (`AGENTS.md`, ajuste em skill, nova skill ou nada). Conservadora e baseada em evidência. | Manual (`/reflect`) |
| [crab-voice](skills/crab-voice/SKILL.md) | Transforma ideias brutas, tópicos ou rascunhos em prosa técnica na voz pessoal do autor (PT-BR), entrevistando antes de inventar e preservando opiniões. Primeira etapa antes de `fact-check`, `humanizer` e `article-finish`. | Automática (model-invoked) |
| [fact-check](skills/fact-check/SKILL.md) | Verificação factual adversarial de artigos e textos técnicos em 2 passadas contra fontes primárias, preservando opiniões do autor e travando em *deal breakers*. | Automática (model-invoked) |
| [humanizer](skills/humanizer/SKILL.md) | Remove padrões estruturais de texto gerado por IA (*not-X-but-Y*, aberturas encenadas, tríades, inflação) preservando voz, fatos, código e links. | Automática (model-invoked) |
| [article-finish](skills/article-finish/SKILL.md) | Acabamento final de artigos após `fact-check` e `humanizer`: teto de 4 frases por parágrafo, números arredondados na prosa, `grep` de vícios de voz e parada no Human Gate. | Automática (model-invoked) |

## Instruções Globais, Subagentes e Templates

- [agents/AGENTS.md](agents/AGENTS.md) — instruções globais enxutas (~35 linhas), válidas para todos os projetos (idioma, Design Gate, anti-slop, Fresh-Evidence Gate, 3-Fix Breaker, commits e `Rulings`). Linkado automaticamente por `./scripts/link-skills.sh` para `~/.agents/AGENTS.md`, `~/.claude/CLAUDE.md` e `~/.zcode/AGENTS.md`.
- [subagents/explorer.md](subagents/explorer.md) e [subagents/reviewer.md](subagents/reviewer.md) — subagentes read-only essenciais (pesquisa sem poluir contexto e revisão independente sem viés). Linkados automaticamente em `~/.claude/agents/` e `~/.agents/agents/`.
- [templates/AGENTS.md](templates/AGENTS.md) — template por projeto (com snippets para C, Rust, TS/JS e Python) para copiar na raiz de cada repositório.

## Instalação

```bash
./scripts/link-skills.sh
```

Cria symlinks de cada skill em `~/.zcode/skills`, `~/.agents/skills` e `~/.claude/skills`, do `AGENTS.md` global em `~/.zcode/AGENTS.md`, `~/.agents/AGENTS.md` e `~/.claude/CLAUDE.md`, e dos subagentes em `~/.claude/agents` e `~/.agents/agents`. Reexecute depois de adicionar, remover ou renomear itens.

## Convenções

- **Model-invoked vs user-invoked**: skills automáticas (model-invoked) carregam descrições agressivas com gatilhos ricos, porque a `description` é o sinal primário de disparo. Skills que só fazem sentido manualmente usam `disable-model-invocation: true`.
- **Progressive disclosure**: `SKILL.md` enxuto (abaixo de ~100 linhas); profundidade vai em `references/` e o corpo aponta quando ler.
- **Autocontidas**: cada skill é completa em si; dependências entre skills viram instrução explícita de invocar via Skill tool, nunca referência cruzada de arquivos.
- **Criação preguiçosa**: nada de arquivo ou diretório antes de ter conteúdo real pra pôr nele.

## Roadmap

Próxima leva, vinda do repo de referência e do estudo do `akita-skills`: `domain-modeling`, `security-audit`. Depois: `diagnosing-bugs`, `wait-what`, `handoff`, `research`.

Pipeline de decisão acordado (2026-10-06): `grill-me` elicita → `rfc` materializa a proposta → revisão adversarial → ADRs destilam o que é durável → código consome o RFC aceito como brief.
