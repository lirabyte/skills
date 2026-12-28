# AGENTS.md — <Nome do Projeto>

> Copie este arquivo para a raiz do repositório, preencha os blocos abaixo e remova os exemplos de stacks que não se aplicam (mantenha entre 30 e 50 linhas).

## Visão Geral e Estrutura
- **O que é:** <1–2 frases sobre o propósito do projeto>
- **Stack:** <ex.: Rust / C / TypeScript / Python>
- **Mapa:** `src/` (código principal), `tests/` (testes), `docs/adr/` (decisões duráveis)

## Comandos Oficiais (Sempre Usar Estes)
<!-- Deixe apenas os comandos reais deste projeto -->
- **Build:** `<ex.: cargo build | cmake --build build | pnpm build>`
- **Testes:** `<ex.: cargo test | ctest --test-dir build | pnpm test | pytest>`
- **Lint / Format:** `<ex.: cargo clippy -- -D warnings | clang-tidy | pnpm lint | ruff check .>`
- **Run local:** `<comando para subir o projeto>`

## Invariantes e Portas de 1 Via (Nunca Quebrar)
- <ex.: Auth web usa cookie HttpOnly + SameSite=Lax; nunca guardar tokens em localStorage>
- <ex.: Toda entrada externa é validada na borda antes de entrar no domínio>
- <ex.: Nunca alterar migrations já aplicadas; criar nova migration>
- Consulte `docs/adr/` e `docs/rfcs/` antes de alterar contratos públicos ou schemas.

## Regras da Stack (Manter Só a do Projeto)
<!-- Escolha/adapte as 2–4 regras que importam nesta stack:
- C: compilar com `-Wall -Wextra -Werror`; testar com ASan/UBSan quando disponível; deixar ownership de memória explícito.
- Rust: zero `unwrap()`/`expect()` em código de produção (propagar erro tipado); `cargo clippy` limpo.
- TS/JS: `strict: true`; sem `any` implícito; validar payloads externos na borda (ex.: Zod).
- Python: type hints em assinaturas públicas; usar o venv/gerenciador do projeto; zero `except:` nu.
-->
- <regra 1 da stack>
- <regra 2 da stack>

## Não Tocar / Fora de Escopo
- Arquivos gerados, lockfiles (exceto ao adicionar dependência explicitamente) e `.env*`.
