# Preferências observadas em Onnix, V12 e MMM

Análise estática dos três projetos pelo Astra, complementada por uma comparação de configurações, arquivos e histórico Git. As propostas deste documento ficam disponíveis para escolha antes de serem incorporadas às skills do AllanCraft.

## Padrões comuns

| Área | Padrão observado nos projetos | Evidência |
| --- | --- | --- |
| Framework e linguagem | PHP 8.5, Laravel 13, Inertia 3, Vue 3 e TypeScript | `composer.json` e `package.json` dos três |
| Backend | Agrupamento de controllers, requests e operações por entidade ou domínio | `app/Http/Controllers/Dashboard/Employees` (Onnix), `Dashboard/Exercises` (V12), `Dashboard/SupplierOrders` (MMM) |
| Rotas | Arquivos por grupo, prefixos e nomes de rotas organizados por área | `routes/web.php`, `routes/web/dashboard.php` e subdiretórios em todos |
| Nomenclatura | Código e nomes técnicos em inglês, URLs de interface e conteúdo em português | `routes/web/dashboard/employees.php` (Onnix), `exercises.php` (V12), `supplier_orders.php` (MMM) |
| Entrada de dados | Form Requests, regras em arrays, autorização com Gate e binding de modelos | Controllers e requests das entidades acima |
| Eloquent | Uso de `casts()`, tipos PHPDoc para propriedades dinâmicas e relações | `stubs/model.stub` (Onnix e MMM), `app/Models/Equipment.php` (V12), `app/Models/SupplierOrder.php` (MMM) |
| Enum | Casos em maiúsculas; enums com valores persistíveis e labels quando necessários | `app/Enums` nos três |
| Integrações HTTP | Saloon com connectors e requests por fornecedor | `app/Http/Integrations` nos três |
| Qualidade PHP | Pint com preset Laravel, Larastan/PHPStan nível 7, Rector e Pest | `pint.json`, `phpstan.neon`, `rector.php` e `composer.json` dos três |
| Qualidade frontend | Vite+, npm e Vitest | `package.json`, `package-lock.json` e configuração Vite dos três |
| Git | Conventional Commits em inglês, escopo opcional e commits de release | Os 50 títulos recentes de cada projeto correspondem à convenção |

## Propostas para o AllanCraft

### Laravel e PHP

- [ ] Manter controllers de CRUD invocáveis e específicos por operação, com pastas plurais por entidade. Confirmado anteriormente pelo Allan e observado nos três projetos.
- [ ] Espelhar a organização dos Form Requests à dos controllers. Usar `authorize()`, regras em arrays e os dados de `validated()` para operações de escrita. Permitir validação direta em casos pequenos, como filtros simples.
- [ ] Usar Eloquent diretamente para operações triviais e extrair actions para operações de negócio com responsabilidades próprias. Evitar camadas genéricas de services, repositories e DTOs criadas por padrão.
- [ ] Preferir `casts()` para conversões de atributos e explicitar relações e seus tipos. Usar PHPDoc para documentar propriedades dinâmicas e tipos genéricos que somem informação à assinatura.
- [ ] Usar enums com casos `UPPER_SNAKE_CASE`, recorrendo a valores persistíveis e a métodos como `label()` para apresentação quando o domínio exigir.
- [ ] Usar código e identificadores técnicos em inglês, com nomes de rotas em inglês separados por pontos e URLs e conteúdo de interface no idioma do produto.
- [ ] Organizar integrações HTTP com Saloon por fornecedor, usando connectors e requests quando Saloon fizer parte da stack do projeto.

### Vue e Inertia

- [ ] Preferir Composition API com `<script setup lang="ts">` em projetos e componentes novos, preservando o estilo existente durante migrações graduais. A escolha do estilo padrão precisa considerar a instrução explícita distinta do MMM.
- [ ] Adotar a estrutura mais recente do V12: diretórios em `kebab-case`, componentes Vue em `PascalCase`, alias `@/`, `composables/` para lógica reutilizável, `lib/` para funções utilitárias e `types/` para tipos compartilhados organizados por domínio.
- [ ] Usar o plugin oficial do Inertia, resolução automática de páginas e layouts quando compatíveis com a versão instalada. Centralizar a inicialização do Echo e usar seus hooks de Vue, quando o projeto tiver eventos em tempo real.
- [ ] Usar `useForm` para formulários Inertia, `useHttp` para operações JSON sem visita e Ziggy para acessar rotas nomeadas, conforme as bibliotecas instaladas.
- [ ] Centralizar props complexas e carregar sob demanda com os recursos do Inertia quando a tela exigir. `Inertia::optional()` e implementações de `ProvidesInertiaProperties` aparecem em mais de um projeto.

### Frontend e design

- [ ] Reutilizar os componentes de interface e formulários do projeto, incluindo o tratamento de rótulos, erros e estados. Preferir Tailwind para layout, responsividade e estado visual.
- [ ] Usar Front Awesome e Web Awesome como referência de interface em projetos novos quando adotados pelo projeto; preservar PrimeVue nos projetos que ainda o utilizam.
- [ ] Usar tokens, componentes de formulário e formatadores compartilhados antes de implementar alternativas locais. Em mudanças visuais, conferir a interface renderizada, estados, telas menores, foco e teclado.
- [ ] Usar Artisan Toolbox quando os módulos necessários já estiverem instalados. Exemplos observados incluem Dapter para listagens, Permit para autorização, Filoquent para arquivos e Front Awesome para interfaces.

### Ferramentas, testes e Git

