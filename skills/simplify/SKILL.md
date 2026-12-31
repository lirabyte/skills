---
name: simplify
description: Simplify code for clarity and maintainability without changing behavior. Fire when the user asks to simplify, clean up, reduce complexity, or remove slop ("simplifica", "limpa esse código", "tá verboso/complexo", "tira slop"), or after a feature works and tests pass but the implementation feels heavier than needed.
---

# Simplify

Reduza complexidade preservando o comportamento **exato**. O objetivo não é menos linhas — é código mais fácil de ler, entender, alterar e debugar.

Teste de ouro: *"Alguém novo no projeto entenderia isso mais rápido que o original?"*

## Quando NÃO usar
- O código já está claro e enxuto — não simplifique por hábito.
- Você ainda não entendeu o que o código faz — compreenda antes de tocar.
- Trecho crítico de performance onde a versão "mais simples" piora o custo mensurável.
- Código descartável / spike que será jogado fora.

## Princípios
1. **Preservar comportamento exatamente:** mesmas entradas, saídas, efeitos colaterais, semântica de erro e edge cases. Na dúvida se preserva comportamento, não altere.
2. **Seguir as convenções do projeto:** leia `AGENTS.md` e código vizinho antes. Simplificação que quebra o estilo do repo é *churn*.
3. **Clareza acima de esperteza:** fluxo explícito vence código compacto difícil de decifrar; mantenha nomes intermediários úteis.
4. **Escopo estrito:** simplifique apenas o que foi pedido ou alterado recentemente — zero *drive-by refactors*.

## Sinais de simplificação
- Aninhamento profundo → *guard clauses* e helpers predicados com nome claro.
- Funções longas misturando níveis de abstração (regra de domínio misturada com I/O, framework ou formatação).
- Violação de separação comando–consulta (função de leitura com efeito colateral oculto).
- Ternários aninhados ou condicionais repetidas em vários call sites.
- Flags booleanas de modo (dividir em funções explícitas) ou `>3` parâmetros posicionais soltos (agrupar em struct/tipo coeso).
- Nomes vagos (`data`, `info`, `thing`, `manager`, `helper`, `util`, `handle`, `process`, `obj`) e booleanos sem prefixo predicado (`is_*`, `has_*`, `can_*`).
- Comentários longos explicando *o que* código confuso faz (simplifique/renomeie o código; reserve comentários para o *porquê*).
- Literais mágicos opacos sem constante nomeada (mas mantenha literais locais óbvios inline).
- Código morto, wrappers *pass-through* sem ganho real, ou duplicação de regra de domínio.

## Processo
1. **Entender e garantir rede de segurança:** responsabilidade, quem chama, edge cases e testes existentes. Se o trecho não tiver cobertura de teste, crie primeiro um teste de caracterização/regressão (ou pare e avise) antes de refatorar.
2. **Aplicar incrementalmente:** uma simplificação por vez → rodar testes focados → manter apenas se comportamento e legibilidade melhoraram. Se quebrar testes inesperadamente, reverta em vez de remendar.
3. **Respeitar idiomas e não sobre-simplificar:** prefira funções simples e fluxo explícito a macros/metaprogramação mágica; não remova nomes com significado semântico nem abstrações que sustentam testabilidade real.
4. **Verificar (Fresh Evidence):** rode testes + lint/build na árvore final; todos os testes existentes devem passar **sem modificação**.

## Saída
Resuma em poucas linhas: o que foi simplificado, por que ficou mais claro, e o resultado real dos testes/lint rodados.
