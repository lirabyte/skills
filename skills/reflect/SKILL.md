---
name: reflect
description: Review recent sessions and repeated workflow friction to suggest the smallest useful reusable improvement (rule in AGENTS.md, skill, subagent, or no change). Manual-only reflection pass.
disable-model-invocation: true
---

# Reflect

Revisão conservadora e baseada em evidência para evoluir seu workflow (`my-skills`, `AGENTS.md`, `subagents/`). O objetivo é transformar **fricção real repetida** na menor melhoria útil — tratando **"não criar nada"** como resultado válido quando a evidência for fraca.

## Fontes de evidência (nesta ordem)
1. Conversa atual e instruções explícitas do usuário.
2. Contexto do projeto (`AGENTS.md`, `docs/adr/`, `docs/rfcs/`, notas locais, histórico de commits recentes).
3. Ativos existentes em `my-skills` (`agents/AGENTS.md`, `skills/`, `subagents/`, `templates/`).
4. Memória persistente (`ai-memory`, se disponível) para padrões recorrentes entre sessões.

Nunca inspecione arquivos pessoais fora de escopo, credenciais ou segredos.

## Processo

### 1. Inventariar o que já existe
Antes de propor qualquer novidade, verifique as skills, subagentes e regras já presentes no `AGENTS.md` global e do projeto. Se um ativo existente já cobre o caso, prefira **estender ou ajustar** em vez de duplicar.

### 2. Identificar padrões repetidos
Procure sinais com **pelo menos 2 ocorrências** (salvo se o usuário pedir explicitamente para empacotar um fluxo específico):
- mesma sequência de comandos ou verificações repetida entre sessões;
- mesma regra de projeto ou preferência reexplicada várias vezes;
- mesma falha recorrente por falta de guardrail, gate ou instrução clara;
- mesma etapa manual de pesquisa, review ou setup repetida com entradas/saídas previsíveis.

### 3. Escolher a menor forma útil
Use sempre o mecanismo menos pesado que resolve o problema:
1. **Nada / Skip** — ocorrência isolada, ambígua ou já coberta.
2. **Regra curta no `AGENTS.md`** (projeto ou global) — ajuste simples de comportamento.
3. **Ajuste em skill existente** — quando já existe skill no mesmo momento do fluxo.
4. **Nova skill** — procedimento reutilizável com gatilhos claros e múltiplos passos.
5. **Novo subagente** — apenas quando precisa de isolamento real de contexto ou olhos frescos.

### 4. Propor antes de editar
Nunca altere `AGENTS.md`, skills, subagentes ou configs silenciosamente. Apresente a proposta e peça confirmação.

## Formato de saída
```markdown
## Reflect

### Padrões encontrados
- <padrão>: <evidência / frequência> → forma recomendada

### Mudanças recomendadas
- <arquivo/ativo> — <o que mudar em 1 linha> (por que é a menor forma útil)

### Descartados / Precisa de mais evidência
- <candidato> — <motivo>
```

Se nada tiver evidência forte, diga diretamente: *"Nenhum padrão repetido forte encontrado. Não recomendo criar nem alterar ativos agora."*
