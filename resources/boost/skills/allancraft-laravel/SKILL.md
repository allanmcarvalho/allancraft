---
name: allancraft-laravel
description: Aplica práticas de Laravel e PHP ao trabalhar com rotas, controllers, Eloquent, migrations, autorização, filas, APIs e lógica de domínio.
---

# Laravel

- Confirme a versão do Laravel e dos pacotes pelo `composer.lock`. Inspecione exemplos equivalentes no projeto antes de definir a organização do código.
- Use validação e autorização nos pontos de entrada. Respeite policies, regras de acesso e isolamento dos dados existentes.
- Mantenha invariantes de operações com múltiplas escritas dentro da transação pertinente. Preserve os dados existentes durante migrations e considere a execução em ambientes atualizados de versões anteriores.
- Use os recursos do Eloquent e as relações existentes. Investigue consultas repetidas quando a mudança introduzir listagens ou acesso a relações.
- Em jobs e integrações externas, considere retries e processamento repetido antes de produzir efeitos colaterais.
- Se o projeto usa Laravel Boost, consulte as guidelines, as skills pertinentes e as ferramentas disponíveis para a versão instalada. Aplique a documentação oficial correspondente quando necessário.
- Execute os testes, o formatador e as verificações do projeto que cobrem a mudança.
