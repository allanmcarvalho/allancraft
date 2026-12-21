# Direção visual e usabilidade

Use esta referência para projetar ou redesenhar uma página, um fluxo ou um sistema visual. As escolhas devem respeitar a identidade do produto, o propósito da interface e os componentes da stack definidos em `allancraft-frontend`.

## Direção antes de implementar

- Identifique o público, as tarefas que ele precisa realizar, seu contexto de uso, o conteúdo real e a ação principal da tela. Inspecione a interface existente, os padrões recorrentes e o branding.
- Em um novo produto ou redesenho significativo, estabeleça uma direção visual específica ao negócio. Defina a hierarquia, a composição, a densidade, o papel da tipografia, a paleta semântica, as imagens e o comportamento responsivo. Considere referências visuais de produtos profissionais pertinentes ao contexto e extraia princípios aplicáveis à identidade própria.
- Em alterações localizadas, preserve a direção existente e adapte os padrões compartilhados. Trate decisões de branding ou de arquitetura de informação com impacto em outras telas como mudanças de sistema.
- Em páginas públicas, priorize comunicação clara, conteúdo, identidade e um caminho natural para a ação pretendida. Em aplicações operacionais, priorize a velocidade de trabalho, legibilidade dos dados, previsibilidade e densidade adequada. A beleza deve reforçar o propósito em ambos os contextos.

## Composição e acabamento

- Organize o conteúdo por importância, agrupamento e ordem de leitura. Use alinhamentos consistentes, ritmo de espaçamento, proporções equilibradas e áreas de respiro que tenham função. A hierarquia deve continuar clara quando a página for vista como um todo.
- Use os tokens do sistema visual para cor, espaço, tipografia, bordas, elevação e estados. Escolha fontes, pesos, tamanhos e entrelinhas que expressem a identidade e favoreçam a leitura. Limite linhas de texto corrido a uma largura confortável e use números tabulares onde a comparação de valores exigir alinhamento.
- Use cor e contraste para direcionar atenção. Reserve os destaques intensos para elementos que realmente precisam se destacar. Imagens, ícones e ilustrações devem contribuir para compreensão ou identidade, com qualidade, recorte e proporções adequados.
- Mantenha a mesma linguagem de controles, navegação, ícones, hierarquia e feedback em todo o produto. Use componentes com tratamento visual coerente nos estados de hover, foco, pressionado, selecionado, desabilitado e carregamento.
- Evite padrões genéricos que aparecem independentemente do assunto: grades de cartões idênticos, cartões dentro de cartões sem função, gradientes, excesso de sombras, glassmorphism, badges decorativos e títulos duplicados. Utilize esses recursos quando tiverem uma função clara e forem coerentes com a direção visual.
- Use movimento para explicar transições, mudanças de estado e relações espaciais. Mantenha interações rápidas e respeite as preferências de movimento reduzido.

## Usabilidade e conteúdo

- Escreva na linguagem do usuário, com títulos descritivos, rótulos consistentes e verbos de ação explícitos. Elimine textos que apenas descrevem a própria interface ou repetem informações imediatamente visíveis.
- Torne a ação principal fácil de localizar. Mantenha ações relacionadas agrupadas, ações secundárias proporcionais à sua importância e consequências destrutivas identificáveis. Use confirmação ou desfazer quando adequado ao risco e à reversibilidade.
- Mantenha o usuário informado sobre o progresso e o resultado das ações. Trate estados inicial, vazio, carregamento, resultados, erro e sucesso quando aplicáveis. Estados vazios e erros devem explicar a situação e orientar a próxima ação possível.
- Em formulários, mantenha rótulos visíveis, tipos de entrada apropriados, mensagens específicas próximas aos campos e valores preenchidos após erros recuperáveis. Evite solicitações repetidas de informações que o sistema já possui.
- Preserve o contexto em navegação, filtros, paginação e formulários conforme o fluxo esperado. Favoreça reconhecimento e descoberta das ações, com caminhos de retorno e recuperação acessíveis.
- Avalie a interface com conteúdo representativo, incluindo textos longos, traduções, dados ausentes e listas extremas. O acabamento deve funcionar fora do cenário ideal de demonstração.

## Referências

- [Frontend Design — Anthropic](https://github.com/anthropics/skills/tree/main/skills/frontend-design), skill versionada no AllanCraft para direção visual.
- [Frontend UI Engineering — Addy Osmani](https://github.com/addyosmani/agent-skills/tree/main/skills/frontend-ui-engineering), skill versionada para qualidade da implementação.
- [10 Usability Heuristics — Nielsen Norman Group](https://www.nngroup.com/articles/ten-usability-heuristics/), avaliação de fluxos e decisões de usabilidade.
- [Web Interface Guidelines — Vercel](https://vercel.com/design/guidelines), revisão de detalhes de interação, formulários e acabamento.
