# Estudo: Workflow de Desenvolvimento com IA

Notas de estudo sobre como estruturar fluxo de trabalho, agentes, skills, guardrails e gates no dia a dia de desenvolvimento (em notebook), tomando como referência os repositórios do Fabio Akita (`ai-jail`, `ai-memory`, `akita-skills`) e adaptando para o nosso contexto em `my-skills`.

---

## 1. Visão Geral da Pilha de Ferramentas

Os três repositórios de referência formam uma pilha limpa de 3 camadas que se complementam com o que já temos em `my-skills`:

| Camada | Referência | Papel no fluxo | Adaptação para o nosso notebook |
| --- | --- | --- | --- |
| **Isolamento / Segurança operacional** | `ai-jail` | Sandbox de SO (`bubblewrap` + Landlock + seccomp + rlimits no Linux). É um *cinto de segurança contra acidentes* para rodar agentes em YOLO mode (auto-accept), não uma VM contra malware. | `$HOME` privado em `tmpfs`, projeto read-write, máscara de `.env`/`secrets/`, egress filtrado (`--allow-host` / `--prompt-hosts`), `--protect-git-metadata`, `--forward-port` (ex.: `49374` do `ai-memory`) e `--publish-port` para dev servers. |
| **Memória / Continuidade** | `ai-memory` | Binário Rust único. Wiki em Markdown versionada com Git como source of truth + SQLite (FTS5/entidades/grafo/vetores) como índice derivado. Zero-LLM por padrão. | Roda leve via `systemd --user` em `127.0.0.1:49374`. Suporta Antigravity CLI, Claude Code, ZCode, Codex, OpenCode. Permite trocar de agente ou fechar o notebook e retomar com `ai-memory run` / `continue` / `resume`. Pode substituir ou simplificar uma skill manual de `handoff`. |
| **Processo / Disciplina de engenharia** | `akita-skills` + `my-skills` | Playbooks sob demanda (`SKILL.md` + `references/`) para design, auditoria, revisão, refatoração e entrega. | Não copiar skills de terceiros verbatim (carregam hardware/premissas alheias, como RTX 5090 / Omarchy). Extrair padrões e reescrever seguindo as convenções do `my-skills`. |

---

## 2. Onde Cada Conceito se Encaixa

Boa parte da confusão em engenharia com IA vem de misturar camadas diferentes:

```text
[ Workflow ]      ← A esteira ponta a ponta (da ideia ao código em produção)
    │
    ├── [ Gates ]          ← Cancelas entre fases (só avança com evidência / aprovação)
    ├── [ Orquestração ]   ← Quem executa o quê, em paralelo ou sequência, com qual modelo
    │       │
    │       └── [ Agente / Harness ]  ← O loop LLM + ferramentas (Claude Code, Antigravity, ZCode)
    │               │
    │               └── [ Skills ]    ← Playbooks carregados sob demanda para cada tipo de tarefa
    │
[ Guardrails ]    ← As muretas contínuas que limitam o raio de ação o tempo todo
```

### Definições práticas

1. **Agente (e Harness)** — *o executor*
   - **Agente:** o loop `LLM (raciocínio) + ferramentas (ler/editar/rodar shell) + contexto` iterando até cumprir um objetivo.
   - **Harness:** a "casca" em volta do modelo que fornece ferramentas, permissões, hooks, MCP e interface (Claude Code, Antigravity CLI, ZCode, Codex, OpenCode).
   - **Subagente:** uma instância isolada desse mesmo loop para não poluir a janela principal (ex.: revisor ou pesquisador).

2. **Skill** — *o manual sob demanda*
   - Conhecimento procedural empacotado (`SKILL.md` + `references/` + scripts opcionais) que ensina **como executar bem uma tarefa específica** (`grill-me`, `rfc`, `learn`, `simplify`, `pr-audit`).
   - Existe por **economia de contexto** (*progressive disclosure*): o agente só carrega quando o gatilho dispara.

3. **Workflow** — *a esteira completa*
   - O caminho de ponta a ponta encadeando etapas, skills, ferramentas e decisões humanas.
   - Exemplo já definido no `my-skills`: `grill-me` → `rfc` → revisão adversarial → ADRs → implementação → testes → review → commit.
   - **Diferença:** uma *skill* resolve uma etapa ou disciplina; o *workflow* é a esteira inteira.

