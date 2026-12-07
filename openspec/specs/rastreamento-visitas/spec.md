# rastreamento-visitas

## Purpose

Medir visitas e cliques de compra das landings, pelo Meta Pixel e por eventos
gravados no Supabase (tabela `cd_tracking`).
Documentado em 03/12/2026 a partir do código da master (commit 6b775bf e posteriores).

## Requirements

### Requirement: Meta Pixel na abertura da página
As três versões da landing SHALL carregar o script do Meta Pixel e chamar
`fbq('init')` e `fbq('track', 'PageView')` ao abrir a página. As páginas legais
não carregam o Pixel. Observação de 07/12/2026 (código 83ea334): o identificador
passado ao `init` nas três versões contém letras, e identificadores de Pixel da
Meta são numéricos; o recebimento dos eventos pela Meta não está confirmado.

#### Scenario: Abertura da landing
- **WHEN** o visitante abre `/`, `/landing-v2.html` ou `/v3/`
- **THEN** a página chama o Pixel com o evento `PageView`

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
`event='cta_click'`, sem impedir a ação do botão. Em `/v3/` isso inclui os dois
botões que só rolam até a oferta, então `cta_click` da v3 não equivale a ida ao
checkout; o link `cta-link` da garantia não gera evento. (Corrigido em
07/12/2026 a partir do código 83ea334.)

#### Scenario: Clique no botão de compra
- **WHEN** o visitante clica em um botão `cta-btn`
- **THEN** a página envia uma linha `cta_click` para `cd_tracking`

#### Scenario: Botão da v3 que rola até a oferta
- **WHEN** o visitante clica no botão do topo de `/v3/`
- **THEN** a página envia `cta_click`, mesmo sem abrir o checkout
