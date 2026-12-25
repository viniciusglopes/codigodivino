# rastreamento

Criado em 24/12/2026 a partir do código em origin/master (último commit 83ea334). Conferido de novo em 25/12/2026 (master sem commits novos; código idêntico).

## Purpose

Medir visitas e cliques de compra nas páginas de vendas, para a Meta (anúncios) e para uma
tabela própria no Supabase. Não há backend no repositório; tudo roda no navegador.

## Requirements

### Requirement: Meta Pixel registra PageView
As páginas de vendas (`/`, `/landing-v2.html`, `/v3/`) SHALL carregar o script do Meta
Pixel, inicializá-lo com o ID fixo no HTML e disparar o evento `PageView` ao carregar. As
páginas legais NÃO carregam o Pixel. Não há disparo de `InitiateCheckout` no código atual.

#### Scenario: Visita registrada na Meta
- **WHEN** a página de vendas é carregada
- **THEN** o Pixel envia `PageView`

### Requirement: Evento de visita gravado no Supabase
Ao carregar, cada página de vendas MUST enviar um POST para `/rest/v1/cd_tracking` do
projeto Supabase, autenticado com a chave anônima embutida no HTML, com os campos `event`
= `pageview`, `page`, `referrer` (ou nulo) e `user_agent`. Em `/` e `/landing-v2.html`,
`page` é `location.pathname`; em `/v3/`, `page` é fixo `/v3/`. Falhas de rede MUST ser
ignoradas silenciosamente, sem afetar a página.

#### Scenario: Visita com origem
- **WHEN** um visitante chega a `/` vindo de outro site
- **THEN** é gravado um registro `pageview` com `page` `/` e o `referrer` de origem

#### Scenario: Supabase indisponível
- **WHEN** o POST falha
- **THEN** o erro é descartado e a página continua funcionando

### Requirement: Clique de compra gravado no Supabase
Cada clique em botão `cta-btn` MUST gravar em `cd_tracking` um evento `cta_click` com os
mesmos campos do `pageview`, antes da navegação para a Hotmart.

#### Scenario: Clique no botão de compra
- **WHEN** o visitante clica num botão de compra
- **THEN** é enviado um registro `cta_click` para `cd_tracking`
