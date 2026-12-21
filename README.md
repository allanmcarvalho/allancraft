# AllanCraft

Uma coleção modular de skills, boas práticas e fluxos de trabalho para desenvolvimento web com agentes de IA, compatível com Claude Code e Codex.

## Instalação em projetos Laravel

O Laravel Boost pode importar as skills diretamente do GitHub ou descobri-las por meio do Composer. O Composer é recomendado quando o projeto precisa registrar uma versão reproduzível do AllanCraft em seu `composer.lock` e receber atualizações pelo fluxo normal de dependências.

### Direto do GitHub

Com o Boost configurado e o repositório publicado, liste ou importe as skills.

```sh
php artisan boost:add-skill allanmcarvalho/allancraft/resources/boost/skills --list
php artisan boost:add-skill allanmcarvalho/allancraft/resources/boost/skills --all
```

O Boost baixa as skills para `.ai/skills/` e as sincroniza com os agentes configurados. Em repositórios privados, configure o acesso ao GitHub pelo mecanismo de autenticação do Boost (`boost.github.token` ou `services.github.token`).

Para atualizar as cópias importadas, execute novamente `boost:add-skill` e confirme as substituições, ou use `--all --force` quando quiser substituir todas as skills desse catálogo. O `boost:update` sincroniza as cópias locais. Na versão 2.11.2, ele ainda não busca novas revisões dos repositórios remotos registrados pelo comando de importação. Veja [laravel/boost#701](https://github.com/laravel/boost/issues/701).

### Via Composer

Registre este repositório como uma origem Composer (enquanto o pacote ainda não estiver no Packagist) e instale como dependência de desenvolvimento.

```sh
composer config repositories.allancraft vcs https://github.com/allanmcarvalho/allancraft.git
composer require allanmcarvalho/allancraft:dev-main --dev
php artisan boost:install
```

Selecione o AllanCraft entre os pacotes disponibilizados pelo Boost, habilite a instalação de skills e selecione Codex e Claude Code. Se o Boost já estiver configurado, execute `php artisan boost:update` e aceite a descoberta do novo pacote.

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

O instalador cria links individuais em `~/.agents/skills/` (Codex) e `~/.claude/skills/` (Claude Code). Os dois agentes leem os arquivos do mesmo clone. Links já corretos são mantidos e outros arquivos são preservados em caso de conflito.

Para instalar somente em um projeto, execute `ruby scripts/skills.rb install --project /caminho/do/projeto`. Esse modo usa as pastas `.agents/skills/` e `.claude/skills/` daquele projeto. Prefira a instalação pelo Boost em projetos Laravel para que o Boost gerencie as cópias locais. Evite manter simultaneamente a mesma skill em escopo global e no projeto quando quiser que a versão do projeto determine as instruções efetivas.

Abra uma nova sessão se as skills recém-instaladas não aparecerem.

## Uso

- Codex: `$allancraft Implemente o cadastro de clientes.`
- Claude Code: `/allancraft Implemente o cadastro de clientes.`

Para orientar a seleção das skills em tarefas web, inclua esta instrução no `AGENTS.md` do projeto.

```markdown
Em tarefas de desenvolvimento web, carregue a skill allancraft e as skills especializadas relevantes.
```

Se o projeto utiliza `CLAUDE.md`, adicione `@AGENTS.md` para compartilhar as instruções com o Claude Code.

## Estrutura

| Skill | Responsabilidade |
| --- | --- |
| `allancraft` | Fluxo geral e seleção das skills pertinentes |
| `allancraft-architecture` | Arquitetura pragmática, responsabilidades, módulos e contratos |
| `allancraft-frontend` | Interface, estilos, acessibilidade e UX |
| `allancraft-laravel` | Backend Laravel e PHP |
| `allancraft-inertia` | Integração entre backend e frontend com Inertia |
| `allancraft-vue` | Componentes, reatividade e estado Vue.js |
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
| [backnotprop/pstack](https://github.com/backnotprop/pstack) (MIT) | `architect`, consultada em decisões arquiteturais pela `allancraft-architecture` |
| [mattpocock/skills](https://github.com/mattpocock/skills) (MIT) | `codebase-design`, consultada para planejar interfaces e responsabilidades |
| [vuejs-ai/skills](https://github.com/vuejs-ai/skills) (MIT, comunidade) | `vue-best-practices` e `vue-options-api-best-practices`, mantidas no submódulo `upstream/vuejs-ai-skills` |
| [Laravel Boost](https://laravel.com/docs/boost) | Skills do ecossistema Laravel, incluindo Inertia e Pest, fornecidas pelo Boost de cada aplicação conforme as versões de seus pacotes |

Mantenha as práticas específicas do AllanCraft nas skills próprias. Consulte a skill externa correspondente durante a tarefa e preserve sua atribuição.

### Adicionar uma dependência

1. Verifique a origem, a licença e as instruções da skill externa.
2. Adicione o repositório como submódulo em `upstream/<nome>` com `git submodule add <url> upstream/<nome>`.
3. Registre os caminhos das skills desejadas em `upstream/skills.yml`.
4. Referencie-as pelo nome na skill própria responsável pelo assunto.
5. Execute `ruby scripts/skills.rb sync`, valide com `ruby scripts/skills.rb validate` e revise o import antes de versioná-lo. O repositório de origem deve fornecer o arquivo `LICENSE` na raiz.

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

Registre uma prática quando ela mudar uma decisão na implementação de uma tarefa real. Coloque a regra na skill responsável e mantenha o texto principal curto. Valide as referências, exercite a mudança em um projeto e execute `ruby scripts/skills.rb validate` antes do commit.

As convenções para editar este repositório ficam em `AGENTS.md`. O `CLAUDE.md` reutiliza esse arquivo.

## Documentação

- [Agent Skills](https://agentskills.io/specification)
- [Codex](https://developers.openai.com/codex/skills/)
- [Claude Code](https://code.claude.com/docs/en/skills)
