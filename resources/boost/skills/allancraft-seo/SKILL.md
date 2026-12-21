---
name: allancraft-seo
description: Aplica SEO técnico a sites e páginas públicas, incluindo indexação, metadados, HTML renderizado, canonicals, sitemaps, dados estruturados, previews sociais e verificação com buscadores. Use em páginas indexáveis, rotas públicas, Laravel Head ou mudanças que afetem SEO.
---

# SEO técnico

- Defina quais URLs são públicas e devem ser descobertas e indexadas. Preserve o acesso autenticado e a privacidade do conteúdo restrito. A indexação de áreas de administração, dados pessoais e resultados transitórios deve seguir o propósito de cada rota.
- Use `laravel/head` nos projetos Laravel para gerenciar título, descrição, canônicos, favicon, metadados sociais e defaults compartilhados, conforme a API da versão instalada. Centralize a configuração e permita metadados específicos por página e idioma. Evite gerenciadores concorrentes de `<head>`.
- Garanta URLs estáveis e descritivas, links navegáveis, conteúdo semântico e útil, indexação intencional, redirects e status HTTP corretos. Leia [SEO para páginas públicas](references/public-pages.md) para aplicar os critérios de rastreamento, renderização, internacionalização, dados estruturados e verificação.
- Para páginas Inertia indexáveis, confira o HTML retornado pelo servidor e o DOM após hidratação. Prefira renderização no servidor quando necessária para tornar o conteúdo importante e os metadados disponíveis de maneira confiável. Consulte a documentação SSR da versão instalada e preserve as preferências e componentes compatíveis com esse processo.
- Garanta equivalência do conteúdo indexável e dos metadados em dispositivos móveis. Consulte `allancraft-frontend` para mobile-first, acessibilidade, usabilidade e Core Web Vitals.
- Verifique o resultado de rotas reais com uma requisição HTTP inicial e com o navegador. Quando a infraestrutura publicada estiver disponível, use as ferramentas de inspeção do Google Search Console e validação de dados estruturados. Informe as verificações realizadas e resultados observados.