- [ ] Manter o conjunto de ferramentas comum aos três: Composer, npm, Vite+, Laravel Boost, Pint, PHPStan/Larastan, Rector, Pest e Vitest.
- [ ] Usar preset `laravel` do Pint e nível 7 do Larastan como ponto de partida de novos projetos, considerando a evolução da base existente.
- [ ] Centralizar os checks de qualidade no Maintainer ou nos scripts já definidos pelo projeto. Executar também a verificação de tipos Vue quando configurada.
- [ ] Preferir testes de comportamento com Pest no backend e Vitest no frontend; usar factories, verificação de autorização e persistência, e fakes para integrações. Isolar banco e armazenamento de testes.
- [ ] Usar Conventional Commits em inglês, com escopo quando esclarece a mudança e indicador de breaking change quando houver ruptura de contrato.

## Decisões que exigem sua preferência

| Tema | Onnix | V12 | MMM | Proposta de escolha |
| --- | --- | --- | --- | --- |
| Vue API | Composition API para componentes novos; Options API predominante no código existente | Composition API em todos os componentes Vue | Options API por instrução expressa; exceções antigas com Composition API | Usar Composition API como padrão novo e permitir uma regra explícita de projeto para Options API |
| Organização frontend | Pastas como `Components`, `Pages`, `Layouts` | `components`, `pages`, `layouts` | Pastas como `Components`, `Pages`, `Layouts` | Adotar convenção recente do V12 (kebab-case nas pastas, PascalCase nos arquivos Vue) |
| Biblioteca de interface | Front Awesome/Web Awesome para código novo; PrimeVue existente | Front Awesome/Web Awesome e Tailwind | PrimeVue e componentes próprios | Escolher Front Awesome como padrão de projetos novos, mantendo a biblioteca do projeto em manutenção |
| Método de Actions | `__invoke()` e métodos de domínio | `handle()` predomina | `handle()` e métodos de domínio predominam | Adotar `__invoke()` quando a operação for única e manter `handle()` ou nomes de domínio quando o contrato justificar |
| Node | 26 | 26 | 22 na CI | Definir a versão de runtime por projeto; estabelecer uma preferência para novos projetos |
| Testes de banco | PostgreSQL descartável | PostgreSQL descartável | SQLite | Testar com banco isolado e escolher o engine apropriado à aplicação |
| `strict_types`, `final`, `readonly` | Adoção pontual | Adoção pontual e variável | Adoção pontual | Definir se são padrões obrigatórios, preferências ou escolhas condicionais |

## Evidências por projeto

### Onnix

- `AGENTS.md` e `.agents/skills/onnix-frontend/SKILL.md` descrevem a migração para Composition API e os padrões Front Awesome.
- `routes/web/dashboard/employees.php` e `app/Http/Controllers/Dashboard/Employees` mostram agrupamento de rotas e operações; os requests correspondentes ficam em `app/Http/Requests/Dashboard/Employees`.
- `app/Http/InertiaProperties/Dashboard/Prescriptions/IndexProperties.php` é exemplo de props extraídas.
- `resources/js/Pages/Dashboard/Wifi/Index.vue` utiliza props tipadas, `useHttp`, atualização seletiva e componentes de interface próprios.
- `tests/TestPostgres.php`, `tests/Feature/WifiPasswordsTest.php` e `tests/Frontend/pageLayouts.test.js` exemplificam isolamento, testes de domínio e verificação da interface.
- `config/maintainer.php`, `.github/workflows/tests.yml`, `pint.json` e `phpstan.neon` definem as verificações do projeto.

### V12

- `AGENTS.md` declara a estrutura atual de Vue e Inertia, o uso de Echo, preservação de contratos e verificação visual.
- `app/Http/Controllers/Dashboard/Exercises/CreateController.php` e `app/Actions/Exercises/SaveExercise.php` exemplificam Form Request, operação de domínio, transação e redirecionamento.
- `app/DataSources/Dashboard/Exercises.php` e `resources/js/pages/dashboard/exercises/Index.vue` mostram o uso de Dapter com autorização e listagens.
- `resources/js/app.ts`, `vite.config.ts` e `resources/js/types/index.ts` demonstram o padrão de frontend recente.
- `tests/Feature/AwardCatalogManagementTest.php` e `tests/Feature/MovekitSynchronizationTest.php` exemplificam verificação de autorização, persistência e fakes de integração.
- `config/maintainer.php`, `composer.json`, `package.json` e `.github/workflows/tests.yml` registram as ferramentas e checks atuais.

### MMM

- `AGENTS.md` explicita Options API, Tailwind, componentes próprios de formulário, PrimeVue e formatadores compartilhados.
- `routes/web/dashboard/supplier_orders.php`, `app/Http/Controllers/Dashboard/SupplierOrders` e `app/Http/Requests/Dashboard/SupplierOrders/UpdateRequest.php` demonstram o padrão de CRUD.
- `app/Models/SupplierOrder.php` e `app/Enums/SupplierOrderStatus.php` exemplificam model tipado e enum de estado.
- `resources/js/Pages/Dashboard/MercadoLivre/Dispatch/Index/ActivityDrawer.vue` exemplifica o uso dos componentes existentes e o tratamento de estados assíncronos.
- `tests/Feature/Dashboard/MercadoLivre/Dispatch/ActivityControllerTest.php` e `tests/Frontend/expeditionActions.test.ts` exemplificam testes de comportamento e frontend.
- `config/maintainer.php`, `pint.json`, `phpstan.neon`, `rector.php` e `.github/workflows/tests.yml` demonstram a stack de qualidade.
