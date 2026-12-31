---
name: tdd
description: Pragmatic AI-TDD and verification planning (Red -> Green -> Simplify). Fire when implementing a feature, fixing a bug, adding regression tests, or planning how to verify a non-trivial behavior change ("tdd", "faz com testes primeiro", "teste de regressão", "como verificar isso", "red green refactor"). Skip for throwaway spikes.
---

# TDD & Verification (AI-TDD)

Use testes como **oráculo determinístico** antes do código. Com agentes, TDD evita *testes vacuous* (que apenas espelham uma implementação já escrita) e fecha o loop de verificação com evidência real.

## Calibração
- **Spike / protótipo descartável:** pule esta skill.
- **Bug fix:** reproduza o defeito primeiro com um teste que **falha sem o fix** e **passa com ele** — e verifique call sites irmãos (*fix the class, not the instance*).
- **Feature ou mudança de comportamento:** siga o ciclo completo **Evidence Path → Red → Green → Simplify**.

## 1. Evidence Path (antes de escrever teste)
Defina em 3 linhas:
- **Afirmação:** qual comportamento exato precisa se tornar verdadeiro?
- **Maior risco de falha:** qual edge case, fronteira ou invariante mais dói se quebrar?
- **Superfície de teste:** teste pela **interface pública (seam)**, nunca por detalhes privados internos. Use a suíte já existente no projeto — não adicione frameworks novos sem pedir.

## 2. Red real (só os testes primeiro)
1. Escreva os testes cobrindo caminho principal, edge cases e caminhos de erro.
2. Rode a suíte focada e **confirme que os testes falham pelo motivo certo** (comportamento ausente ou bug reproduzido — nunca por erro de sintaxe, import ou ambiente).
3. Evite testes frágeis: sem `sleep`, dependência de relógio/rede, estado global compartilhado ou ordem aleatória.

## 3. Green focado (código mínimo)
1. Implemente o código mínimo e limpo para fazer os testes passarem.
2. **Regra anti-trapaça:** **nunca** enfraqueça, comente ou apague asserts para ficar verde, e nunca mocke o próprio comportamento sob teste.
3. **3-Fix Breaker:** se 3 tentativas falharem no mesmo teste ou erro, **pare**. Reexamine a premissa, o contrato ou o design antes de tentar a 4ª vez.

## 4. Refactor (`simplify`) e Fresh Evidence
1. Com os testes verdes travando o comportamento, acione a skill `simplify` (via Skill tool) se a implementação ficou pesada ou verbosa.
2. Rode testes + lint/build na árvore final (**Fresh Evidence**): todos os testes existentes e novos devem passar **sem modificação** após o refactor.

## Saída
Informe de forma objetiva:
- O teste que falhou no **Red** (e o motivo observado).
- O comando e resultado real do **Green** (+ lint/build).
- Quaisquer casos ou ambientes que ficaram fora do alcance da verificação local.
