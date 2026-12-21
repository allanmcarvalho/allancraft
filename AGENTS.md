# AllanCraft

Este repositório distribui skills reutilizáveis para desenvolvimento web.

- Mantenha as skills próprias em `resources/boost/skills/<nome>/SKILL.md`, com `name` igual ao nome da pasta. `skills/` aponta para esse diretório.
- Use o padrão Agent Skills e preserve a compatibilidade entre Codex e Claude Code.
- Consulte apenas as skills e referências relevantes para a tarefa.
- Registre skills externas em `upstream/skills.yml`. Preserve a origem, a licença e a revisão Git do submódulo. Atualize os imports com `ruby scripts/skills.rb sync` e faça adaptações nas skills próprias.
- Ao alterar uma skill, valide seu frontmatter, os arquivos referenciados e o comportamento esperado. Execute `ruby scripts/skills.rb validate`.
- Registre práticas que mudem decisões de desenvolvimento. Prefira uma regra no setor responsável a repetir a mesma regra em vários arquivos.
- Incorpore preferências pessoais que Allan confirmar como reutilizáveis. Registre a decisão esperada, quando aplicá-la e as exceções relevantes. Use exemplos de código quando a regra puder ser interpretada de maneiras diferentes. Reserve regras que se aplicam a todos os setores para `allancraft`.
