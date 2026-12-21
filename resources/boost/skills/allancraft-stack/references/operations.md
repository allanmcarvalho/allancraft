# Infraestrutura e operação

## Preferências de configuração

| Recurso | Escolha do Allan |
| --- | --- |
| Servidor Linux | Ubuntu 24.04 ou 26.04 LTS, de acordo com suporte e compatibilidade |
| Web server | NGINX nos servidores de aplicação, integrado aos serviços pertinentes do Cloudflare |
| Processos de longa duração | PM2 |
| Deploy | Artisan Toolbox Maintainer e Deployer |
| Banco | PostgreSQL (`pgsql`) para novos projetos e migrações de banco |
| Queue | Redis (`QUEUE_CONNECTION=redis`), gerenciado por Horizon |
| Cache | Redis (`CACHE_STORE=redis`) |
| Broadcasting | Reverb (`BROADCAST_CONNECTION=reverb`) e Echo no frontend |
| Logs | `LOG_CHANNEL=stack`, com `LOG_STACK=daily` como único canal da stack; visualização pelo Log Viewer |
| Filesystem remoto | DigitalOcean Spaces, usando o driver S3-compatible do Laravel; respeite o nome do disco definido pela aplicação |
| Mailer de produção | Amazon SES (`MAIL_MAILER=ses`) |
| Backup | Spatie Laravel Backup para bancos do projeto |

Esses são os padrões de configuração para novos projetos e migrações explícitas. Confira a configuração e os nomes das opções da versão instalada antes de aplicar uma alteração. Em ambiente local e testes, use os serviços isolados do projeto, armazenamento de teste e a captura de e-mails do Flock conforme apropriado.

## Operação de ferramentas

- Use Flock para desenvolvimento local. Consulte as versões por projeto, `.flockrc`, `.nvmrc`, sites `.test`, serviços e os recursos do MCP de Flock quando disponíveis. Flock gerencia o servidor HTTP local; a configuração NGINX é destinada aos servidores implantados. [Flock](https://flockphp.com/docs/introduction)
- Use os fluxos do Maintainer e a skill `maintainer-development` para configurar testes, CI, commits, releases e deploy. Consulte os comandos reais e a configuração do projeto para identificar as etapas disponíveis.
- Use [PM2](https://pm2.keymetrics.io/docs/usage/process-management/) para supervisionar processos de longa duração. Defina quais processos o projeto precisa, como o processo Horizon e Reverb quando utilizados, e consulte seus requisitos de reinício e atualização. Respeite as permissões e os ambientes de deploy.
- Configure [NGINX](https://nginx.org/en/docs/) como servidor da aplicação em produção e [Cloudflare](https://developers.cloudflare.com/) para os serviços pertinentes do domínio. Consulte as [skills oficiais do Cloudflare](https://github.com/cloudflare/skills) e a documentação do produto quando a tarefa as exigir. Valide a relação entre TLS, proxy, headers e conexões WebSocket antes de fazer ajustes de rede.
- Use [DigitalOcean Spaces](https://docs.digitalocean.com/products/spaces/) para armazenamento remoto e [Amazon SES](https://docs.aws.amazon.com/ses/) para e-mail de produção. Utilize as configurações do Laravel e as credenciais já previstas pelo ambiente.
- Configure os backups usando a skill `laravel-backup`. Verifique a agenda, a retenção, o destino e a restauração antes de depender do backup.
