# rastreamento

## Purpose

Medição de visitas e cliques nas landings: Meta Pixel no navegador e gravação própria de
eventos no Supabase. Documentado em 16/12/2026 a partir do código em origin/master (83ea334);
corrigido em 19/12/2026 no mesmo commit.

## Requirements

### Requirement: Meta Pixel com PageView
As landings (`/`, `/v3/`, `/landing-v2.html`) SHALL carregar o Meta Pixel e disparar
`PageView` ao abrir. No código atual não há evento `InitiateCheckout` nos botões, e o ID
passado em `fbq('init', ...)` não é numérico (ver STATUS.md).

#### Scenario: Abertura da landing
- **WHEN** a página carrega
- **THEN** `fbq('track', 'PageView')` é chamado

### Requirement: Eventos próprios na tabela cd_tracking
As landings SHALL enviar via POST ao REST do Supabase, tabela `cd_tracking`, usando a chave
pública anon embutida no HTML, um registro com `event`, `page`, `referrer` e `user_agent`:
`pageview` ao carregar e `cta_click` a cada clique em `cta-btn`. Falha de rede MUST ser
ignorada silenciosamente, sem afetar a navegação. Em `/` e `/landing-v2.html`, `page` é
`location.pathname`; na v3 é fixo `/v3/`. Na v3, `cta_click` também conta os `cta-btn` que só rolam
até `#oferta`, portanto MUST NOT ser lido como clique de checkout. O link `cta-link` da garantia
na v3 não é registrado.

#### Scenario: Clique no CTA
- **WHEN** o visitante clica num `cta-btn`
- **THEN** um registro `cta_click` é enviado à `cd_tracking` e o link segue normalmente (checkout, ou `#oferta` nos dois primeiros botões da v3)

#### Scenario: Supabase fora do ar
- **WHEN** o POST falha
- **THEN** o erro é descartado e a página segue funcionando
