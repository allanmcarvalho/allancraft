<!-- MAINTAINER:README_HEAD:START -->
<div id="maintainer-title" align="center">
    <h1>AllanCraft</h1>
</div>

<p id="maintainer-badges" align="center">
<a href="https://github.com/allanmcarvalho/allancraft/releases"><img src="https://img.shields.io/badge/version-1.0.0-blue?style=flat-square" alt="version"></a>
<a href="https://www.php.net/"><img src="https://img.shields.io/badge/PHP-%5E8.5-777BB4?style=flat-square&amp;logo=php&amp;logoColor=white" alt="PHP"></a>
<a href="https://laravel.com/docs/boost"><img src="https://img.shields.io/badge/Laravel%20Boost-2.x-FF2D20?style=flat-square&amp;logo=laravel&amp;logoColor=white" alt="Laravel Boost"></a>
<a href="https://developers.openai.com/codex/skills/"><img src="https://img.shields.io/badge/Codex-compatible-111827?style=flat-square" alt="Codex"></a>
<a href="https://code.claude.com/docs/en/skills"><img src="https://img.shields.io/badge/Claude%20Code-compatible-D97757?style=flat-square" alt="Claude Code"></a>
<a href="https://github.com/allanmcarvalho/allancraft/actions/workflows/validate.yml?query=branch%3A1.x"><img src="https://img.shields.io/github/actions/workflow/status/allanmcarvalho/allancraft/validate.yml?branch=1.x&amp;label=Skills&amp;style=flat-square" alt="Skills validation"></a>
</p>

<p id="maintainer-description" align="center">
    Uma coleção modular de skills, boas práticas e fluxos de trabalho para desenvolvimento web com agentes de IA, compatível com Claude Code e Codex.
</p>
<!-- MAINTAINER:README_HEAD:END -->

## Instalação em projetos Laravel

O Laravel Boost pode importar as skills diretamente do GitHub ou descobri-las por meio do Composer. O Composer é recomendado porque distribui também a instrução de ativação automática e registra uma versão reproduzível do AllanCraft em seu `composer.lock`.

### Direto do GitHub

Com o Boost configurado e o repositório publicado, liste ou importe as skills.

```sh
php artisan boost:add-skill allanmcarvalho/allancraft/resources/boost/skills --list
php artisan boost:add-skill allanmcarvalho/allancraft/resources/boost/skills --all
```

O Boost baixa as skills para `.ai/skills/` e as sincroniza com os agentes configurados. Em repositórios privados, configure o acesso ao GitHub pelo mecanismo de autenticação do Boost (`boost.github.token` ou `services.github.token`).

O `boost:add-skill` importa as skills, mas não as guidelines do pacote. Copie o conteúdo de [resources/boost/guidelines/core.blade.php](resources/boost/guidelines/core.blade.php) para `.ai/guidelines/allancraft.md` da aplicação e execute `php artisan boost:update` com guidelines e skills habilitadas. Assim a instrução chega aos arquivos de contexto dos agentes e ativa o AllanCraft em tarefas pertinentes.

