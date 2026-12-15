# Landing v3

## Purpose

Versão alternativa da página de vendas, com fundo claro e funil mais longo, servida em `/v3/` ao
mesmo tempo que a principal. Não há divisão automática de tráfego entre as versões.
Arquivo: `app/v3/index.html`.

> Documentado em 12/12/2026 a partir do commit 83ea334; reconferido em 14/12/2026, sem mudança no código.

## Requirements

### Requirement: Página alternativa em endereço próprio
O sistema SHALL servir a versão 3 em `/v3/`. A página raiz não aponta para ela.

#### Scenario: Acesso à v3
- **WHEN** o visitante acessa `/v3/`
- **THEN** vê a versão de fundo claro, com a faixa "OFERTA ESPECIAL" fixa no topo durante a rolagem

### Requirement: Funil com oferta concentrada
A página SHALL apresentar o conteúdo antes do preço: os botões do destaque e da seção de
aprendizado, e o link da garantia, levam à seção `#oferta`. Os botões da oferta, da chamada final e
o flutuante levam ao checkout da Hotmart.

#### Scenario: Botão do destaque
- **WHEN** o visitante clica em "YA DECIDI — QUIERO COMPRENDER LA BIBLIA"
- **THEN** a página rola suavemente até a seção de oferta, sem sair do site

#### Scenario: Botão da oferta
- **WHEN** o visitante clica em "ACCEDER AL CODIGO DIVINO — $6,90"
- **THEN** o navegador segue para o checkout da Hotmart

### Requirement: Conteúdo próprio da v3
Além dos 10 materiais da landing principal, a página SHALL anunciar audiobook completo em MP3 e
acesso vitalício, e SHALL incluir as seções "para quem é" e "sobre", 6 depoimentos e 8 perguntas
frequentes expansíveis.

#### Scenario: Itens da oferta
- **WHEN** o visitante chega em "Recibe todo esto hoy"
- **THEN** vê ebook, 5 bônus, audiobook em MP3, acesso vitalício e garantia de 7 dias

### Requirement: Preço exibido na v3
A página SHALL exibir US$ 6,90 com US$ 49,90 riscado nos dois blocos de preço.

#### Scenario: Blocos de preço
- **WHEN** o visitante vê a oferta e a chamada final
- **THEN** ambos mostram US$ 49,90 riscado e US$ 6,90

### Requirement: Botão flutuante da v3 no celular
A página SHALL mostrar o botão de compra flutuante somente com rolagem acima de 600 px e janela de
até 600 px de largura.

#### Scenario: Celular com rolagem
- **WHEN** a janela tem até 600 px de largura e o visitante rola mais de 600 px
- **THEN** o botão "ACCEDER POR $6,90" aparece

### Requirement: Links legais da v3 sem destino
O rodapé da v3 SHALL exibir "Politica de Privacidad" e "Terminos de Uso" com destino `#`. Este é o
comportamento atual: as páginas legais existem, mas a v3 ainda não aponta para elas.

#### Scenario: Clique em link legal
- **WHEN** o visitante clica em um link legal no rodapé de `/v3/`
- **THEN** a navegação é cancelada pelo script de rolagem e nenhuma página legal é aberta
