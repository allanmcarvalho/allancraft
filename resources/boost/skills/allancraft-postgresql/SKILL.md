---
name: allancraft-postgresql
description: Utiliza PostgreSQL como banco padrão do AllanCraft. Use para schemas, migrations, queries Eloquent ou SQL, índices, transações, concorrência, desempenho, configuração e migrações de bancos relacionais.
---

# PostgreSQL

- Adote PostgreSQL (`pgsql`) para novos projetos e migrações explícitas de banco. Preserve o banco e os dados existentes durante alterações que não envolvam uma migração solicitada.
- Carregue a skill importada `supabase-postgres-best-practices` para schemas, queries, índices, concorrência, segurança e diagnóstico. Consulte os arquivos pertinentes à tarefa; use as recomendações genéricas de Postgres em aplicações Laravel. Aplique integrações específicas de Supabase somente quando o projeto as utilizar.
- Consulte `laravel-best-practices` para migrations e Eloquent. Escolha tipos e constraints de acordo com o domínio, preserve integridade referencial e transações, e garanta compatibilidade com os dados e ambientes existentes.
- Escreva consultas e índices a partir dos padrões de acesso reais. Verifique planos com `EXPLAIN` e use `EXPLAIN ANALYZE` em condições controladas quando for preciso medir uma consulta. Consulte a documentação da versão real do servidor PostgreSQL.
- Em migrações entre bancos, examine diferenças de tipos, sequências, collation, datas, timezone, JSON, constraints, comportamento de consultas e dados existentes. Valide a transferência e o comportamento em um ambiente apropriado antes da migração de produção.
- Em desenvolvimento, use o PostgreSQL gerenciado pelo Flock quando disponível. Em testes, prefira bancos isolados, especialmente se o código depender de características específicas do PostgreSQL.

Referência oficial: [Documentação PostgreSQL](https://www.postgresql.org/docs/).
