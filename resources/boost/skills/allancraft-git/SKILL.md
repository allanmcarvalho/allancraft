---
name: allancraft-git
description: Configura e mantém Git, branches, pull requests, commits, CI, changelogs, releases, versionamento, gitignore e arquivos básicos do repositório.
---

# Git e repositórios

## Repositório

- Inspecione o estado da árvore e do índice antes de alterar arquivos. Preserve mudanças existentes de outros autores.
- Adapte o `.gitignore` à stack. Inclua credenciais, configurações locais, caches, dependências instaladas e artefatos gerados. Mantenha exemplos de configuração e lockfiles que façam parte da reprodução do ambiente.
- Em projetos Laravel, revise `.env`, variantes locais, `auth.json` do Composer, chaves de armazenamento e `config/maintainer_secrets.php` quando presente. Preserve `.env.example` com valores representativos e sem segredos. Ignore `vendor/`, `node_modules/`, caches, cobertura e os assets gerados pelo Vite quando seu build for reproduzível pelo projeto.
- Versione `composer.lock` e `package-lock.json` em aplicações. Em bibliotecas, siga o fluxo de publicação e CI adotado para seus lockfiles. Preserve código, migrações, recursos de origem e configurações compartilhadas.
- Use `.editorconfig` e `.gitattributes` para registrar convenções compartilhadas de edição e finais de linha quando forem pertinentes ao projeto.
- Revise a origem e a versão das dependências externas. Registre como restaurá-las e atualizá-las.
- Mantenha README com os requisitos, instalação, configuração, execução e testes pertinentes ao projeto. Preserve instruções compartilhadas de agentes em `AGENTS.md` e `CLAUDE.md` conforme o mecanismo adotado no repositório. Em novos projetos, configure a documentação, licença quando aplicável e a infraestrutura de CI pertinente.

## Branches

- Respeite a estratégia do repositório. Para tarefas sem pull request, trabalhe por padrão na branch ativa de desenvolvimento da versão correspondente, como `1.x` ou `2.x`.
- Para novos projetos que adotarem branches por versão, use o nome `<major>.x` para a branch de desenvolvimento daquela versão. Preserve a estrutura de branches principais dos projetos existentes.
- Quando o trabalho exigir um pull request, crie a branch de trabalho a partir da branch de destino apropriada e siga a convenção de nomes e revisão do projeto.

## Commits, CI e releases

- Use Artisan Toolbox Maintainer para gerenciar commits, mensagens, changelogs, releases e fluxos do GitHub Actions nos projetos que o adotam. Consulte `maintainer-development` e a configuração real do projeto.
- Use Conventional Commits em inglês. Expresse a finalidade da mudança com `feat`, `fix`, `refactor`, `test`, `docs`, `ci` ou outro tipo compatível, com escopo quando útil. Identifique mudanças incompatíveis conforme a convenção e deixe o Maintainer gerar e atualizar as notas de versão e o changelog. Revise a mensagem gerada antes de confirmar o commit.
- Mantenha commits focados e com estados consistentes. Antes de publicar, inspecione o diff e execute as verificações pertinentes de `allancraft-testing`. Quando houver múltiplas unidades de trabalho, consulte `principle-sequence-verifiable-units` para ordenar as mudanças conforme a dependência e a evidência de cada etapa.
- Use SemVer e os fluxos de release do Maintainer conforme a configuração do projeto. Configure os checks requeridos para uma release e confirme seu resultado no commit preparado antes da publicação. Preserve as convenções de branches e tags dos projetos existentes.
- Em pull requests, descreva a mudança e seu propósito, a validação executada e os impactos relevantes sobre contratos, dados, permissões ou configuração. Inclua capturas de tela quando a mudança de interface justificar.
