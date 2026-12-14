# Rastreamento de visitas e cliques

## Purpose

Medir visitas e cliques nos botões das landings, em tabela própria no Supabase e no Píxel da Meta.
Vale para `/`, `/landing-v2.html` e `/v3/`.

> Documentado em 12/12/2026 a partir do commit 83ea334; reconferido em 14/12/2026, sem mudança no código.
>
> Limites do que o código prova: a criação da tabela `cd_tracking` e suas regras de acesso não
> estão neste repositório, e não há tela de consulta dos dados. Vendas não são registradas aqui.

## Requirements

### Requirement: Registro de visita
Cada landing SHALL enviar um evento `pageview` para a tabela `cd_tracking` ao carregar, sem
deduplicar visitas repetidas.

#### Scenario: Página carregada
- **WHEN** uma landing termina de executar seu script
- **THEN** um evento `pageview` é enviado pela API REST do Supabase

### Requirement: Registro de clique nos botões
Cada landing SHALL enviar um evento `cta_click` quando um elemento com a classe `cta-btn` é clicado.
O evento não identifica qual botão foi clicado.

#### Scenario: Clique em comprar
- **WHEN** o visitante clica em um botão de compra
- **THEN** um evento `cta_click` é enviado e a navegação ao checkout segue sem esperar a resposta

#### Scenario: Botão interno da v3
- **WHEN** o visitante clica em um botão da v3 que só rola até a oferta
- **THEN** também é enviado `cta_click`, portanto na v3 esse número não equivale a idas ao checkout

#### Scenario: Link da garantia na v3
- **WHEN** o visitante clica no link da seção de garantia da v3
- **THEN** nenhum `cta_click` é enviado, porque o link não usa a classe `cta-btn`

### Requirement: Dados enviados no evento
Cada evento SHALL conter apenas `event`, `page`, `referrer` (nulo quando vazio) e `user_agent`. A
landing principal e a v2 enviam em `page` o caminho do endereço aberto; a v3 envia sempre `/v3/`.

#### Scenario: Visita sem origem
- **WHEN** o visitante abre `/` digitando o endereço
- **THEN** o evento leva `page` igual a `/` e `referrer` nulo

### Requirement: Falha de medição não afeta o visitante
O envio SHALL ignorar erros de rede sem nova tentativa e sem aviso na tela.

#### Scenario: Serviço indisponível
- **WHEN** o envio do evento falha por erro de rede
- **THEN** a página continua funcionando e o evento é perdido

### Requirement: Píxel da Meta nas landings
Cada landing SHALL carregar o script do Píxel da Meta e chamar `init` e `PageView`. Nenhum outro
evento do Píxel é disparado, nem no clique de compra.

> Atenção: o identificador passado ao `init` contém letras, e identificadores de Píxel da Meta são
> numéricos. O código não permite confirmar que a Meta recebe esses eventos.

#### Scenario: Carregamento da landing
- **WHEN** uma landing é aberta
- **THEN** a página carrega o script do Píxel e chama o evento `PageView`

### Requirement: Páginas legais sem medição
As páginas legais SHALL não carregar o Píxel da Meta nem enviar eventos para `cd_tracking`.

#### Scenario: Visita à política
- **WHEN** o visitante abre `/privacidad/`
- **THEN** nenhum evento de medição é enviado
