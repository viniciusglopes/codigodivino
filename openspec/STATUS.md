# STATUS — openspec do codigodivino

Capacidades: landing-vendas, rastreamento, paginas-legais.

## Pontos em aberto (precisam do Vinicius)
- Meta Pixel: o ID em `fbq('init', ...)` nas landings não é numérico; o commit f91c16b citava
  outro ID. O PageView provavelmente não chega à Meta. O evento InitiateCheckout (commit 1cd9061)
  não existe mais no código atual.
- `app/landing-v2.html` segue publicado com links legais para `#`.
- RLS da tabela `cd_tracking` no Supabase não é verificável por este repositório.

## Histórico
- 16/12/2026: openspec criado (init + config.yaml + 3 specs) a partir de origin/master 83ea334. Sem commits nas últimas 24h.
