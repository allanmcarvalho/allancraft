---
name: allancraft-inertia
description: Trabalha com Inertia.js, páginas, listagens, CRUD, props, navegação, formulários, erros de validação e integração entre Laravel e o frontend.
---

# Inertia

## Setup e referências

- Identifique a versão do adaptador frontend e do servidor. Consulte `inertia-vue-development` do Laravel Boost para recursos da versão instalada, além de `allancraft-vue` e `allancraft-frontend`.
- Em projetos novos, use o plugin oficial `@inertiajs/vite`, a resolução automática de páginas e a configuração de layouts e plugins em `resources/js/app.ts`, com `layout` e `withApp` de `createInertiaApp` quando suportados pela versão.
- Configure Front Awesome, Ziggy, Permit e demais plugins nessa inicialização conforme os pacotes instalados. Para o sistema de preferências, siga `allancraft-frontend`.

## Navegação, formulários e dados

- Use `Link` e `router` do Inertia com as rotas nomeadas obtidas por Ziggy. Preserve estado, rolagem e histórico quando o comportamento da funcionalidade exigir.
- Use `useForm` tipado do Inertia para envio de formulários e validação do servidor, com os controles do Front Awesome e seus adaptadores disponíveis. Preserve estados de envio, erros e redirecionamentos.
- Para requisições JSON que não representam uma visita Inertia, prefira o `useHttp` tipado do Inertia 3. Utilize os mecanismos já disponíveis na versão instalada antes de introduzir outro cliente HTTP ou camada própria de requisições.
- Trate as props como contratos de dados tipados. Preserve os nomes do contrato Laravel, envie apenas os dados necessários à página e aplique a autorização no servidor.
- Utilize closures, props opcionais e deferred props quando o carregamento sob demanda ou a separação do custo inicial beneficiar o usuário. Use partial reloads para atualizar somente os dados que a tarefa exige na mesma página. Extraia objetos que implementem `ProvidesInertiaProperties` quando a montagem de props complexas justificar a responsabilidade separada.
- Use Dapter e a integração visual do Front Awesome para listagens e tabelas.
- Verifique o fluxo completo da ação ou formulário até o servidor e de volta à interface. Para operações de escrita, confira a persistência após recarregar, os erros recuperáveis e a possibilidade de corrigir e reenviar sem duplicar o efeito.

## Comunicação em tempo real

- Para eventos vindos do backend, consulte Mosaicast e use Laravel Reverb/Echo para broadcasting, seguindo as skills oficiais dos pacotes instalados.
- Centralize `configureEcho` em `resources/js/app.ts`. Nos componentes, use os hooks oficiais de `@laravel/echo-vue`, como `useEcho`, com payloads tipados e gerenciamento da assinatura pelo ciclo de vida do componente.
- Verifique a entrega do evento, a atualização de estado e os casos relevantes de reconexão ou erro.
