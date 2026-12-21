---
name: allancraft-frontend
description: Projeta, implementa e revisa interfaces web profissionais com direção visual autoral, mobile-first, usabilidade, acessibilidade WCAG 2.2 AA e desempenho. Use em sites, páginas, dashboards, componentes, formulários e mudanças de design ou UX.
---

# Frontend

## Qualidade da entrega

- Frontend e design são prioridades centrais do AllanCraft. Entregue interfaces prontas para produção, visualmente refinadas, fáceis de usar, acessíveis e rápidas em dispositivos reais.
- Desenvolva a partir do propósito da página, do público e da identidade visual. Preserve a linguagem visual do projeto e faça escolhas estéticas intencionais que diferenciem o produto.
- Projete mobile-first, do conteúdo e das ações essenciais até os layouts mais amplos. Adote WCAG 2.2 AA como referência de acessibilidade desde o início.
- Para criar ou redesenhar páginas, consulte `frontend-design` (Anthropic) e [Direção visual e usabilidade](references/design.md). Para construir páginas, componentes e interações, consulte `frontend-ui-engineering` (Addy Osmani). Aplique os padrões técnicos do AllanCraft e do projeto aos exemplos externos.
- Para mudanças de interface, consulte [Responsividade, acessibilidade e validação](references/quality.md). Use `accessibility-engineering` (Addy Osmani) em auditorias ou mudanças que afetem significativamente a acessibilidade. Em revisões, consulte também as [Web Interface Guidelines](https://vercel.com/design/guidelines).
- Consulte `allancraft-seo` ao criar ou alterar páginas públicas, metadados, renderização de conteúdo para buscadores e previews de compartilhamento.

## Stack de interface do Allan

- Aplique esta stack em projetos novos e migrações autorizadas. Em manutenção de uma interface existente, trabalhe com seus componentes instalados e sua identidade visual; introduza Front Awesome e Web Awesome quando a tarefa ou a estratégia do projeto contemplar a adoção.
- Use Tailwind CSS como base de estilos e responsividade. Integre seus tokens com o sistema de branding do Front Awesome e o tema do Web Awesome.
- Consulte primeiro o catálogo Web Awesome. Prefira o componente ou adaptador Vue do Front Awesome quando disponível, incluindo formulários, tabelas Dapter, painel Permit, impressão QZ Tray e branding. Consulte `front-awesome-development` e as skills `webawesome` e `webawesome-design` do pacote npm instalado.
- Use Font Awesome para comunicar ações, entidades e estados com ícones coerentes. Preserve rótulos claros e nomes acessíveis nos controles que usam apenas ícones.
- Reserve PrimeVue para manutenção de interfaces legadas. Procure soluções nos componentes existentes e nos pacotes escolhidos antes de criar componentes próprios.
- Configure fontes pelo `laravel-vite-plugin/fonts`, priorizando os provedores online suportados, como Google Fonts. Consulte `allancraft-stack` para os detalhes de ferramentas e fontes.

## Preferências, localização e formatação

- Quando Front Awesome estiver adotado no projeto, siga a integração abaixo. Em projetos legados, preserve a fonte de verdade e os formatadores existentes até uma migração apropriada.
- Use Front Awesome como fonte de verdade das preferências de aparência (incluindo claro, escuro e sistema), idioma, fuso horário e moeda. Reutilize seus componentes e integrações para a seleção, persistência e aplicação das preferências.
- Ao configurar o sistema de preferências, consulte `front-awesome-development` e a versão instalada. Integre `createPreferences` com os dados iniciais do Inertia e `createLocalization` na inicialização do Front Awesome. Configure a resolução e compartilhamento de preferências no backend pelo middleware do pacote e inicialize a aparência antes do CSS conforme o procedimento documentado.
- Use os componentes `Appearance`, `Language`, `Timezone` e `Currency` do pacote quando criar os seletores correspondentes. Preserve a atualização reativa, os estados de envio e erros e a acessibilidade oferecidos pela integração.
- Mantenha as traduções no Laravel e use o catálogo exportado para o frontend pelo Front Awesome. Reutilize suas funções de tradução, formatação de datas, horários, números, moedas e percentuais de acordo com as preferências ativas. Preserve a diferença entre datas civis e instantes sujeitos ao fuso horário.
- Use o sistema de branding, temas e preferências do Front Awesome para manter os componentes Web Awesome e estilos Tailwind consistentes. Evite armazenamentos concorrentes, seletores independentes, catálogos ou formatadores que dupliquem a funcionalidade do pacote.

## Implementação

- Identifique o sistema de design e os componentes compartilhados. Reutilize-os antes de criar novas variações. Consulte as skills do framework para componentes, navegação e estado.
- Implemente o fluxo completo com conteúdo representativo e todos os estados necessários. Use os contratos reais e as abstrações da stack. Resolva problemas de layout e comportamento na origem, evitando CSS de contorno, duplicação e componentes provisórios.
- Abra a interface no navegador e exercite os fluxos reais antes de concluir. Revise visualmente capturas ou a página renderizada em tamanhos relevantes, temas, estados e modalidades de interação. Corrija os problemas observados e verifique novamente.
- Execute os checks existentes pertinentes conforme `allancraft-testing`. Registre quais condições foram efetivamente verificadas e eventuais limitações do ambiente.
