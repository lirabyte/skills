---
name: article-finish
description: Final readability, structure, numbers, and voice-ban pass for technical articles and essays (PT-BR or EN). Run AFTER fact-check and humanizer on a finished draft before human review and publishing ("finaliza o artigo", "acabamento do texto", "article-finish", "passa o pente-fino final").
---

# Article Finish

Acabamento final de legibilidade, ritmo e disciplina de voz. É o último passo antes da revisão humana no pipeline de escrita:

`Draft` → `fact-check` → `humanizer` → **`article-finish`** → **Human Gate** (só depois traduzir / commitar / publicar).

Execute como um passo explícito sobre o texto pronto — conte frases e rode `grep`, nunca confie em "ter lembrado das regras enquanto escrevia".

## Passo 1 — Estrutura e ritmo
- **Teto de parágrafo: 4 frases.** Conte as frases de cada parágrafo de prosa (ignore tabelas, listas, blockquotes e títulos) e quebre qualquer um com 5+ frases. Alterne parágrafos curtos e médios.
- **Enumeração vira lista:** parágrafo listando 4+ itens paralelos vira lista com 1 frase curta de introdução.
- **Blockquotes (`>`) para conclusões:** destaque o TL;DR, avisos ou a conclusão principal de seções longas (quebre blocos de 6–8 parágrafos seguidos sem respiro visual).
- **Subseções `###`:** divida qualquer seção `##` com mais de 6–8 parágrafos. Use *sentence case* nos títulos (não *Title Case*).
- **Fluxo por seção:** ponto principal primeiro → evidência → o que muda para o leitor.

## Passo 2 — Ênfase e números
- **Itálico** para títulos de obras citadas e termos curtos usados como conceito.
- **Negrito** moderado para nomes/termos-chave na primeira menção e para o número central de uma tabela — nunca frase inteira nem rótulo de todo bullet.
- **Números arredondados na prosa:** *"quase 100"* vence *"99,876"*; *"mais de 200"* vence *"211,59"*. Deixe a precisão exata para tabelas, specs e código.
- **Razões acima de pares crus:** *"o dobro da velocidade"* vence *"A levou 10 ms e B levou 20 ms"*.
- **PT-BR:** vírgula decimal e ponto de milhar (`1.349 ms`, `R$ 5,22`). Mantenha todos os links de fonte inline.

## Passo 3 — Guardrails de voz (`grep` + leitura)
Rode no arquivo e corrija cada ocorrência indevida:

```sh
grep -n "—\|–\|“\|”\|‘\|’" FILE
grep -n -i "não é [^.]*, é \|, e não \|, nunca " FILE
grep -n -i "pra ser honest\|sincer\|franco\|vou ser direto\|preciso ser direto\|sem rodeios\|verdade seja dita\|devo admitir\|honest[ao]\|honestidade" FILE
grep -n -i "refetchável\|deletável\|fetchável" FILE
```

Na leitura manual, elimine também:
- Variações de *"não é X, é Y"* reescritas com outras palavras (afirme direto).
- *Asides* de processo (*"o modelo insistiu nisso"*, *"como vimos acima"*).
- Anglicismos inventados em português (prefira português natural).
- Repetição do mesmo anglicismo 3+ vezes em parágrafos próximos.

## Passo 4 — Human Gate
Entregue um resumo de 2–3 linhas (quantos parágrafos quebrados, listas/blockquotes criados, números arredondados e correções de voz) e **pare para aprovação do autor** antes de qualquer tradução, commit ou publicação.
