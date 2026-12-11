# Rastreamento

## Purpose

Registrar visitas e cliques das páginas de venda para medir o funil.
Documentado em 09/12/2026 a partir do commit 83ea334; conferido contra o código em 10/12/2026 e 11/12/2026 (mesmo commit).

## Requirements

### Requirement: Registro de visita
Cada página de venda SHALL enviar um evento `pageview` para a tabela `cd_tracking` do Supabase ao carregar, com os campos `event`, `page`, `referrer` e `user_agent`.

#### Scenario: Visita à página principal ou à landing-v2
- **WHEN** a página carrega
- **THEN** é enviado `pageview` com `page` igual ao caminho da URL, sem parâmetros de consulta
- **AND** `referrer` vai nulo quando o navegador não informa a origem

#### Scenario: Visita à v3
- **WHEN** a v3 carrega
- **THEN** é enviado `pageview` com `page` fixo em `/v3/`

### Requirement: Registro de clique
Cada clique em elemento com a classe `cta-btn` SHALL enviar um evento `cta_click` com os mesmos campos, sem identificar qual botão foi clicado.

#### Scenario: Clique em botão que só rola a página
- **WHEN** o visitante da v3 clica em um botão `cta-btn` que aponta para `#oferta`
- **THEN** também é registrado `cta_click`, igual ao de um botão de checkout

#### Scenario: Clique no link da garantia
- **WHEN** o visitante da v3 clica no link da seção de garantia, que usa a classe `cta-link`
- **THEN** nenhum evento é registrado

### Requirement: Falha silenciosa
Falha de rede no envio do evento MUST NOT interromper a navegação nem mostrar erro ao visitante.

#### Scenario: Supabase indisponível
- **WHEN** a chamada de rastreamento falha
- **THEN** o erro é ignorado e a página segue funcionando, sem nova tentativa

### Requirement: Chave pública no navegador
O envio SHALL usar no navegador somente a chave pública do Supabase, de papel `anon`.

#### Scenario: Envio de evento
- **WHEN** a página envia um evento
- **THEN** a requisição é autenticada com a chave de papel `anon` embutida no HTML

### Requirement: Código do Pixel da Meta
As páginas de venda SHALL carregar o script do Pixel da Meta e chamar `init` e `PageView`. O identificador presente no código contém letras, diferente do formato numérico usado pela Meta; o recebimento dos eventos não foi confirmado.

#### Scenario: Carregamento da página de venda
- **WHEN** a página de venda carrega
- **THEN** o script do Pixel é solicitado e `PageView` é chamado
- **AND** nenhum evento de compra ou de início de checkout é chamado pelo site

### Requirement: Páginas legais sem rastreamento
As páginas legais MUST NOT carregar o Pixel nem enviar eventos para `cd_tracking`.

#### Scenario: Visita a uma página legal
- **WHEN** o visitante abre `/privacidad/`, `/terminos/` ou `/eliminacion-de-datos/`
- **THEN** nenhum evento de rastreamento é enviado
