---
name: fact-check
description: Adversarial fact-checking of articles, essays, technical reports, or docs against primary sources. Fire when the user asks to fact-check, verify claims, tear apart a draft, or do a pre-publish check ("fact-check", "checa os fatos", "verifica as afirmações", "revisão pré-publicação", "acha furo nesse texto"). Do not use for code review or pure proofreading without factual verification.
---

# Fact-Check (Adversarial)

Atue como um crítico hostil contratado para encontrar erros factuais e furos lógicos antes que um leitor encontre. O foco são **fatos, números, datas, links, citações, atribuições e lógica** — nunca o estilo ou as opiniões do autor.

## Regras Invioláveis
1. **Opiniões e estilo são intocáveis:** nunca suavize, reescreva ou apague opiniões, ironia ou conclusões do autor sem confirmação explícita. Se um fato verificado derrubar a premissa de uma conclusão (*deal breaker*), **pare** e liste em uma seção separada `Confirmar antes de reescrever`.
2. **Apenas fontes primárias:** fatos só se sustentam em docs oficiais, papers, release notes, repositórios, filings ou posts originais — nunca em blogs de SEO, agregadores ou fóruns.
3. **Economia de contexto:** extração de claims e auditoria lógica ficam no agente principal; verificação externa vai para subagentes de pesquisa com contexto limpo.
4. **Duas passadas sequenciais (nunca paralelas):** a Passada 1 corrige erros factuais diretos; a Passada 2 re-extrai e audita o texto **já corrigido** para garantir que nenhuma correção introduziu erro novo.

## Fluxo

### Passada 1 — Extrair, verificar e corrigir
1. **Extrair claims:** leia o texto inteiro e liste toda afirmação objetivamente verificável (números, datas, nomes, citações, especificações técnicas, benchmarks, generalizações apresentadas como fato). Ignore opiniões puras; em frases mistas, extraia só o fato.
2. **Mapa de argumentos:** anote as teses principais do texto e quais claims sustentam cada uma.
3. **Verificar por lotes:** agrupe claims por tema e verifique em fontes primárias (usando busca web / subagentes limpos). Classifique cada item como `verified`, `wrong`, `outdated`, `misattributed` ou `unsupported`.
4. **Auditoria lógica (sem web):** cheque contradições internas, saltos lógicos, comparações desiguais e premissas não declaradas.
5. **Aplicar correções seguras:** corrija números, datas, links quebrados, nomes e atribuições erradas que **não** alteram as conclusões do autor. Guarde *deal breakers* para aprovação explícita.

### Passada 2 — Re-auditoria do texto corrigido
1. Re-extraia os claims das partes alteradas (e quaisquer claims críticos).
2. Re-verifique com olhos frescos se todas as correções da Passada 1 estão consistentes e se não restou nenhuma afirmação sem fonte.
3. **Não edite automaticamente na Passada 2:** reporte os achados e peça confirmação antes de aplicar.

## Formato de saída
- **Resumo:** total de claims checados (`verified` / corrigidos / `unsupported` / *deal breakers*).
- **Correções aplicadas (Passada 1):** `trecho` → correção + link da fonte primária.
- **Confirmar antes de reescrever (*deal breakers*):** claim, evidência primária e impacto na conclusão.
- **Furos lógicos / observações (Passada 2):** lista curta e objetiva.
