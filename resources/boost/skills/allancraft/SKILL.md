---
name: allancraft
description: Aplica as práticas de desenvolvimento web AllanCraft ao planejar, implementar, corrigir, revisar ou verificar mudanças em um projeto de software. Seleciona as skills especializadas conforme a stack e a tarefa.
---

# AllanCraft

## Fluxo

1. Leia as instruções do projeto e identifique a stack pelas dependências instaladas e pelo código existente.
2. Confirme o resultado esperado. Se a mudança alterar contratos ou dados persistidos, identifique os consumidores e os estados afetados antes de implementar.
3. Carregue as skills especializadas que correspondam à tarefa.
4. Preserve a arquitetura e os contratos existentes. Aplique as preferências registradas ao código novo e alterado, dentro do escopo solicitado.
5. Execute as verificações relevantes e informe os resultados observados.

## Preferências de desenvolvimento

- Siga as instruções da tarefa e os contratos do projeto. Para decisões em aberto, aplique as preferências do Allan registradas nesta skill e nas skills próprias por área. Use as convenções existentes do projeto para preencher as lacunas.
- Quando uma recomendação de terceiros divergir de uma preferência registrada, adote a preferência do Allan se ela for compatível com a stack, o pedido e os requisitos de funcionamento do projeto.
- Diferencie regras obrigatórias de preferências que admitem exceções. Quando uma exceção for necessária, explique o motivo.
- Quando Allan pedir para incorporar uma preferência, registre-a na fonte versionada do AllanCraft, no setor responsável. Caso a fonte esteja indisponível, apresente a regra proposta e o arquivo de destino para incorporação posterior. Preserve as preferências específicas de apenas um projeto nas instruções desse projeto.

## Skills por área

| Tarefa | Skill |
| --- | --- |
| Arquitetura, contratos, abstrações e estrutura do código | `allancraft-architecture` |
| Interfaces, design, HTML, CSS e acessibilidade | `allancraft-frontend` |
| Backend PHP com Laravel | `allancraft-laravel` |
| Páginas, navegação e formulários Inertia | `allancraft-inertia` |
| Componentes, estado e reatividade Vue | `allancraft-vue` |
| Testes e verificação de comportamento | `allancraft-testing` |
| Repositórios, configuração e fluxo Git | `allancraft-git` |

Localize cada skill selecionada no inventário do agente ou na pasta de skills ao lado desta. Leia seu `SKILL.md`. Combine as áreas quando a tarefa atravessar suas responsabilidades, como Laravel, Inertia e Vue em um formulário completo. Caso uma skill opcional esteja indisponível, use as convenções do projeto e a documentação da versão instalada.
