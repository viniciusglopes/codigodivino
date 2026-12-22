# medicao-de-acessos

## Purpose

Registrar visitas e cliques em botões nas páginas de venda (`/`, `/landing-v2.html` e `/v3/`),
gravando direto do navegador na tabela `cd_tracking` do Supabase e acionando o Pixel da Meta.

Documentado em 20/12/2026 a partir do commit 83ea334 (medição criada em 6b775bf). A definição da
tabela e suas políticas de acesso não estão no repositório.

## Requirements

### Requirement: Registro de visita
Cada página de venda SHALL gravar um evento `pageview` em `cd_tracking` a cada carregamento, com
`event`, `page`, `referrer` e `user_agent`.

#### Scenario: Página de venda carregada
- **WHEN** o visitante carrega uma página de venda
- **THEN** o navegador envia um evento `pageview`
- **AND** `referrer` vai nulo quando não há página de origem

#### Scenario: Identificação da página
- **WHEN** o evento é enviado
- **THEN** `page` leva o caminho da URL em `/` e `/landing-v2.html`
- **AND** leva o valor fixo `/v3/` na versão 3

### Requirement: Registro de clique em botão
Cada página de venda SHALL gravar um evento `cta_click` quando o visitante clica em um elemento da
classe `cta-btn`. O evento não informa qual botão foi clicado.

#### Scenario: Clique em botão de compra
- **WHEN** o visitante clica em um botão que leva à Hotmart
- **THEN** o navegador envia um evento `cta_click`

#### Scenario: Botões de rolagem na versão 3
- **WHEN** o visitante clica em `/v3/` em um botão que só rola até a oferta
- **THEN** também é enviado um `cta_click`, igual ao dos botões de checkout

#### Scenario: Link da garantia na versão 3
- **WHEN** o visitante clica no link da seção de garantia de `/v3/`
- **THEN** nenhum `cta_click` é enviado, pois o link usa a classe `cta-link`

### Requirement: Falha de medição não afeta o visitante
O site SHALL ignorar falhas de rede no envio dos eventos, sem aviso e sem nova tentativa.

#### Scenario: Supabase inacessível
- **WHEN** o envio de um evento falha na rede
- **THEN** a página segue funcionando e o evento se perde

### Requirement: Acesso ao banco com chave pública
As páginas MUST usar no navegador apenas a chave de papel `anon` do Supabase, visível no
código-fonte. A proteção dos dados depende das políticas de acesso do banco.

#### Scenario: Envio de evento
- **WHEN** o navegador grava um evento
- **THEN** a chamada usa a chave pública e pede resposta sem o registro gravado

### Requirement: Pixel da Meta
Cada página de venda SHALL carregar o script do Pixel da Meta e chamar o evento `PageView`. Não há
evento de clique ou de compra enviado ao Pixel por este site. O identificador no código contém
letras, e o funcionamento na Meta não foi confirmado.

#### Scenario: Carregamento com Pixel
- **WHEN** uma página de venda é carregada
- **THEN** o script da Meta é solicitado e `PageView` é chamado, sem pedido de consentimento

### Requirement: Páginas legais sem medição
As páginas legais MUST NOT carregar o Pixel nem gravar eventos em `cd_tracking`.

#### Scenario: Visita a uma página legal
- **WHEN** o visitante abre `/privacidad/`, `/terminos/` ou `/eliminacion-de-datos/`
- **THEN** nenhum evento de medição é enviado