Para atualizar as cópias importadas, execute novamente `boost:add-skill` e confirme as substituições, ou use `--all --force` quando quiser substituir todas as skills desse catálogo. O `boost:update` sincroniza as cópias locais. Na versão 2.11.2, ele ainda não busca novas revisões dos repositórios remotos registrados pelo comando de importação. Veja [laravel/boost#701](https://github.com/laravel/boost/issues/701).

### Via Composer

Registre este repositório como uma origem Composer (enquanto o pacote ainda não estiver no Packagist) e instale como dependência de desenvolvimento.

```sh
composer config repositories.allancraft vcs https://github.com/allanmcarvalho/allancraft.git
composer require allanmcarvalho/allancraft:1.x-dev --dev
php artisan boost:install
```

Selecione o AllanCraft entre os pacotes disponibilizados pelo Boost, habilite a instalação de guidelines e skills e selecione Codex e Claude Code. Se o Boost já estiver configurado, execute `php artisan boost:update` e aceite a descoberta do novo pacote. Confira a seção `AllanCraft` nos arquivos de contexto gerados e `allancraft/SKILL.md` nas skills instaladas.

Ao migrar de importação GitHub para Composer, retire ou atualize apenas as antigas cópias do AllanCraft em `.ai/skills/` e a guideline personalizada adicionada na instalação direta do GitHub. Cópias locais têm precedência no Boost e podem esconder uma versão recebida via Composer.

Para atualizar um projeto Laravel:

```sh
composer update allanmcarvalho/allancraft
php artisan boost:update
```

É possível adicionar `@php artisan boost:update --ansi` aos scripts `post-update-cmd` do `composer.json` de cada aplicação. Edite essa configuração preservando os scripts existentes.

## Instalação direta (outros projetos)

Clone o repositório com seus submódulos em uma pasta permanente. Você precisa de Git e Ruby para instalar e validar as skills.

```sh
git clone --recurse-submodules https://github.com/allanmcarvalho/allancraft.git
cd allancraft
ruby scripts/skills.rb install
```

O instalador cria links individuais em `~/.agents/skills/` (Codex) e `~/.claude/skills/` (Claude Code). Os dois agentes leem os arquivos do mesmo clone. Também instala uma instrução curta de ativação em `~/.codex/AGENTS.md` (ou no diretório `CODEX_HOME`) e `~/.claude/CLAUDE.md`. Se houver `AGENTS.override.md` ativo, usa o arquivo de contexto efetivo do Codex. A instalação repetida atualiza somente o bloco gerenciado e mantém as instruções existentes.

Links já corretos são mantidos. Se você já usa skills externas distribuídas pelo AllanCraft, como as do pstack, execute `ruby scripts/skills.rb install --global --skip-existing-external` para preservar esses destinos e instalar as demais skills. O comando informa quais skills foram preservadas e onde estão as cópias versionadas. Colisões com skills próprias do AllanCraft continuam exigindo resolução antes da instalação.

Para instalar somente em um projeto, execute `ruby scripts/skills.rb install --project /caminho/do/projeto`. Esse modo usa as pastas `.agents/skills/` e `.claude/skills/` daquele projeto e configura `AGENTS.md` e `CLAUDE.md`, preservando as instruções existentes. Prefira a instalação pelo Boost em projetos Laravel para que o Boost gerencie as cópias locais. Evite manter simultaneamente a mesma skill em escopo global e no projeto quando quiser que a versão do projeto determine as instruções efetivas.

Abra uma nova sessão se as skills recém-instaladas não aparecerem.

## Uso

Com a instrução de ativação instalada, solicite o trabalho normalmente, por exemplo, “Crie um cadastro de clientes com listagem responsiva e controle de acesso”. Por padrão o agente deve carregar `allancraft` e as áreas necessárias, sem precisar citar a skill no pedido. O contexto do projeto continua prevalecendo e tarefas sem relação com desenvolvimento não precisam dessas regras.

Você também pode invocar a skill explicitamente:

- Codex: `$allancraft Implemente o cadastro de clientes.`
- Claude Code: `/allancraft Implemente o cadastro de clientes.`

Por depender da seleção do agente, teste a ativação em uma sessão nova sem mencionar a skill. Para uma instalação manual, use a [instrução de ativação](resources/boost/guidelines/core.blade.php) nos arquivos de contexto efetivos do Codex e Claude Code. Em projetos com `CLAUDE.md` importando `@AGENTS.md`, uma única cópia da instrução compartilhada é suficiente.

## Estrutura

| Skill | Responsabilidade |
| --- | --- |
| `allancraft` | Fluxo geral e seleção das skills pertinentes |
| `allancraft-architecture` | Arquitetura pragmática, responsabilidades, módulos e contratos |
| `allancraft-stack` | Seleção de ferramentas, pacotes, infraestrutura e fontes oficiais |
| `allancraft-frontend` | Direção visual, design profissional, mobile-first, acessibilidade, UX e validação no navegador |
| `allancraft-seo` | SEO técnico, metadados, renderização e indexação de páginas públicas |
| `allancraft-php` | Tipagem, recursos da linguagem PHP e qualidade do código |
| `allancraft-laravel` | Backend Laravel e PHP |
| `allancraft-inertia` | Integração entre backend e frontend com Inertia |
| `allancraft-vue` | Componentes, reatividade e estado Vue.js |
| `allancraft-vueuse` | Reutilização do catálogo VueUse e APIs do navegador |
| `allancraft-postgresql` | PostgreSQL, schemas, consultas, índices e migrações |
| `allancraft-testing` | Testes e verificação do comportamento |
| `allancraft-git` | Git, repositórios e configurações compartilhadas |

Cada skill própria tem um `SKILL.md` em `resources/boost/skills/`. O link `skills/` oferece o mesmo catálogo no formato convencional. Acrescente arquivos em `references/` dentro da skill quando uma orientação detalhada só for necessária em certas tarefas. Use `scripts/` e `assets/` dentro da skill para código repetível e modelos que ela utilize.

## Registrar preferências pessoais

Descreva sua preferência durante uma tarefa e peça para incorporá-la ao AllanCraft. Informe o que espera que a IA faça, em que situações e se existem exceções. Quando houver um exemplo de código que você gosta ou gostaria de corrigir, use-o para esclarecer a decisão.

Exemplo ilustrativo de uma conversa:

> Prefiro extrair validações Laravel complexas para Form Requests. Validações triviais podem seguir o padrão existente. Registre essa preferência no AllanCraft.

Essa preferência iria para `allancraft-laravel`. Uma escolha de componentes iria para `allancraft-vue`, uma preferência visual para `allancraft-frontend` e uma convenção geral de implementação para `allancraft`.

Registre preferências confirmadas nas skills próprias. Elas orientam decisões em aberto e prevalecem sobre recomendações externas compatíveis com a mesma tarefa. Instruções específicas e contratos de um projeto continuam sendo respeitados. Quando uma preferência variar por projeto, mantenha-a nas instruções do projeto.

Após incorporar uma preferência, valide a skill, revise a mudança e versione-a. Os projetos recebem a mudança pelos mecanismos de atualização descritos neste guia.

## Skills de terceiros

O AllanCraft usa submódulos Git em `upstream/` para preservar a origem e a revisão exata dos repositórios externos. O arquivo `upstream/skills.yml` seleciona as skills importadas. O comando `ruby scripts/skills.rb sync` publica as cópias selecionadas, suas licenças e os arquivos de origem `UPSTREAM.yml` em `resources/boost/skills/`. Isso permite que o pacote Composer distribua as skills externas mesmo em instalações realizadas a partir de arquivos ZIP.

| Origem | Integração |
| --- | --- |
| [backnotprop/pstack](https://github.com/backnotprop/pstack) (MIT) | `architect` para arquitetura, `tdd` e princípios de comportamento observável, evidência, causa raiz e unidades verificáveis para `allancraft-testing` |
| [mattpocock/skills](https://github.com/mattpocock/skills) (MIT) | `codebase-design`, consultada para planejar interfaces e responsabilidades |
| [spatie/guidelines-skills](https://github.com/spatie/guidelines-skills) (MIT) | `spatie-laravel-php`, consultada para estilo e convenções PHP/Laravel |
| [AsyrafHussin/agent-skills](https://github.com/AsyrafHussin/agent-skills) (MIT) | `php-best-practices`, consultada para práticas específicas da linguagem PHP |
| [vueuse/skills](https://github.com/vueuse/skills) (MIT) | `vueuse-functions`, catálogo oficial de funções e referências individuais |
| [supabase/agent-skills](https://github.com/supabase/agent-skills) (MIT) | `supabase-postgres-best-practices`, práticas PostgreSQL aplicáveis ao banco do projeto |
| [vuejs-ai/skills](https://github.com/vuejs-ai/skills) (MIT, comunidade) | `vue-best-practices` e `vue-options-api-best-practices`, mantidas no submódulo `upstream/vuejs-ai-skills` |
| [anthropics/skills](https://github.com/anthropics/skills) (Apache-2.0 para a skill selecionada) | `frontend-design`, direção visual e acabamento de interfaces |
| [addyosmani/agent-skills](https://github.com/addyosmani/agent-skills) (MIT) | `frontend-ui-engineering` e `accessibility-engineering`, construção e auditoria de interfaces |
| [Laravel Boost](https://laravel.com/docs/boost) | Skills do ecossistema Laravel, incluindo Inertia e Pest, fornecidas pelo Boost de cada aplicação conforme as versões de seus pacotes |

Mantenha as práticas específicas do AllanCraft nas skills próprias. Consulte a skill externa correspondente durante a tarefa e preserve sua atribuição.

O [catálogo da stack](resources/boost/skills/allancraft-stack/references/packages.md) registra os pacotes preferidos, as skills que eles já fornecem e as referências oficiais para as demais ferramentas. Consulte também [infraestrutura e operação](resources/boost/skills/allancraft-stack/references/operations.md).

Os padrões de [direção visual e usabilidade](resources/boost/skills/allancraft-frontend/references/design.md), [responsividade, acessibilidade e validação](resources/boost/skills/allancraft-frontend/references/quality.md) e [SEO](resources/boost/skills/allancraft-seo/SKILL.md) integram as referências do Nielsen Norman Group, W3C, Vercel, web.dev e Google Search Central às preferências do AllanCraft.

### Adicionar uma dependência

1. Verifique a origem, a licença e as instruções da skill externa.
2. Adicione o repositório como submódulo em `upstream/<nome>` com `git submodule add <url> upstream/<nome>`.
3. Registre os caminhos das skills desejadas em `upstream/skills.yml`.
4. Referencie-as pelo nome na skill própria responsável pelo assunto.
5. Execute `ruby scripts/skills.rb sync`, valide com `ruby scripts/skills.rb validate` e revise o import antes de versioná-lo. A skill ou o repositório de origem deve fornecer `LICENSE`, `LICENSE.md` ou `LICENSE.txt`. A licença específica da skill tem prioridade quando existir.

### Atualizar dependências

O Dependabot está configurado para verificar os submódulos semanalmente e propor as atualizações em pull requests. Ao revisar uma atualização, execute `ruby scripts/skills.rb sync` e inclua os imports no mesmo pull request. A validação verifica se os imports correspondem à revisão selecionada.

Para revisar uma atualização manualmente:

```sh
git submodule update --remote --checkout
git diff --submodule=log
ruby scripts/skills.rb sync
ruby scripts/skills.rb validate
```

As skills do Laravel Boost são atualizadas no próprio projeto Laravel com `php artisan boost:update`. Consulte a [documentação do Boost](https://laravel.com/docs/boost#keeping-boost-resources-updated).

### Receber atualizações do AllanCraft

```sh
git pull --ff-only
git submodule update --init --recursive
ruby scripts/skills.rb install
```

Os links existentes acompanham as mudanças no clone. O instalador cria os links das skills adicionadas desde a última instalação.

## Contribuir

Registre uma prática quando ela mudar uma decisão na implementação de uma tarefa real. Coloque a regra na skill responsável e mantenha o texto principal curto. Valide as referências, exercite a mudança em um projeto e execute `ruby scripts/skills.rb validate` e `ruby scripts/test_skills.rb` antes do commit.

Use os [cenários de avaliação](docs/avaliacao-skills.md) para conferir descoberta e decisões do agente em tarefas representativas, inclusive a ativação implícita.

As convenções para editar este repositório ficam em `AGENTS.md`. O `CLAUDE.md` reutiliza esse arquivo.

## Documentação

- [Agent Skills](https://agentskills.io/specification)
- [Codex](https://developers.openai.com/codex/skills/)
- [Claude Code](https://code.claude.com/docs/en/skills)
