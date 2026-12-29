---
name: code-review
description: Focused code review and post-refactor sweep on a diff, commit range, or recent changes. Fire when the user asks for a review ("revê isso", "code review", "checa esse diff", "post-refactor", "olha antes de commitar/pushar") or after a non-trivial feature, bug fix, or refactor before pushing. Read-only by default; does not edit code unless explicitly asked.
---

# Code Review

Revisão focada com olhos frescos sobre o que mudou recentemente. O objetivo é pegar defeitos reais antes do commit ou push — **não** reescrever código estável nem inventar nitpicks.

## 1. Definir o escopo
Escolha o menor recorte útil:
1. Se o usuário informou um range/PR/branch, use exatamente esse range.
2. Caso contrário, use mudanças locais (`git diff` / `git diff --cached`) ou os últimos commits não enviados (`@{u}..HEAD`).
3. Não leia o repositório inteiro; use o subagente `explorer` apenas se o diff cruzar muitos arquivos e precisar mapear consumidores.

## 2. Gate local (Fresh Evidence)
Rode os checks documentados no `AGENTS.md` do projeto (build, testes focados/completos, lint, formatador).
- Se uma ferramenta não estiver instalada, reporte como **lacuna de validação**, nunca como aprovado.
- Nunca marque o gate como verde reutilizando resultado antigo de outra árvore.

## 3. Revisão independente (olhos frescos)
Quando a mudança for não trivial (>2 arquivos ou lógica crítica), delegue a inspeção do diff ao subagente `reviewer`:
- Passe apenas o range/diff, os caminhos alterados e os `AGENTS.md`/ADRs relevantes — **nunca** pré-julgue achados nem passe a narrativa otimista da implementação.
- Proíba subagentes aninhados e peça uma nota de 1 linha para dívidas pré-existentes deixadas fora de escopo.

## 4. Superfície de verificação
Verifique nos arquivos tocados:
- **Corretude e regressões:** edge cases, race conditions, defaults alterados, bugs irmãos em call sites paralelos (*fix the class, not the instance*).
- **Erros e fronteiras:** erros engolidos, fallbacks silenciosos, classes de erro colapsadas (validação vs domínio vs infra); em C: UB/ownership; em Rust: `unwrap()`/`expect()` em produção; em TS/Python: validação na borda.
- **Invariantes e segurança:** aderência a ADRs/`AGENTS.md`, portas de 1 via (auth, permissões, segredos, inputs não confiáveis).
- **Testes e risco de flake:** teste de regressão para cada mudança de comportamento; sem `sleep`/relógio/rede/estado global compartilhado; sem testes enfraquecidos só para passar.
- **Anti-slop e docs:** *drive-by refactors*, código morto, abstrações sem 2º consumidor, domínio misturado com I/O, violação de CQS (consulta mutando estado), nomes vagos, flags booleanas de modo, docs/README desatualizados.

## 5. Política de edição
Esta skill é **somente leitura por padrão**. Não edite arquivos automaticamente; apresente os achados e só aplique correções se o usuário aprovar.

## Formato de saída
```markdown
## Code Review

Range: <range>
Gate: <pass | fail | partial> (<comandos rodados>)
Veredito: APPROVE | REQUEST_CHANGES

### Achados
- [BLOCKING | SHOULD-FIX | NIT] <path:linha> — <problema concreto>. <correção sugerida>

### Testes / risco de flake
- <resumo curto>

### Fora de escopo (opcional)
- <1 linha por dívida pré-existente, se relevante>

### Próximo passo
- <ação concreta única, ou "pronto para commit/push">
```

Se não houver achados materiais, diga `APPROVE` diretamente e liste os checks que passaram.
