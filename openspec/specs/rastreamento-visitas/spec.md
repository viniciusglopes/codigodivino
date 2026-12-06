# rastreamento-visitas

## Purpose

Medir visitas e cliques de compra das landings, pelo Meta Pixel e por eventos
gravados no Supabase (tabela `cd_tracking`).
Documentado em 03/12/2026 a partir do código da master (commit 6b775bf e posteriores).

## Requirements

### Requirement: Meta Pixel na abertura da página
As três versões da landing SHALL carregar o Meta Pixel e enviar o evento
`PageView` ao abrir a página.

#### Scenario: Abertura da landing
- **WHEN** o visitante abre `/`, `/landing-v2.html` ou `/v3/`
- **THEN** o Pixel registra um `PageView`

### Requirement: Evento de visita no Supabase
Ao carregar, cada landing SHALL enviar um INSERT para `cd_tracking` (REST do
Supabase, chave pública anon embutida no HTML) com `event='pageview'`, `page`,
`referrer` (ou nulo) e `user_agent`. Em `/` e `/landing-v2.html` o campo `page`
é o caminho da URL (`location.pathname`); em `/v3/` o valor é fixo `'/v3/'`.
Falhas de rede MUST ser ignoradas sem afetar a página.

#### Scenario: Visita registrada
- **WHEN** a landing termina de carregar o script
- **THEN** uma linha `pageview` é inserida em `cd_tracking` com a página e o referrer

#### Scenario: Supabase fora do ar
- **WHEN** o INSERT falha
- **THEN** o erro é descartado e a página continua funcionando normalmente

### Requirement: Evento de clique em comprar
Cada clique em um botão `cta-btn` SHALL enviar um INSERT em `cd_tracking` com
`event='cta_click'`, além de seguir para o checkout.

#### Scenario: Clique no botão de compra
- **WHEN** o visitante clica em um botão de compra
- **THEN** uma linha `cta_click` é gravada em `cd_tracking`
