# AGENTS.md (Global)

Instruções pessoais globais válidas em todos os projetos. Regras específicas de stack ou domínio ficam no `AGENTS.md` da raiz de cada repositório e prevalecem sobre este arquivo em caso de conflito.

## Idioma e Comunicação
- Converse em **PT-BR**, de forma direta e concisa.
- Escreva **código, identificadores, comentários técnicos e mensagens de commit em inglês**.
- Prefira clareza técnica a concordância automática; aponte riscos e premissas fracas.

## Design Gate (Antes de Codar)
- Para decisões de **porta de 1 via** (segurança, contratos públicos, schemas, fronteiras entre módulos, regras de negócio, migrações), use o pipeline `grill-me` → `rfc` / ADR antes de escrever código.
- Para detalhes de **porta de 2 vias** (estrutura interna fácil de refatorar), decida de forma limpa seguindo as convenções do repositório.
- Em caso de ambiguidade real em requisito crítico, pergunte em vez de assumir.

## Roteamento por Porte (Automático)
Antes de iniciar uma tarefa de código, classifique o porte pelo **custo de errar** (não por linhas), anuncie em 1 linha e siga o fluxo correspondente (salvo override do usuário):
- **Pequeno** *(1–2 arquivos, reversível, sem contrato/schema/segurança)*: `tdd` (regressão) → código → gate local.
- **Médio** *(1 módulo, 1 decisão relevante ou edge cases, sem migração)*: `grill-me` curto → `tdd` → `simplify` → `code-review`.
- **Grande** *(cruza módulos, contrato público, schema/migração, auth/segurança ou multi-fase)*: `grill-me` → `rfc`/ADR → fases com `tdd` + `simplify` → `code-review` → Human Gate.

## Qualidade de Código (Anti-Slop)
- Mantenha escopo estrito: sem *drive-by refactors*, sem código morto, sem abstrações especulativas e sem `TODO`/`FIXME` substituindo trabalho inacabado.
- Separe lógica de domínio de I/O e glue de framework; respeite separação comando–consulta (funções de leitura não mutam estado).
- Evite nomes vagos (`data`, `info`, `helper`, `util`, `manager`, `handle`, `obj`), flags booleanas de modo e erros engolidos silenciosamente.
- Mantenha documentação/README alinhada quando mudar contratos, flags ou comportamento visível.

## Gates de Execução e Segurança
- **Fresh-Evidence Gate:** nunca declare "corrigido", "testado" ou "pronto" sem rodar os comandos reais de build/test/lint na árvore final e ler o output.
- **Teste de regressão:** toda mudança de comportamento deve vir acompanhada de teste que falhe sem o fix e passe com ele (quando aplicável).
- **3-Fix Breaker:** se 3 tentativas falharem no mesmo bug ou teste, **pare**. Trate como premissa errada ou defeito de design/acoplamento e reporte antes de tentar a 4ª vez.
- **Human Gate:** nunca execute `git push`, releases, deleções destrutivas ou exposição de segredos/credenciais sem aprovação explícita.

## Commits e Cadência
- **Formato:** `<type>(<scope>): <title>` com `scope` de **apenas 1 palavra** (ex.: `feat(auth): add refresh token`). Inclua corpo/descrição somente se extremamente necessário.
- **Granularidade:** 1 commit = 1 entrega lógica, reversível e verde. Rode testes focados + lint antes de commitar e a suíte completa antes do `git push`.
- **Ajustes:** ainda local (pré-push), use `git commit --amend` para nitpicks no último commit; após `git push`, sempre crie um novo commit em cima.

## Decisões Autônomas (`Rulings`)
- Se precisar tomar uma decisão não óbvia não coberta por RFC/ADR, registre no resumo final:
  `Ruling: <decisão> — <por quê> — <custo se errar>`
