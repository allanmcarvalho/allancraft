---
name: allancraft-laravel
description: Aplica práticas de Laravel e PHP ao trabalhar com rotas, controllers, Eloquent, migrations, autorização, filas, APIs e lógica de domínio.
---

# Laravel

## Referências

Use o Laravel Boost como referência principal de práticas do framework. Quando estiver disponível, leia `laravel-best-practices` e as regras relacionadas à tarefa, além das skills oficiais dos pacotes instalados. Consulte `search-docs` ou a documentação oficial da versão utilizada para decisões que dependam de APIs específicas.

Consulte `spatie-laravel-php` para estilo e convenções e `allancraft-php` para práticas da linguagem. Em divergências entre referências, siga primeiro as preferências do Allan, depois Laravel Boost, Spatie e as recomendações gerais de PHP, respeitando as instruções da tarefa e os contratos do projeto.

Consulte `allancraft-stack` para selecionar pacotes Laravel, integrações externas e ferramentas Artisan Toolbox. Quando a tarefa tocar o banco PostgreSQL, carregue `allancraft-postgresql`.

## Organização por entidade

- Agrupe as operações de CRUD por entidade sempre que possível. O modelo permanece no singular, como `User`, e as pastas que agrupam suas operações usam o plural, como `Users`.
- Nomeie controllers e actions pela operação dentro da pasta da entidade. Prefira `Users/CreateController` e `Users/CreateNewAction`, usando o namespace para identificar a entidade.
- Prefira controllers de responsabilidade única, invocáveis por `__invoke()`, e actions de caso de uso com um método público `handle()` tipado. Use nomes de parâmetros e retorno coerentes com o domínio. Preserve contratos existentes e adapte o agrupamento quando a regra de negócio envolver outros domínios ou fluxos próprios.
- Separe grupos grandes de rotas por entidade ou domínio em arquivos dentro da pasta correspondente ao canal. Para rotas web, use `routes/web/<entidade>.php` e carregue os grupos em `routes/web.php` com os prefixos pertinentes. Preserve a linguagem e os contratos de URLs do projeto.

Exemplo de estrutura para a entidade `User`:

```text
app/
├── Actions/
│   └── Users/
│       └── CreateNewAction.php
├── Http/Controllers/
│   └── Users/
│       └── CreateController.php
└── Models/
    └── User.php
routes/
├── web.php
└── web/
    └── users.php
```

No arquivo `routes/web.php`, por exemplo:

```php
Route::prefix('usuarios')->group(base_path('routes/web/users.php'));
```

## Implementação

- Confirme a versão do Laravel e dos pacotes pelo `composer.lock`. Inspecione exemplos equivalentes no projeto antes de definir a organização do código.
- Use validação e autorização nos pontos de entrada. Respeite policies, regras de acesso e isolamento dos dados existentes.
- Mantenha invariantes de operações com múltiplas escritas dentro da transação pertinente. Preserve os dados existentes durante migrations e considere a execução em ambientes atualizados de versões anteriores.
- Use os recursos do Eloquent e as relações existentes. Investigue consultas repetidas quando a mudança introduzir listagens ou acesso a relações.
- Em jobs e integrações externas, considere retries e processamento repetido antes de produzir efeitos colaterais.
- Execute os testes, o formatador e as verificações do projeto que cobrem a mudança.
