---
name: allancraft-stack
description: Escolhe e aplica a stack tecnológica preferida do Allan. Use ao iniciar ou migrar projetos, escolher dependências, configurar ambiente, integração, ferramentas de qualidade ou infraestrutura Laravel e Vue.
---

# Stack de ferramentas

## Seleção de ferramentas

1. Identifique as versões e os pacotes realmente instalados, os scripts e os recursos do projeto. Consulte a documentação da versão utilizada.
2. Antes de implementar um recurso, confira se o framework, a stack escolhida ou um pacote existente já oferece a funcionalidade. Reaproveite a API ou o componente pronto quando atender ao caso.
3. Use as skills oficiais dos pacotes instalados, inclusive as que o Laravel Boost fornece. Quando uma skill estiver ausente da lista do agente, procure o `SKILL.md` no pacote e leia suas referências a partir dele. Consulte o [catálogo por finalidade](references/packages.md).
4. Aplique as opções preferidas abaixo ao criar projetos, introduzir novas capacidades ou realizar migrações autorizadas. Preserve os contratos e a infraestrutura dos projetos existentes durante alterações comuns.

## Runtime e ferramentas de desenvolvimento

| Finalidade | Preferência |
| --- | --- |
| PHP | 8.5; preferir 8.6 quando disponível e compatível com o projeto |
| Laravel | 13; adotar 14 quando lançado e compatível com a stack |
| Node.js | 26 |
| Dependências | Composer no PHP e npm no frontend, com os lockfiles correspondentes |
| Ambiente local | Flock, sucessor do Herd nos projetos do Allan |
| Toolchain frontend | Vite+ com Oxc (Oxlint e Oxfmt), TypeScript e Vitest |
| Qualidade, testes, CI, Git, releases e deploy | Artisan Toolbox Maintainer, que integra Pint, Larastan, Rector, Vite+, Vitest, Pest, GitHub Actions e Deployer |

## Aplicação

- Backend Laravel baseado nas funcionalidades nativas e na stack de pacotes do [catálogo](references/packages.md).
- Frontend Vue e Inertia com TypeScript, Tailwind CSS, Web Awesome, Front Awesome e Font Awesome; consulte `allancraft-vue` para Composition API e convenções de componentes e `allancraft-inertia`, `allancraft-frontend` e `allancraft-vueuse` para a implementação.
- PostgreSQL como banco padrão de novos projetos e migrações de banco; consulte `allancraft-postgresql`.
- Para configuração de serviços, ambiente e deploy, leia [Infraestrutura e operação](references/operations.md).
- Escreva documentação técnica de projeto, changelogs e mensagens de commit em inglês.
