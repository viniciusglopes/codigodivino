# STATUS do OpenSpec

## Histórico

- 20/12/2026: OpenSpec criado a partir do commit 83ea334, com 5 specs: pagina-de-vendas,
  pagina-de-vendas-v3, medicao-de-acessos, paginas-legais e hospedagem-estatica.
- 21/12/2026: sem commits novos na master. A documentação de 20/12 (branch
  openspec/auto-2026-12-20, não mesclada) foi trazida de novo e reconferida contra o código
  (83ea334, idêntico): preços, FAQ, links legais, medição e nginx batem. Nenhuma spec mudou.
- 22/12/2026: sem commits novos na master (ainda 83ea334). openspec/ recriado a partir da branch
  openspec/auto-2026-12-21, não mesclada, e reconferido: preços, checkout, FAQ (6 e 8), links
  legais, eventos de medição e Pixel batem. Nenhuma spec mudou. Sugestão: mesclar uma dessas
  branches na master para a rotina parar de recriar a pasta todo dia.
- 23/12/2026: sem commits novos na master (ainda 83ea334). openspec/ recriado a partir da branch
  openspec/auto-2026-12-22 (commit bc96970, não mesclado) e reconferido: preços (6,90/19,90/49,90),
  checkout, FAQ (6 e 8), links legais, eventos pageview/cta_click, Pixel e nginx batem. Nenhuma
  spec mudou. Continua a sugestão de mesclar uma dessas branches na master.

## Pontos a confirmar

- O identificador do Pixel da Meta contém letras e parece provisório. Confirmar o valor correto.
- `/v3/` e `/landing-v2.html` têm textos legais no rodapé que não abrem as páginas legais.
- Em `/v3/`, `cta_click` também conta botões que só rolam até a oferta, o que infla a métrica.
- As políticas de acesso da tabela `cd_tracking` não estão no repositório e não foram conferidas.
- `/v3/` promete audiobook e acesso vitalício, que a página principal não menciona.
