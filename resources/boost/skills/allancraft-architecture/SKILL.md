---
name: allancraft-architecture
description: Orienta decisões de arquitetura de código, responsabilidades, módulos, contratos, abstrações e organização de projetos. Use para planejar funcionalidades, definir estruturas ou refatorar código com impacto arquitetural.
---

# Arquitetura de código

## Preferências do Allan

- Adote uma arquitetura pragmática. Comece pela estrutura nativa do framework e evolua a organização à medida que o domínio e os requisitos exigirem.
- Prefira a solução mais simples que atenda ao comportamento esperado. Introduza camadas, padrões e dependências quando resolverem uma necessidade concreta de manutenção, domínio, integração ou testabilidade.
- Agrupe código e dados que tenham responsabilidades relacionadas. Respeite a organização da stack e mantenha cada decisão sob responsabilidade de um único módulo.
- Mantenha o fluxo de execução legível. Extraia funções, classes e componentes quando melhorarem a coesão ou reduzirem a complexidade compreendida pelos consumidores.
- Reutilize lógica quando houver uma responsabilidade compartilhada. Diferenças legítimas entre funcionalidades podem justificar implementações separadas.
- Defina contratos explícitos entre módulos, com tipos e estruturas de dados adequados à linguagem. Valide dados externos na fronteira que os recebe.
- Aplique SOLID, Domain-Driven Design, Clean Architecture e outros padrões conforme a complexidade do projeto. A escolha deve resolver um problema identificável no código ou no domínio.

## Decisões de arquitetura

Antes de alterações estruturais ou que atravessem vários módulos:

1. Identifique as responsabilidades, os dados e seus consumidores.
2. Compare alternativas quando a escolha puder alterar substancialmente a arquitetura. Considere acoplamento, coesão, facilidade de leitura, testabilidade e custo de mudança.
3. Escolha a abordagem compatível com as preferências acima e explique as decisões que afetarão o projeto.

## Referências complementares

- Consulte `architect` do pstack para decisões entre módulos, assinaturas e estruturas de dados. Quando o recurso de debate sugerido por essa skill estiver indisponível, compare as alternativas no contexto atual.
- Consulte `codebase-design` de Matt Pocock para avaliar interfaces, responsabilidades e módulos que encapsulem a própria complexidade. Preserve o vocabulário adotado pelo projeto.

Leia as referências relevantes quando houver necessidade arquitetural. Aplique as preferências deste arquivo ao selecionar as recomendações externas.
