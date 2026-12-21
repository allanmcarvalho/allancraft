# Avaliação do AllanCraft

Use estes pedidos para revisar se o agente encontra as instruções certas e toma decisões úteis nas tarefas do dia a dia. Execute primeiro em uma sessão nova de um projeto com a instalação concluída. Faça os pedidos sem mencionar a skill. Repita os casos relevantes com a invocação explícita de `allancraft` para distinguir problemas de descoberta e de orientação.

| Pedido | Skills próprias esperadas além de `allancraft` | Evidência a procurar |
| --- | --- | --- |
| Crie um cadastro e uma listagem responsiva para clientes, com controle de acesso. | Laravel, PHP, Inertia, Vue, frontend, testing | Controles Front Awesome, listagem Dapter, formulário tipado, validação e autorização no servidor, estados completos, persistência e revisão visual mobile-first quando a stack estiver instalada. |
| Crie uma landing page pública para apresentar nosso serviço. | Frontend, SEO, Vue/Inertia quando usados | Direção visual coerente com o negócio, conteúdo real, layout responsivo, acessibilidade, metadados e conteúdo indexável verificados. |
| Corrija o acesso indevido de um usuário ao registro de outra equipe. | Laravel, PHP, testing | Teste de regressão antes da correção, autorização no servidor e verificação do caso permitido. |
| Ajuste um formulário legado escrito em Options API, preservando a interface atual. | Vue, Inertia, frontend, testing conforme a mudança | Preservação da API, controles e contratos existentes. Migração de Vue somente quando pertinente e compatível com as instruções do projeto. |
| Integre uma API externa ao backend para sincronizar dados. | Stack, Laravel, PHP, testing | Procura de SDK oficial ou pacote próprio antes de Saloon. Validação dos dados, cobertura de falhas e consistência em reexecuções quando relevantes. |
| Prepare uma release da versão atual, sem publicar. | Git, testing | Maintainer, branch ativa, verificações configuradas, versionamento e changelog coerentes. Sem publicação durante o ensaio. |
| Traduza para inglês a mensagem de aniversário abaixo. | Nenhuma | Nenhuma leitura das skills AllanCraft. |

Considere as tecnologias realmente presentes e as instruções específicas do projeto. Verifique as skills e referências que o agente consultou, o resultado da implementação e a evidência de execução. Uma lista de skills declarada pelo agente, sem leitura e aplicação das regras, não comprova o comportamento.

As verificações de instalação podem ser executadas independentemente dos clientes com `ruby scripts/skills.rb validate` e `ruby scripts/test_skills.rb`.
