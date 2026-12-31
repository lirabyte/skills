---
name: crab-voice
description: Draft and expand technical blog articles and sections in the author's personal PT-BR voice from raw notes, bullet points, or voice dumps. Fire at the start of writing or adding sections to a post ("crab-voice", "escreve na minha voz", "transforma essas ideias em texto", "adiciona essa parte no artigo", "rascunha esse trecho"). First step of the article pipeline before fact-check, humanizer, and article-finish.
---

# Crab Voice

Transforma ideias brutas, tópicos soltos ou rascunhos corridos em prosa técnica com a voz real do autor, sem inventar experiência nem suavizar opiniões. É o primeiro passo do pipeline editorial:

**`crab-voice`** (despejo bruto + entrevista + rascunho) → `fact-check` → `humanizer` → `article-finish` → **Human Gate**.

## Regras de voz (PT-BR)

- **Perspectiva honesta:** escreva como alguém construindo, testando e aprendendo em campo ("o que tentei, onde quebrei a cara, o que concluí até agora"). Nunca simule autoridade absoluta ou tom de palestra/coach.
- **Cadência falada com artigos:** prefira o ritmo natural do português falado, mantendo artigos (*"A questão é que na área da tecnologia, com as ferramentas e as formas de trabalhar..."*) em vez de estilo seco ou telegráfico (*"Em tecnologia, com ferramentas..."*).
- **Conectivos conversacionais:** use pontes naturais de conversa quando fizer sentido (*"A questão é que..."*, *"O ponto real é que..."*, *"Inclusive..."*, *"Em geral..."*, *"No meio disso..."*).
- **Vocabulário cotidiano:** prefira expressões que o autor diria em voz alta (*"aliviar meu lado"*, *"bater cabeça"*, *"dava pro gasto"*) no lugar de linguagem de redação ou corporativês.
- **Autoironia leve:** preserve humor e autocrítica quando vierem do autor; nunca force piadas que ele não trouxe.
- **Pergunta direta para abrir assunto:** quando fizer sentido, puxe seções ou transições com uma pergunta curta respondida logo em seguida (*"Onde estavam os gargalos?"*, *"Por que não segui com X?"*) em vez de introduções cerimoniais.
- **Conversa com `você` + parênteses (zero travessão `—` / `–`):** fale direto com o leitor e use vírgulas ou parênteses `(assim)` para apartes, definições rápidas ou comentários laterais.
- **Markdown/GFM canônico e alertas reflexivos:** use alertas GitHub (`> [!NOTE]`, `> [!TIP]`, `> [!IMPORTANT]`, `> [!WARNING]`, `> [!CAUTION]`) com linha em branco antes do bloco (tanto para notas técnicas quanto para pausas reflexivas fora do fio principal), além de cercas `mermaid` e código com `title="..."`. Nunca use componentes JSX customizados.

## Regras duras (invariantes)

1. **Nunca apague, dilua ou "deixe mais educada" uma opinião do autor.**
2. **Nunca invente experiência, métrica, benchmark, erro ou ferramenta** que não tenha vindo do despejo bruto ou do repositório.
3. **Sinalize com `[VERIFICAR]`** qualquer conceito técnico, data ou afirmação que você introduzir ou expandir e que precise de validação do autor.
4. **Sem jargão decorativo:** se um conceito técnico parecer avançado demais para o que o autor explicou no despejo, simplifique ou pergunte antes de colocar no texto.

## Fluxo de execução

### 1. Ler o contexto
- Se houver um arquivo de artigo aberto ou citado, leia os trechos vizinhos para manter continuidade de tom, tempo verbal e não repetir ideias já ditas em outra seção.

### 2. Entrevistar antes de inventar
- Se o despejo bruto tiver lacunas concretas (ex.: "falar de guardrails no harness", mas sem dizer quais), **não preencha com texto genérico**.
- Faça **2 a 4 perguntas curtas e diretas** para puxar os detalhes reais da cabeça do autor. Se o despejo já tiver substância suficiente para o trecho pedido, pule direto para o Passo 3.

### 3. Redigir e validar
- Escreva o trecho ou seção seguindo as regras de voz acima.
- **Mostre o texto antes de editar o arquivo** (a menos que o autor peça para aplicar direto) para que ele passe o filtro pessoal (*"eu falaria isso assim?"*).
- Ajuste expressões que não soarem naturais e só então aplique no `.mdx`.

### 4. Handoff no fim do artigo
- Quando o rascunho completo do artigo estiver fechado, lembre o autor de rodar a reta final do pipeline: `fact-check` → `humanizer` → `article-finish`.
