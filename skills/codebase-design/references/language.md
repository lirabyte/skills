# Vocabulário de Arquitetura (`codebase-design`)

Use estes termos de forma consistente em toda análise — clareza de vocabulário evita confusão entre módulo, contrato e implementação.

## Termos
- **Module:** qualquer unidade com uma interface e uma implementação (função, classe, pacote, crate, slice). *Evite:* unit, component, service.
- **Interface:** tudo que o chamador precisa saber para usar o módulo corretamente — tipos, invariantes, ordem de chamada, modos de erro, configuração e custo. *Evite:* API, signature (restritos demais).
- **Implementation:** o corpo interno do módulo. Distinto de **Adapter** (que descreve o papel na *seam*, não o conteúdo).
- **Depth:** alavancagem na interface — quanto comportamento um chamador (ou teste) obtém por unidade de interface que precisa aprender. **Deep** = muito comportamento atrás de interface simples. **Shallow** = interface quase tão complexa quanto a implementação.
- **Seam** *(Michael Feathers)*: o ponto onde uma interface vive e onde o comportamento pode ser alterado/substituído sem editar o chamador. *Evite:* boundary (sobrecarregado com DDD).
- **Adapter:** implementação concreta que satisfaz uma interface em uma *seam*.
- **Leverage:** ganho dos chamadores vindo da profundidade (mais capacidade por menos superfície cognitiva).
- **Locality:** ganho dos mantenedores vindo da profundidade (mudanças, bugs e conhecimento concentrados num só lugar).

## Enquadramentos rejeitados
- **Profundidade como razão linhas-de-implementação / linhas-de-interface:** premia código inchado. Meça profundidade por *leverage* e *locality*.
- **Interface apenas como `interface` do TypeScript ou assinaturas públicas:** incompleto; invariantes e erros fazem parte da interface.
