# rastreamento

## Purpose

Medição de visitas e cliques nas páginas de venda, feita no navegador. Criado em 01/12/2026 a
partir do estado da master (commit 83ea334; tracking introduzido no commit 6b775bf).

## Requirements

### Requirement: Meta Pixel
As páginas de venda (`/`, `/v3/`, `/landing-v2.html`) SHALL carregar o Meta Pixel e disparar o
evento `PageView` ao abrir.

#### Scenario: Abertura da página
- **WHEN** a página de venda carrega
- **THEN** o script do Pixel é inicializado e envia `PageView`

### Requirement: Eventos na tabela cd_tracking
As páginas de venda SHALL gravar eventos na tabela `cd_tracking` de um projeto Supabase via POST
REST com a chave anônima pública, enviando `event`, `page`, `referrer` e `user_agent`. Falhas de
envio MUST ser ignoradas sem afetar a página.

#### Scenario: Visita registrada
- **WHEN** a página carrega
- **THEN** é enviado um evento `pageview` com o caminho da página (em `/v3/` o valor é fixo `'/v3/'`) e o referrer, ou nulo

#### Scenario: Clique em CTA registrado
- **WHEN** o visitante clica em um elemento `.cta-btn`
- **THEN** é enviado um evento `cta_click` antes da navegação para a Hotmart

#### Scenario: Supabase indisponível
- **WHEN** o POST para `cd_tracking` falha
- **THEN** o erro é descartado (`catch`) e a página continua funcionando
