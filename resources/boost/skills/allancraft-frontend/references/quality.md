# Responsividade, acessibilidade, desempenho e validação

Use esta referência ao implementar ou revisar interfaces. Consulte também o sistema de design e a documentação dos componentes instalados.

## Mobile-first

- Escreva primeiro os estilos para a largura disponível menor e amplie a composição com breakpoints do Tailwind conforme o conteúdo exigir. Use layouts fluidos, Grid, Flexbox e container queries quando úteis. Evite larguras fixas que quebrem os componentes em seus contextos de uso.
- Priorize a ordem de leitura e as ações essenciais no celular. Adapte navegação, filtros, formulários e tabelas à interação por toque. Preserve as informações necessárias à tarefa, inclusive quando o acesso a detalhes exigir uma interação adicional.
- Evite rolagem horizontal da página. Quando uma tabela, gráfico ou superfície bidimensional exigir rolagem própria, mantenha controles e informações adjacentes legíveis e acessíveis.
- Reserve espaço para mídia, conteúdo assíncrono e controles. Considere o teclado virtual, áreas seguras, altura dinâmica do viewport e o comportamento de elementos fixos em dispositivos móveis.
- Prefira áreas de toque confortáveis de 44 × 44 CSS px em controles de uso frequente. Respeite, no mínimo, o critério de tamanho ou espaçamento do WCAG 2.2 AA para alvos de 24 × 24 CSS px e suas exceções normativas.

## Acessibilidade

Use WCAG 2.2 níveis A e AA como critérios de referência. Para widgets compostos, consulte as práticas de ARIA do W3C e a API do componente. Use `accessibility-engineering` para auditar a interface e aplicar correções relevantes.

- Use landmarks, headings com hierarquia lógica, links para navegação e botões para ações. Garanta nomes acessíveis, rótulos associados, descrição de erros e estados comunicados de forma semântica. Use alternativas textuais adequadas nas imagens relevantes e `alt=""` nas decorativas.
- Garanta contraste mínimo de 4,5:1 no texto comum, 3:1 no texto grande e 3:1 nos elementos visuais necessários à identificação de controles e estados, conforme os critérios e exceções do WCAG. Comunique estados também por texto, forma ou ícone quando dependeriam apenas da cor.
- Permita realizar tarefas por teclado em ordem lógica, com foco visível e sem obstruções. Em modais e widgets compostos, verifique abertura, movimentação, contenção e restauração de foco de acordo com o padrão aplicável.
- Preserve zoom e redimensionamento do texto. Verifique reflow a 320 CSS px para conteúdo que não exija apresentação bidimensional e legibilidade a 200% de zoom. Respeite `prefers-reduced-motion` e ofereça controles adequados para conteúdos que se movem ou reproduzem mídia.
- Anuncie alterações dinâmicas relevantes e mensagens de status às tecnologias assistivas. Exercite o comportamento real dos componentes Web Awesome e seus adaptadores Vue, inclusive composição, foco e nomes acessíveis através do Shadow DOM.
- Verifique contraste, foco, erros, conteúdo e estados em todos os temas suportados. Use texto localizado representativo e considere direções de escrita quando o produto as suportar.

## Desempenho e estabilidade visual

- Quando aplicável, use os objetivos de Core Web Vitals do web.dev no percentil 75 do tráfego real: LCP ≤ 2,5 s, INP ≤ 200 ms e CLS ≤ 0,1. Em desenvolvimento, use medições de laboratório para investigar regressões e identificar gargalos.
- Use imagens responsivas, formatos adequados e dimensões intrínsecas. Priorize a mídia principal visível inicialmente e aplique lazy loading à mídia abaixo da dobra quando adequado.
- Controle o custo de fontes, scripts, componentes pesados e requests. Evite bloquear a primeira renderização com recursos secundários e reserve o espaço de conteúdo que será carregado.
- Preserve a responsividade durante interações. Carregue recursos conforme necessário e reavalie o efeito de animações, listas extensas e atualizações reativas frequentes.

## Critérios de entrega no navegador

1. Abra a implementação final no navegador com dados representativos do projeto. Comece por uma tela estreita (por exemplo, 390 CSS px), verifique 320 CSS px para reflow e uma largura intermediária e desktop (por exemplo, 768 e 1440 CSS px). Mude também as dimensões dos contêineres quando o componente for reutilizado em regiões distintas.
2. Examine a apresentação como usuário. Revise hierarquia, contraste, alinhamentos, ritmo de espaçamento, legibilidade, densidade, recortes e comportamentos responsivos. Capture telas quando útil à revisão e corrija os defeitos observados.
3. Execute os fluxos afetados com mouse, toque simulado e teclado. Verifique ações, navegação, campos, validação, erro, loading, sucesso e recuperação conforme o caso. Inspecione a ordem de foco, nomes acessíveis e anúncios relevantes; utilize leitor de tela quando disponível e apropriado.
4. Inspecione o console e as requisições do navegador. Use as ferramentas de acessibilidade e desempenho disponíveis, como auditorias axe, Lighthouse ou DevTools, quando pertinentes. Investigue as violações reais identificadas e confirme as correções.
5. Reabra o resultado após as correções. Registre as telas, dimensões, estados e verificações que realmente foram exercitados, além do que depender de um ambiente ou dispositivo indisponível.

Uma auditoria automática isolada não comprova conformidade integral com WCAG. Dados de laboratório também não substituem as métricas de campo.

## Referências

- [WCAG 2.2 — W3C](https://www.w3.org/WAI/WCAG22/quickref/) e [ARIA Authoring Practices](https://www.w3.org/WAI/ARIA/apg/).
- [Accessibility Engineering — Addy Osmani](https://github.com/addyosmani/agent-skills/tree/main/skills/accessibility-engineering), skill versionada para auditorias; use a skill irmã `frontend-ui-engineering` para construção de componentes. O agente opcional de auditoria está disponível no [repositório upstream](https://github.com/addyosmani/agent-skills/blob/main/agents/accessibility-auditor.md).
- [Learn Responsive Design — web.dev](https://web.dev/learn/design/) e [Web Vitals](https://web.dev/articles/vitals).
