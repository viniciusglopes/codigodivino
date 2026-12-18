# rastreamento

## Purpose

Medição de visitas e cliques nas landings: Meta Pixel no navegador e gravação própria de
eventos no Supabase. Documentado em 16/12/2026 a partir do código em origin/master (83ea334).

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
ignorada silenciosamente, sem afetar a navegação. Na principal `page` é `location.pathname`;
na v3 é fixo `/v3/`.

#### Scenario: Clique no CTA
- **WHEN** o visitante clica num `cta-btn`
- **THEN** um registro `cta_click` é enviado à `cd_tracking` e o checkout abre normalmente

#### Scenario: Supabase fora do ar
- **WHEN** o POST falha
- **THEN** o erro é descartado e a página segue funcionando