4. **Orquestração** — *a coordenação entre execuções*
   - Decide **quem** faz **o quê**, em que ordem (sequencial vs paralelo), em qual worktree/modelo, e como consolida o resultado.
   - Só compensa quando o ganho de paralelismo, isolamento de contexto ou custo supera o custo de coordenação.

5. **Guardrails** — *as muretas da estrada (contínuas)*
   - Limites que valem **durante toda a execução** para impedir dano ou desvio.
   - **Hard guardrails (determinísticos, fora do LLM — os mais confiáveis):** `ai-jail` (bloqueia acesso fora do projeto, mascara `.env`, filtra rede, protege `.git/hooks`), sanitização de segredos nos hooks do `ai-memory`, linters/typecheck.
   - **Soft guardrails (instrucionais, em prompts/skills):** "não faça drive-by refactor", "não use nomes vagos". Ajudam, mas podem falhar sob pressão de contexto — tudo que é crítico precisa virar *hard guardrail*.

6. **Gates** — *as cancelas entre fases (discretas)*
   - Checkpoints binários entre etapas: **passou → avança; não passou → trava**.
   - Exemplos:
     - **Design gate:** não escrever código antes do `grill-me` / `rfc` fechado.
     - **Fresh-evidence gate:** nunca declarar "corrigido/passou" sem saída fresca de teste/build da árvore atual.
     - **Circuit breaker (gate de parada):** falhou 3 tentativas no mesmo bug → para e reavalia a arquitetura em vez de continuar chutando.
     - **Human gate:** aprovação explícita do humano antes de `git push`, release ou permissão `OPEN` no `ai-jail`.

---

## 3. Perguntas e Respostas (Como Funciona na Prática)

### Como alguém chega a 600+ commits num dia?
Não é um agente "tendo ideias sozinho" em loop infinito. É a soma de quatro fatores:
1. **Execução em lote (batches):** um único comando dispara auditoria + implementação + testes + docs + commit para vários tickets (5 a 20) em sequência.
2. **Paralelismo em múltiplas janelas/repos:** vários agentes rodando ao mesmo tempo em panes diferentes (tmux/Herdr), cada um isolado no seu `ai-jail`, em projetos ou worktrees separados.
3. **Granularidade de commit:** cada fase do `deepwork` e cada ticket/ajuste/doc do `github-resolution` gera um commit focado (além de merges de PRs de contribuidores que também entram no gráfico do GitHub).
4. **Zero fricção de permissão:** dentro do `ai-jail` em *YOLO mode*, o agente não trava centenas de vezes esperando confirmação manual de comando.

### Quando e como dar o "start" pro agente? O que é esse start?
O start é **sempre humano e intencional** — normalmente um prompt curto que encadeia skills sobre uma fila de trabalho concreta.

Exemplo real do `akita-skills`:
```text
/local-llm run pr-audit/iss-audit, github-resolution on correct branches, then push at the end (no release this time)
```

O start acontece quando existe **escopo delimitado**:
- Um RFC/ADR ou plano em fases aprovado;
- Uma fila acumulada de issues/PRs;
- Uma rodada explícita de auditoria ou refatoração.

### O agente "continua tendo ideias de melhorias" ou para quando termina?
**Ele para quando termina o escopo** (ou quando bate num gate/blocker). Deixar o agente inventando melhorias infinitas gera *slop* e churn desnecessário.

As melhorias vêm de **3 fontes estruturadas**:
1. **Plano / RFC / ADRs definidos antes** (o agente executa até fechar todas as fases).
2. **Fila externa real** (issues, bug reports e PRs abertos por usuários).
3. **Auditorias explícitas sob demanda** (`security-audit`, `post-refactor`, `simplify`, `pr-post-audit`), que encontram bugs irmãos (*"fix the class, not the instance"*), lacunas de teste ou docs desatualizados — virando o próximo lote.

