---
name: codebase-design
description: Find architectural deepening opportunities in a codebase, informed by domain vocabulary and docs/adr/. Fire when the user asks to improve architecture, find structural refactoring opportunities, consolidate shallow or tightly-coupled modules, or make a codebase more testable and navigable ("melhora a arquitetura", "codebase design", "módulos acoplados", "onde refatorar").
---

# Codebase Design

Identifique atrito arquitetural real e proponha **oportunidades de aprofundamento** (*deepening opportunities*) — refactors que transformam módulos rasos em módulos profundos, melhorando testabilidade e navegabilidade.

Use o vocabulário exato de [references/language.md](references/language.md) em toda sugestão (`Module`, `Interface`, `Implementation`, `Depth`, `Seam`, `Adapter`, `Leverage`, `Locality`). Não substitua por termos vagos ("component", "service", "API", "boundary").

## Princípios-chave
- **Deletion test:** imagine deletar o módulo. Se a complexidade some, era só um *pass-through*. Se ela reaparece em N chamadores, o módulo justificava sua existência.
- **A interface é a superfície de teste:** chamadores e testes cruzam a mesma *seam*.
- **1 adapter = seam hipotética; 2 adapters = seam real.** Não crie abstração onde nada varia.

## Processo

### 1. Explorar
1. Leia `AGENTS.md`, glossário de domínio (se houver) e ADRs em `docs/adr/` na área afetada — ADRs registram decisões já fechadas.
2. Delegue ao subagente `explorer` uma varredura orgânica buscando atrito real:
   - Onde entender um único conceito exige pular entre vários módulos pequenos?
   - Onde há módulos **rasos** (interface quase tão complexa quanto a implementação)?
   - Onde lógica foi extraída só para testar isoladamente, perdendo **locality**?
   - Onde módulos acoplados vazam detalhes através da *seam*?
   - Quais partes são difíceis de testar pela interface atual?
3. Aplique o **deletion test** em todo suspeito de ser raso.

### 2. Apresentar candidatos (sem propor código ainda)
Liste candidatos numerados, cada um com:
- **Arquivos / módulos envolvidos**
- **Problema:** por que a estrutura atual gera atrito
- **Solução:** descrição direta em texto do aprofundamento proposto
- **Benefícios:** em termos de *locality*, *leverage* e testabilidade
- **Conflito com ADR (se houver):** só proponha reabrir uma ADR quando o atrito for real e concreto; sinalize explicitamente (`contradiz ADR-NNNN — vale revisitar porque...`).

Não proponha interfaces detalhadas ainda. Pergunte: **"Qual desses candidatos você quer explorar?"**

### 3. Aprofundar a escolha
Quando o usuário escolher um candidato:
- Acione a skill `grill-me` (via Skill tool) para fechar restrições, forma da *seam*, dependências e quais testes sobrevivem.
- Se a mudança cruzar fronteiras de módulo ou alterar contrato/schema, acione a skill `rfc` antes de escrever código.
- Se o usuário rejeitar um candidato por um motivo estrutural durável, ofereça registrar uma ADR curta para que futuras revisões não sugiram o mesmo refactor.
