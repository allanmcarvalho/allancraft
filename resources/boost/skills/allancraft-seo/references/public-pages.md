# SEO para páginas públicas

Use esta referência ao implementar páginas destinadas à indexação ou modificar suas rotas, metadados e renderização.

## Rastreamento e indexação

- Garanta que URLs públicas indexáveis retornem conteúdo válido e status HTTP 200. Redirecione URLs movidas permanentemente para destinos equivalentes; retorne 404 ou 410 para conteúdo inexistente ou removido conforme o caso.
- Use links reais com `href` para navegação e descoberta. Preserve URLs de conteúdo, inclusive páginas de resultados paginados que precisam ser descobertas, quando isso fizer parte da estratégia de indexação.
- Defina uma URL canônica absoluta e coerente para cada documento indexável e consolide duplicatas quando necessário. Alinhe canonicals, links internos, redirects e sitemap. Evite canonicals conflitantes ou apontando para conteúdo sem equivalência.
- Inclua no sitemap apenas URLs canônicas que devem ser indexadas e mantenha-o atualizado. Use `robots.txt` para orientar rastreamento, e a meta tag `robots` ou `X-Robots-Tag` para diretivas de indexação. Uma diretiva `noindex` precisa estar acessível ao rastreador para ser observada.
- Proteja rotas privadas com autenticação e autorização no servidor. Revise filtros, buscas internas, ambientes de homologação e outras URLs que podem produzir conteúdo duplicado ou indesejado.

## Metadados e conteúdo

- Use um título único, conciso e descritivo por documento, uma meta description fiel ao conteúdo e um título principal que represente o assunto. Mantenha hierarquia semântica de headings, textos relevantes e relações entre páginas.
- Defina idioma do documento e, quando houver versões equivalentes por idioma ou região, URLs próprias e relações `hreflang` recíprocas e consistentes. Mantenha idioma, links, metadata e canonical alinhados à página.
- Configure Open Graph e X/Twitter cards pelo Laravel Head. Use títulos, descrições, URLs e imagens adequadas à página. Garanta que a mídia de compartilhamento esteja acessível no endereço publicado e que seus metadados não sejam sobrescritos ou duplicados.
- Use dados estruturados no formato JSON-LD quando a página se qualificar para os tipos aplicáveis. Descreva entidades e fatos realmente exibidos no conteúdo, seguindo as políticas do tipo de resultado. Valide o markup e preserve sua consistência com os dados atuais.
- Use imagens e textos alternativos relevantes e mantenha links internos úteis. Evite preenchimento artificial de palavras-chave e páginas genéricas sem valor próprio.

## Laravel e Inertia

- Use o HTML da resposta inicial de uma URL real para conferir os metadados gerados pelo Laravel Head. Verifique que a configuração de layout, middleware, branding e renderização resolva o título e metadados da página atual.
- Garanta que o conteúdo principal de páginas indexáveis seja acessível à renderização dos buscadores sem depender de clique, scroll ou autenticação. Prefira renderização no servidor onde apropriado e confira a resposta inicial, a hidratação e as visitas subsequentes do Inertia.
- Preserve paridade do conteúdo principal, headings, links e metadados na experiência móvel. Siga os critérios de desempenho e estabilidade visual de `allancraft-frontend`.

## Verificação

1. Solicite a URL pública diretamente e confira status, redirecionamentos, headers, `<html lang>`, `<title>`, description, canonical, robots, dados estruturados e links na resposta inicial conforme aplicável.
2. Abra a página no navegador em desktop e mobile. Confirme conteúdo, metadata, idioma e navegação após a renderização e após uma visita Inertia entre páginas, quando usada.
3. Inspecione sitemap, robots.txt, páginas ausentes, redirecionamentos importantes e variante canônica. Verifique se rotas privadas exigem autenticação.
4. Valide os tipos de dados estruturados relevantes com o Rich Results Test e use a inspeção de URL do Search Console quando o ambiente publicado estiver disponível. Revise os previews sociais e identifique recursos inacessíveis.
5. Meça o desempenho relevante com as ferramentas disponíveis. Use métricas de campo, quando disponíveis, para avaliar os Core Web Vitals e acompanhe indexação e erros de rastreamento após publicação.

## Referências oficiais

- [Laravel Head](https://laravel.com/docs/head) e [Inertia SSR](https://laravel.com/inertia/docs/server-side-rendering).
- [Google Search Central — SEO Starter Guide](https://developers.google.com/search/docs/fundamentals/seo-starter-guide), [JavaScript SEO](https://developers.google.com/search/docs/crawling-indexing/javascript/javascript-seo-basics) e [Mobile-first indexing](https://developers.google.com/search/docs/crawling-indexing/mobile/mobile-sites-mobile-first-indexing).
- [Canonicals](https://developers.google.com/search/docs/crawling-indexing/consolidate-duplicate-urls), [sitemaps](https://developers.google.com/search/docs/crawling-indexing/sitemaps/overview), [robots meta](https://developers.google.com/search/docs/crawling-indexing/robots-meta-tag) e [páginas localizadas](https://developers.google.com/search/docs/specialty/international/localized-versions).
- [Dados estruturados](https://developers.google.com/search/docs/appearance/structured-data/intro-structured-data), [Rich Results Test](https://search.google.com/test/rich-results) e [Google Search Console](https://search.google.com/search-console).
