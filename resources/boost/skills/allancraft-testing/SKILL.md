---
name: allancraft-testing
description: Desenvolve e comprova comportamentos com test-first, testes de regressão, isolamento, verificações de qualidade e CI. Use antes de implementar funcionalidades, corrigir bugs, alterar contratos, escrever testes ou validar mudanças.
---

# Testes e verificação

## Ferramentas e execução

- Use Artisan Toolbox Maintainer como orquestrador de testes e checks nos projetos que o utilizam. Consulte `maintainer-development`, a configuração e os scripts reais do projeto para executar Pest, Pint, Larastan, Rector, Vitest e os checks de Vite+/Oxc pertinentes.
- Use Pest em novos testes Laravel e consulte `testing-best-practices` do Boost e as referências da versão instalada. Preserve a convenção dos testes existentes. Para testes Vue e TypeScript, use Vitest pela integração de testes do Vite+ e consulte `node_modules/vite-plus/AGENTS.md` quando disponível.
- Use os checks configurados pelo Maintainer como ponto de entrada local e no CI. Confirme as opções disponíveis na versão instalada, inclusive o modo estrito para checks obrigatórios e os filtros de ferramentas para verificações focadas. Confira se todas as ferramentas esperadas executaram efetivamente.

## Test-first

Adote test-first como fluxo padrão para novos comportamentos e correções com um caminho de teste viável. Consulte `tdd` do pstack para regressões e `principle-test-behavior-not-implementation` para o desenho dos testes.

1. Identifique o contrato observável e os testes existentes mais próximos. Para bugs, reproduza o problema e consulte `principle-fix-root-causes`.
2. Escreva um teste focado no comportamento esperado antes de alterar sua implementação. Execute-o para confirmar que falha pelo motivo correto.
3. Implemente o comportamento em uma unidade pequena e coerente. Execute o teste novamente e confirme que passa. Melhorias internas podem seguir com o teste verde.
4. Repita para cada comportamento relevante e execute os checks próximos à mudança. Consulte `principle-sequence-verifiable-units` em alterações de múltiplas etapas.

Quando um teste automatizado exigir infraestrutura desproporcional ou mocks frágeis, use a verificação executável mais próxima, como reprodução no navegador, integração focada ou comando reproduzível. Registre por que o teste anterior à implementação foi impraticável. Para alterações exclusivamente visuais, use o fluxo de validação em `allancraft-frontend`.

## Escolha e desenho dos testes

- Priorize Feature Tests que exercitem a entrada pública da aplicação, incluindo HTTP, ações de usuário, autorização, validação, respostas e persistência. Use Unit Tests para regras de negócio e algoritmos que possam ser avaliados isoladamente. Use Vitest para comportamento de componentes, composables e lógica TypeScript.
- Cubra os caminhos de sucesso e os modos de falha relevantes para o contrato alterado. Considere autorização, limites, transações, repetição, concorrência e integração quando aplicáveis. Use datasets para casos que compartilham o mesmo comportamento.
- Escreva as descrições dos testes em inglês, no vocabulário do domínio. Determine os resultados esperados a partir do requisito e verifique efeitos observáveis. Preserve a validade dos testes quando os detalhes internos forem refatorados.
- Use factories e fixtures representativos. Isole relógio, aleatoriedade, filas, armazenamento, e-mail e APIs externas com as ferramentas de teste nativas quando necessário. Exercite a integração real quando o comportamento depender dela; valide os fakes contra o contrato da dependência.
- Para novos projetos PostgreSQL, prefira o banco de integração PostgreSQL isolado e descartável, com migrações reais e isolamento entre execuções. Preserve a infraestrutura de testes dos projetos existentes. Garanta a independência dos testes em relação aos dados e serviços de produção.
- Priorize cobertura de comportamentos críticos e regressões relevantes. Use métricas de cobertura como diagnóstico e cumpra os limites definidos pelo projeto. Evite testes redundantes, asserts tautológicos e snapshots que capturem detalhes internos sem valor para o contrato.

## Evidência de entrega

- Consulte `principle-prove-it-works`. Execute as verificações que exercitam o resultado real, incluindo o teste focado e os checks configurados pertinentes. Para interfaces, execute também a verificação no navegador de `allancraft-frontend`.
- Informe o teste que falhou antes da correção ou implementação, o resultado depois da mudança e os checks de regressão executados. Se a falha anterior não pôde ser comprovada, identifique a verificação alternativa e seus limites.
