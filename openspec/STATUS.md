# STATUS — openspec do codigodivino

Capacidades: landing-vendas, rastreamento, paginas-legais.

## Pontos em aberto (precisam do Vinicius)
- Meta Pixel: o ID em `fbq('init', ...)` nas landings não é numérico; o commit f91c16b citava
  outro ID. O PageView provavelmente não chega à Meta. O evento InitiateCheckout (commit 1cd9061)
  não existe mais no código atual.
- `/v3/` e `/landing-v2.html` seguem publicados com links legais para `#`.
- Na v3, `cta_click` mistura cliques que só rolam até `#oferta` com cliques no checkout.
- RLS da tabela `cd_tracking` no Supabase não é verificável por este repositório.

## Histórico
- 16/12/2026: openspec criado (init + config.yaml + 3 specs) a partir de origin/master 83ea334. Sem commits nas últimas 24h.
- 17/12/2026: a branch openspec/auto-2026-12-16 não foi mesclada na master; openspec recriado na master 83ea334 com o mesmo conteúdo (código idêntico, fatos-chave reconferidos). Sem commits nas últimas 24h.
- 18/12/2026: branch openspec/auto-2026-12-17 também não foi mesclada; openspec recriado na master 83ea334 com o mesmo conteúdo (código idêntico; Pixel não numérico, sem InitiateCheckout, links `#` na v2, CTA 600 px, preços e checkout reconferidos). Sem commits nas últimas 24h.
- 19/12/2026: branch openspec/auto-2026-12-18 também não foi mesclada; openspec recriado na master 83ea334 e corrigido após releitura do código: CTAs da v3 que levam a `#oferta`, links legais `#` também na v3, 404 para estáticos inexistentes, alcance real do `cta_click`. Sem commits nas últimas 24h.
