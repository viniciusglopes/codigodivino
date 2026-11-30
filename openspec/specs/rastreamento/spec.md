# rastreamento

## Purpose

Medir visitas e cliques nas landing pages para avaliar anúncios e conversão. Criado em 30/11/2026
mapeando os scripts de `app/index.html`, `app/landing-v2.html` e `app/v3/index.html`.

## Requirements

### Requirement: Meta Pixel PageView

As landing pages SHALL carregar o Meta Pixel, inicializá-lo e disparar o evento `PageView` ao abrir.
As páginas legais não carregam o pixel.

#### Scenario: Visita registrada na Meta

- **WHEN** o visitante abre `/`
- **THEN** o navegador carrega o script da Meta e envia `PageView`

### Requirement: Eventos gravados na tabela cd_tracking

As landing pages SHALL enviar, pelo navegador, um POST na API REST do Supabase para a tabela
`cd_tracking` com `event`, `page`, `referrer` (ou null) e `user_agent`, usando a chave anon pública e
`Prefer: return=minimal`; falhas de rede MUST ser ignoradas sem afetar a página. É enviado `pageview`
ao carregar e `cta_click` a cada clique em `.cta-btn`. Em `app/v3/index.html` o campo `page` é fixo
como `/v3/`; nas demais é `location.pathname`.

#### Scenario: Clique no CTA

- **WHEN** o visitante clica num botão `.cta-btn`
- **THEN** uma linha com `event = 'cta_click'` é enviada para `cd_tracking` antes da navegação ao checkout

#### Scenario: Supabase fora do ar

- **WHEN** o POST para `cd_tracking` falha
- **THEN** o erro é descartado e a página segue funcionando
