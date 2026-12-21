# Catálogo de ferramentas e fontes

Consulte as skills dos pacotes instalados antes de desenvolver uma integração. Para as dependências PHP, use as skills publicadas pelo Laravel Boost ou os recursos do pacote em `vendor/<vendor>/<package>/resources/boost/skills/`. Pacotes JavaScript podem distribuir documentação e skills em `node_modules`. Consulte a documentação oficial quando a skill estiver indisponível ou quando precisar verificar uma API específica.

## Artisan Toolbox

| Necessidade | Pacote escolhido | Skill do pacote e uso |
| --- | --- | --- |
| Qualidade, testes, CI, commits, changelog, releases e deploy | `artisan-toolbox/maintainer` | `maintainer-development`. Use os fluxos e a configuração do Maintainer para orquestrar ferramentas, GitHub Actions, versionamento e Deployer. Consulte `config/maintainer.php` e a configuração existente antes de alterar o processo. |
| Componentes Vue e adaptadores, formulários, branding e temas | `artisan-toolbox/front-awesome` | `front-awesome-development`. Use seus wrappers para Web Awesome, a integração de Tailwind e branding, os adaptadores de Dapter, Permit e QZ Tray e outros componentes disponíveis. |
| Listagens, tabelas e dados paginados | `artisan-toolbox/dapter` | `dapter-development`. Use as fontes de dados do Dapter e os adaptadores visuais do Front Awesome. |
| Arquivos e uploads | `artisan-toolbox/filoquent` | `filoquent-development`. Use os atributos de arquivo, middleware de upload e ciclo de vida gerido pelo pacote quando adequados. |
| Comunicação síncrona ou assíncrona com o frontend | `artisan-toolbox/mosaicast` | `mosaicast-development`. Consulte a entrega de eventos por props do Inertia ou broadcasting de sessão privada e escolha a modalidade conforme a tarefa. |
| ACL | `artisan-toolbox/permit` | `permit-development`. Centralize as permissões e use os recursos servidor/frontend do pacote, incluindo o painel de gerenciamento quando necessário. |
| Impressoras locais | `artisan-toolbox/qztray` (QzTrayConnector) | `qztray-development`. Use a integração com QZ Tray e componentes Front Awesome para impressão local e previews quando aplicáveis. |