### Quando ocorre a revisão humana?
A revisão humana **não desaparece — ela muda de lugar**, indo para 3 pontos de alta alavancagem:
1. **Na entrada (Design / Aprovação):** aprovar o RFC/ADR, o plano em fases ou o relatório de auditoria antes do código.
2. **Nos gates de exceção (quando trava):** o agente para e pergunta quando encontra decisão de produto/escopo, risco de segurança, release, ou atinge o *circuit breaker* (3 tentativas falhas no mesmo bug, ou limite de re-reviews).
3. **Na saída (Resumo de decisões + CI + Release):** o agente registra toda escolha autônoma relevante como `Ruling: <decisão> — <por quê> — <custo se errar>` e apresenta tudo no resumo final. A revisão linha-a-linha intermediária fica com **subagentes revisores** (com regras estritas contra viés), e o humano valida decisões, diffs críticos e releases.

### Os agentes rodam dia e noite? Preciso deixar o PC sempre ligado?
**Não.** Para o dia a dia num notebook, o padrão mais produtivo é de **sessões assíncronas curtas/médias (15 min a 1–2h)**:
- Você define bem a tarefa (`grill-me` / `rfc`), dá o start no agente (no `ai-jail`) e segue fazendo outra coisa.
- Ele executa, testa, faz a autorrevisão e **para** ao concluir ou bater num gate.
- Se precisar fechar o notebook no meio, o `ai-memory` preserva o estado e `ai-memory continue` retoma depois sem perder contexto.
- Execução 24/7 só faz sentido em lotes enormes muito bem especificados — e, quando necessária, vai para homelab/VPS/CI, não para o notebook pessoal.

### Qual o nível de detalhe ideal de uma ADR? (ex.: token em cookie `HttpOnly` vs `localStorage`)

**Regra de ouro: especifique invariantes e portas de 1 via; deixe portas de 2 vias para o agente.**

Quando existem 3 maneiras diferentes de implementar algo com o mesmo resultado aparente, a pergunta decisiva é:
> *"Se o agente escolher a opção errada aqui, isso muda o modelo de segurança, o contrato externo, os dados persistidos ou é caro de trocar depois?"*

- **SIM → vai na ADR (especifique de forma explícita e fechada).**
  Exemplo: **token em cookie `HttpOnly`/`SameSite` vs `localStorage`** é 100% matéria de ADR. Ambos "funcionam", mas têm modelos de ameaça diferentes (XSS vs CSRF) e afetam backend, CORS e fluxo de auth.
- **NÃO → não vai na ADR (deixe o agente decidir).**
  Se as opções têm o mesmo comportamento observável, mesma segurança, mesmo contrato e baixo custo de refactor futuro (estrutura de helpers internos, organização privada dentro de um módulo já delimitado), não polua a ADR.

#### Como separar para não sobrecarregar a ADR
1. **Regras permanentes do projeto (`AGENTS.md` / `CLAUDE.md`):** padrões recorrentes que valem sempre (ex.: *"nunca armazenar tokens em `localStorage`"*, *"validar entradas na borda"*). Escreve uma vez, não repete em toda ADR.
2. **ADR (curta e durável):** apenas *o que foi decidido, por quê e o que foi descartado* em decisões de alto impacto (segurança, schema/dados, contratos públicos, fronteiras entre módulos, infra/libs). Se um refactor interno quebrar a ADR, ela estava detalhada demais.
3. **RFC / Plano de entrega (temporário):** o recorte concreto daquela entrega (fases, arquivos afetados, critérios de aceite e testes).

#### Calibrador prático
- **Antes do código:** use o `grill-me` para caçar bifurcações de porta de 1 via sem precisar lembrar de tudo de cabeça; depois o `rfc`/ADR cristaliza só o que é decisão real.
- **Durante/depois do código:** se o agente tomou uma decisão que te faz pensar *"eu nunca teria feito assim"* (visível no ledger `Ruling:`), faltou uma invariante (sobe para ADR ou `AGENTS.md`). Se você está escrevendo pseudo-código na ADR, detalhou demais.

---

## 4. Próximos Passos do Estudo

- [ ] Mapear todas as skills do `akita-skills` por categoria (auditoria, execução, revisão, segurança, orquestração, utilitários).
- [ ] Cruzar os padrões úteis do `akita-skills` com o roadmap atual do `my-skills` (`domain-modeling`, `codebase-design`, `code-review`, `tdd`, `diagnosing-bugs`, `wait-what`, `handoff`, `research`).
- [ ] Definir quais ferramentas da pilha (`ai-jail`, `ai-memory`) adotar no notebook e como configurá-las juntas.
