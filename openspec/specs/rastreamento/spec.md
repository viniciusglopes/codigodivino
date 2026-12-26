# rastreamento

## Purpose

Medir visitas e cliques de compra nas landings, pelo Meta Pixel e por uma tabela própria no
Supabase. Documentado em 26/12/2026 a partir do código de origin/master (último commit 83ea334).

## Requirements

### Requirement: Meta Pixel com PageView
As páginas `/`, `/landing-v2.html` e `/v3/` SHALL carregar o Meta Pixel (`fbevents.js`),
inicializá-lo e disparar `PageView` ao abrir. O código atual não dispara `InitiateCheckout`
(o commit 1cd9061 adicionou esse evento, mas ele não está mais no HTML).

#### Scenario: Abertura da landing
- **WHEN** a landing carrega no navegador
- **THEN** o Pixel registra `PageView`

### Requirement: Registro em cd_tracking
As landings MUST enviar um POST para a REST do Supabase na tabela `cd_tracking`, com a chave
pública (anon) embutida no HTML, contendo `event`, `page`, `referrer` (ou nulo) e
`user_agent`, usando `Prefer: return=minimal`. Falhas de rede são ignoradas em silêncio e não
afetam a página. A raiz e a v2 gravam `page` como `location.pathname`; a v3 grava sempre `/v3/`.

#### Scenario: Pageview
- **WHEN** a landing carrega
- **THEN** é enviado um registro com `event` = `pageview`

#### Scenario: Clique de compra
- **WHEN** o visitante clica em um botão `cta-btn`
- **THEN** é enviado um registro com `event` = `cta_click`

#### Scenario: Supabase fora do ar
- **WHEN** o POST falha
- **THEN** o erro é descartado e o visitante segue normalmente para o checkout

### Requirement: Sem dado pessoal no rastreamento
O rastreamento SHALL NOT coletar nome, e-mail ou dado de pagamento; só página, referrer,
user agent e tipo de evento.

#### Scenario: Conteúdo do registro
- **WHEN** um evento é gravado
- **THEN** o corpo contém apenas `event`, `page`, `referrer` e `user_agent`
