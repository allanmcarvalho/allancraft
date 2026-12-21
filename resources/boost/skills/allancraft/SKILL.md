---
name: allancraft
description: Padrão de desenvolvimento web do Allan. Use em tarefas de código, Laravel, PHP, Vue, Inertia, UI, UX, APIs, banco, testes, arquitetura, Git, releases e configuração de projetos. Seleciona somente as skills pertinentes.
---

# AllanCraft

## Fluxo

1. Leia as instruções do projeto e identifique a stack pelas dependências instaladas e pelo código existente. Em Laravel com Boost, consulte também as instruções e skills oficiais das versões instaladas.
2. Identifique o resultado esperado para o usuário ou consumidor e o fluxo de ponta a ponta. Se a mudança alterar contratos ou dados persistidos, identifique os consumidores e os estados afetados antes de implementar.
3. Carregue as skills especializadas que correspondam à tarefa. Consulte `allancraft-testing` antes de implementar uma funcionalidade, alterar comportamento ou corrigir um bug.
4. Preserve a arquitetura e os contratos existentes. Aplique as preferências registradas ao código novo e alterado, dentro do escopo solicitado.
5. Execute as verificações relevantes e informe os resultados observados.

## Preferências de desenvolvimento

- Siga as instruções da tarefa e os contratos do projeto. Para decisões em aberto, aplique as preferências do Allan registradas nesta skill e nas skills próprias por área. Use as convenções existentes do projeto para preencher as lacunas.
- Quando uma recomendação de terceiros divergir de uma preferência registrada, adote a preferência do Allan se ela for compatível com a stack, o pedido e os requisitos de funcionamento do projeto.
- Diferencie regras obrigatórias de preferências que admitem exceções. Quando uma exceção for necessária, explique o motivo.
- Antes de criar uma solução própria, confirme se o framework, a stack preferida ou um pacote existente já resolve a necessidade. Consulte `allancraft-stack` para escolher ferramentas e dependências. Escreva documentação técnica e mensagens de commit em inglês.
- Quando Allan pedir para incorporar uma preferência, registre-a na fonte versionada do AllanCraft, no setor responsável. Caso a fonte esteja indisponível, apresente a regra proposta e o arquivo de destino para incorporação posterior. Preserve as preferências específicas de apenas um projeto nas instruções desse projeto.

## Skills por área

| Tarefa | Skill |
| --- | --- |
| Arquitetura, contratos, abstrações e estrutura do código | `allancraft-architecture` |
| Escolha de ferramentas, pacotes, integrações externas, ambiente, configuração e deploy | `allancraft-stack` |
| Interfaces, design, HTML, CSS e acessibilidade | `allancraft-frontend` |
| SEO técnico, indexação, metadados e compartilhamento de páginas | `allancraft-seo` |
| PHP, tipagem, sintaxe e qualidade da linguagem | `allancraft-php` |
| Backend PHP com Laravel, rotas, CRUD, Actions, API, autorização, filas | `allancraft-laravel` e `allancraft-php` |
| Páginas, navegação e formulários Inertia | `allancraft-inertia` |
| Componentes, estado e reatividade Vue | `allancraft-vue` |
| Utilitários reativos Vue e APIs do navegador | `allancraft-vueuse` |
| PostgreSQL, schemas, queries, índices e migrações | `allancraft-postgresql` |
| Testes e verificação de comportamento | `allancraft-testing` |
| Repositórios, configuração, branches, commits, CI, versionamento e releases | `allancraft-git` |

Localize cada skill selecionada no inventário do agente ou na pasta de skills ao lado desta. Leia seu `SKILL.md` antes das decisões da área correspondente. Para skills externas distribuídas pelo AllanCraft, prefira a cópia que acompanha esta instalação; quando houver links simbólicos ou colisões de nome, resolva o caminho real deste `SKILL.md` e procure as skills irmãs nessa origem.

Combine as áreas conforme o fluxo concreto:

- Cadastro ou listagem em Laravel/Inertia/Vue: `allancraft-laravel`, `allancraft-php`, `allancraft-inertia`, `allancraft-vue`, `allancraft-frontend` e `allancraft-testing`; consulte `allancraft-stack` se escolher pacotes.
- Tela pública: `allancraft-frontend`, `allancraft-seo` e as skills do framework utilizado.
- Correção de autorização ou persistência: `allancraft-laravel`, `allancraft-php` e `allancraft-testing`; inclua `allancraft-postgresql` se a questão envolver o banco.
- Integração de API externa: `allancraft-stack`, `allancraft-laravel`, `allancraft-php` e `allancraft-testing` quando o backend for Laravel.
- Preparação de commit, CI ou release: `allancraft-git` e `allancraft-testing` para as verificações pertinentes.

Use as regras do projeto e a documentação da versão instalada se alguma referência opcional estiver indisponível. Carregue as referências adicionais na medida em que a tarefa avance.
