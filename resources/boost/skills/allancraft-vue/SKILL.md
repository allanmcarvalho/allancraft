---
name: allancraft-vue
description: Desenvolve e mantém componentes Vue.js, Options API, Composition API, migrações, composables, estado reativo e TypeScript.
---

# Vue.js

- Confirme a versão do Vue, o estilo de componentes e o uso de TypeScript no projeto. Use Composition API com `<script setup lang="ts">` em projetos novos e arquivos novos, salvo convenção específica do projeto. Preserve a API dos componentes Options existentes até uma migração planejada.
- Consulte `allancraft-frontend` ao criar ou mudar componentes visíveis e `allancraft-testing` antes de alterar comportamentos.
- Prefira a organização de frontend do starter kit atual de Laravel/Inertia/Vue: pastas em minúsculas (`kebab-case` em nomes compostos), componentes Vue em `PascalCase`, alias `@/`, `components/`, `composables/`, `layouts/`, `lib/`, `pages/` e `types/`. Organize tipos compartilhados pelo domínio.
- Para Vue 3, carregue a skill externa `vue-best-practices`, disponível pelo AllanCraft a partir do projeto `vuejs-ai/skills`. Leia o `SKILL.md` e as referências solicitadas por ele. Se houver Options API, consulte também `vue-options-api-best-practices`.
- Antes de criar utilidades reativas ou abstrair uma API do navegador, carregue `allancraft-vueuse`.

## TypeScript

- Use TypeScript em modo estrito. Tipifique props, emits, estados, formulários, parâmetros e retornos de composables conforme o contrato real. Aproveite a inferência quando ela produzir tipos precisos.
- Reutilize tipos compartilhados em `resources/js/types`, organizados por domínio e reexportados por `types/index.ts`. Mantenha tipos exclusivos de um componente ou composable próximos de seu uso.
- Receba dados externos com os tipos reais disponíveis. Quando a forma do dado for desconhecida, use `unknown` e faça o refinamento necessário antes de acessar seus campos. Evite `any`, casts, assertions não justificadas e supressões do typecheck que mascarem incompatibilidades.
- Preserve `snake_case` nos campos do contrato de dados recebido do Laravel. Use `camelCase` para variáveis, funções e propriedades internas do código TypeScript, sem converter desnecessariamente os contratos de transporte.

## Estado e componentes

- Mantenha o estado junto de quem é responsável por ele. Use estado local, `computed` e composables Vue/VueUse como padrão. Introduza Pinia quando existir uma necessidade concreta de estado global que os mecanismos existentes não resolvam.
- Extraia componentes e composables quando reduzirem responsabilidades ou tornarem o comportamento mais fácil de verificar. Evite replicar estado compartilhado e duplicar dados derivados.
- Use os mecanismos de preferências, localização e aparência do Front Awesome descritos em `allancraft-frontend`. Reutilize o estado que o pacote disponibiliza e seus componentes e formatadores.
- Verifique o comportamento e execute o typecheck e os testes disponíveis no projeto pelo fluxo de qualidade configurado.
