---
name: allancraft-vueuse
description: Aproveita profundamente VueUse para utilidades reativas, armazenamento no navegador, eventos, DOM, responsividade, operações assíncronas, temporização, sensores e outros recursos Vue sem reinventar implementações.
---

# VueUse

## Escolha e implementação

Antes de criar um composable ou implementar reatividade sobre uma API do navegador, consulte os recursos nativos de Vue e o catálogo do VueUse. Prefira a função existente de VueUse que resolva o requisito. Use um composable próprio para a composição de lógica de domínio ou para integrar recursos que as funções existentes não cobrem.

Quando o projeto adotar Front Awesome, consulte `allancraft-frontend` para aparência, idioma, fuso horário, moeda, localização e formatação. Use os mecanismos compartilhados do pacote nessas responsabilidades; aplique armazenamento VueUse somente ao estado que pertence ao navegador e ainda não possui uma fonte de verdade estabelecida.

1. Confirme a versão instalada de `@vueuse/core` e de eventuais complementos. Consulte a skill oficial `vueuse-functions` e identifique a função pelo objetivo e categoria. Ela inclui um catálogo de funções com arquivos individuais de uso e tipos na pasta `references`, nomeados pela função.
2. Leia a referência da função escolhida, verifique os parâmetros, tipos, disponibilidade e retorno. Se a documentação importada for de uma versão diferente, consulte a [documentação da versão compatível](https://vueuse.org/functions.html) ou os tipos do pacote instalado.
3. Importe a função diretamente do pacote indicado e integre-a ao fluxo reativo do componente ou composable. Preserve os contratos do projeto, a inicialização, a limpeza de listeners e timers, e o comportamento em SSR quando aplicável.
4. Respeite quais funções exigem outra dependência ou escolha explícita. Antes de adicionar novos pacotes ou abstrações, verifique as alternativas já disponíveis.

## Procurar por problema

Use esta tabela como entrada para o catálogo oficial. Consulte os detalhes individuais para toda função selecionada.

| Necessidade | Exemplos de funções | Decisão |
| --- | --- | --- |
| Persistir estado local e filtros do browser | `useLocalStorage`, `useSessionStorage`, `useStorage`, `useStorageAsync` | Escolha o ciclo de vida e o storage adequados; preserve tipos, defaults, chaves e escopo de usuário/projeto. |
| Estado compartilhado ou sincronizado | `createGlobalState`, `createSharedComposable`, `syncRef`, `useVModel`, `useToggle`, `useRefHistory` | Use somente quando há um estado realmente compartilhado ou uma necessidade de histórico. |
| Eventos, atalhos e foco | `useEventListener`, `onClickOutside`, `onKeyStroke`, `useFocus`, `useActiveElement` | Prefira listeners com ciclo de vida gerenciado e considere acessibilidade. |
| DOM, layout e responsividade | `useElementSize`, `useResizeObserver`, `useIntersectionObserver`, `useElementVisibility`, `useWindowSize`, `useBreakpoints`, `useMediaQuery` | Use classes CSS para layout; use reatividade no script quando os dados realmente alterarem comportamento. |
| Scroll, listas e paginação | `useScroll`, `useInfiniteScroll`, `useVirtualList`, `useOffsetPagination` | Use paginação do servidor e Dapter/Inertia quando a listagem depender do backend. Use helpers locais para comportamento do browser. |
| Debounce, throttle e watchers | `useDebounceFn`, `useThrottleFn`, `watchDebounced`, `watchThrottled`, `refDebounced` | Escolha o controle adequado ao evento ou à frequência necessária. Evite duplicar timers. |
| Async, requisições e conexões | `useAsyncState`, `useFetch`, `useWebSocket`, `useEventSource`, `useOnline`, `useNetwork` | Respeite Inertia, Mosaicast e Laravel Echo como mecanismos primários quando a comunicação pertencer a eles. Use VueUse quando houver uma necessidade de browser ou integração que esses mecanismos não cubram. |
| Navegador e preferências do usuário | `useClipboard`, `useTitle`, `useDocumentVisibility`, `usePreferredDark`, `useColorMode`, `useFullscreen` | Reutilize branding, formatadores e Laravel Head para responsabilidades que já são centralizadas. |
| Tempo e controle de intervalos | `useIntervalFn`, `useTimeoutFn`, `useNow`, `useTimestamp`, `useDateFormat`, `useTimeAgo` | Verifique timezone e origem do dado; use formatadores do projeto para regras de negócio. |
| Sensores, dispositivos e mídia | `useGeolocation`, `usePermission`, `useMediaControls`, `useUserMedia`, `useBattery` | Verifique suporte, permissões e fallback em ambientes que não ofereçam a API do navegador. |
| Animação e interação | `useTransition`, `useRafFn`, `useDraggable`, `useMouse`, `useSwipe` | Prefira CSS/Tailwind e os componentes existentes quando atendem. |
| Arrays, reatividade e utilitários | `useArrayFilter`, `useArrayMap`, `computedAsync`, `reactify`, `useMemoize` | Use funções nativas Vue/JavaScript quando já forem suficientes; consulte VueUse para comportamento adicional. |
| Componentes e integrações | `createReusableTemplate`, `useTemplateRefsList`, funções de `@vueuse/integrations`, Router, RxJS, Motion, Math, Sound e outros add-ons | Consulte a categoria de add-ons do catálogo quando o problema exigir APIs especializadas. Utilize as dependências presentes no projeto. |

## Armazenamento do navegador

Use `useLocalStorage` para estado local que deve sobreviver ao fechamento da página, `useSessionStorage` para estado restrito à sessão da aba e `useStorage` quando precisar escolher o mecanismo de armazenamento. Defina valores padrão tipados, chaves estáveis e comportamento para valores antigos ou ausentes. Proteja dados sensíveis e mantenha as permissões, os dados canônicos e as decisões de negócio no servidor. Observe SSR, sincronização entre abas e mudanças de identidade do usuário quando pertinentes.