Referências: as skills acima são fornecidas pelos próprios pacotes e podem ser consultadas pelo Laravel Boost. A documentação do ecossistema fica em [Artisan Toolbox](https://atb.dev.br/).

## Laravel e PHP

| Necessidade | Pacote ou biblioteca | Fonte e escolha |
| --- | --- | --- |
| Integrações com APIs externas sem SDK oficial ou pacote próprio adequado | `saloonphp/saloon`, `saloonphp/laravel-plugin` | Skill `saloon-development`; agrupe connectors e requests por integração. [Documentação](https://docs.saloon.dev/) |
| Metadados, SEO, favicon, título, Open Graph e X/Twitter cards | `laravel/head` | Use o mecanismo de metadados do Head, inclusive defaults compartilhados e metadados de página. [Documentação](https://laravel.com/docs/head) |
| Visualização de logs | `opcodesio/log-viewer` | Use Log Viewer e configure sua autorização conforme os acessos do projeto. [Documentação](https://log-viewer.opcodes.io/) |
| Autenticação interativa e proteção da conta | `laravel/fortify` | Skill `fortify-development`. Use os fluxos de autenticação estabelecidos pelo Fortify. [Documentação](https://laravel.com/docs/fortify) |
| APIs autenticadas | `laravel/sanctum` | Use Sanctum, escolhendo autenticação stateful ou tokens conforme os clientes. [Documentação](https://laravel.com/docs/sanctum) |
| Filas Redis | `laravel/horizon` | Skill `configuring-horizon`. Configure os supervisores, filas e políticas de execução conforme o projeto. [Documentação](https://laravel.com/docs/horizon) |
| Comandos CLI interativos | `laravel/prompts` | Use Laravel Prompts para perguntas, confirmações, selects, multiselects e mensagens claras; preserve opções e funcionamento não interativo para CI. Reserve `$this->components` principalmente para `twoColumns`. [Documentação](https://laravel.com/docs/prompts) |
| Broadcast/WebSocket | `laravel/reverb` e Laravel Echo | Skills `echo-development` e `echo-vue-development` quando disponíveis. Use canais, autorização e hooks compatíveis com a arquitetura do projeto. [Documentação](https://laravel.com/docs/broadcasting) · [Reverb](https://laravel.com/docs/reverb) |
| Rotas nomeadas no frontend | `tightenco/ziggy` e `ziggy-js` | Use Ziggy para resolver URLs a partir dos nomes de rotas Laravel; utilize sua integração TypeScript e Vue. [Documentação](https://github.com/tighten/ziggy) |
| PDFs | `spatie/laravel-pdf` com Chrome e `chrome-php/chrome` | Skill `laravel-pdf`. Prefira o driver Chrome do Laravel PDF quando compatível com o servidor; verifique a configuração do binário e os recursos efetivamente usados. [Documentação](https://github.com/spatie/laravel-pdf) |
| IA | `laravel/ai` | Skill `ai-sdk-development`. Use o Laravel AI SDK e OpenAI como provedor padrão quando a necessidade permitir. [Documentação](https://laravel.com/docs/ai-sdk) |
| Backup de banco | `spatie/laravel-backup` | Skill `laravel-backup` ou a documentação do pacote. Configure destino, agenda e retenção de acordo com o projeto e verifique a restauração. [Documentação](https://github.com/spatie/laravel-backup) |

Além dessas fontes, consulte `laravel-best-practices` e `testing-best-practices` do Boost, conforme o assunto.

## Frontend

| Necessidade | Escolha | Fonte |
| --- | --- | --- |
| Ponte entre Laravel e Vue | Inertia e `@inertiajs/vue3` | `inertia-vue-development` pelo Boost. [Documentação](https://inertiajs.com/) |
| Interface base | Web Awesome | Skills `webawesome` para API de componentes e `webawesome-design` para design. Elas vêm junto do pacote npm, inclusive Web Awesome Pro. Leia as versões instaladas em `node_modules/@web.awesome.me/webawesome-pro/dist/skills/` ou `node_modules/@awesome.me/webawesome/dist/skills/`. [Agent Skills](https://webawesome.com/docs/resources/agent-skills/) |
| Integração de componentes com Vue | Front Awesome | `front-awesome-development`, que também cobre a integração de temas, tokens e branding. Consulte Web Awesome para a API da biblioteca subjacente e Front Awesome para o wrapper Vue. |
| Estilos | Tailwind CSS | `tailwindcss-development` pelo Boost. Use o tema do projeto e suas integrações com Web Awesome. [Documentação](https://tailwindcss.com/docs) |
| Ícones | Font Awesome | Use a integração de ícones existente, especialmente Front Awesome. Consulte a skill oficial `font-awesome` para procurar ícones quando disponível. Escolha ícones coerentes com a ação ou o significado exibido. [Agent Tools](https://docs.fontawesome.com/web/use-with/ai-agent-tools/) |
| Fontes | `laravel-vite-plugin/fonts` | Configure as fontes no Vite por provedores online, como Google Fonts. O plugin resolve os arquivos e os inclui nos assets gerados. [Documentação](https://laravel.com/docs/vite#working-with-fonts) |
| Utilitários reativos | `@vueuse/core` e complementos pertinentes | A skill própria `allancraft-vueuse` integra a skill oficial importada `vueuse-functions`. [Documentação](https://vueuse.org/) |
| Build, lint, formatação e testes | Vite+, Oxc e Vitest | Use a configuração do projeto e os comandos geridos pelo Maintainer. Consulte `node_modules/vite-plus/AGENTS.md` e a documentação local em `node_modules/vite-plus/docs` quando presentes. [Vite+](https://viteplus.dev/guide/) · [Oxc](https://oxc.rs/docs/guide/usage/linter) |

PrimeVue fica reservado à manutenção do legado. Ao implementar uma interface, verifique primeiro se há um componente em Web Awesome e se o Front Awesome já oferece a integração desejada. Considere os demais pacotes do projeto antes de desenvolver um componente próprio.

## Disponibilidade e atualização das skills

- **Pacote instalado:** as skills Artisan Toolbox, Saloon, Laravel e Spatie listadas acima chegam com as versões dos pacotes ou pelo Laravel Boost. Use `php artisan boost:update` no projeto para sincronizá-las.
- **Web Awesome:** leia a skill diretamente do pacote npm para manter a documentação na mesma versão da biblioteca. Se o projeto optar por instalar cópias nos diretórios dos agentes, atualize-as após atualizar o pacote. Não copie as referências Pro para o repositório AllanCraft.
- **Importadas e versionadas pelo AllanCraft:** `vueuse-functions` e `supabase-postgres-best-practices`, além das dependências de arquitetura e PHP já registradas em `upstream/skills.yml`.
- **Skills oficiais sob demanda:** [Font Awesome `font-awesome`](https://github.com/FortAwesome/fontawesome-agent-tools), [Cloudflare skills](https://github.com/cloudflare/skills) e as skills `migrate-oxlint`/`migrate-oxfmt` do [Oxc](https://github.com/oxc-project/oxc). Consulte as fontes ou skills instaladas quando a tarefa envolver esses recursos. Priorize as convenções do AllanCraft e a integração já adotada pelo projeto. O repositório Font Awesome Agent Tools distribui a skill por seus instaladores oficiais; a licença de redistribuição do repositório não foi identificada, portanto consulte-a a partir dessa origem.
- **Documentação oficial e orientação própria:** Head, Prompts, Sanctum, Ziggy, Log Viewer, fontes do Vite, Vite+, Flock e ferramentas de operação. Use as referências indicadas nas tabelas anteriores e em [Infraestrutura e operação](operations.md).
