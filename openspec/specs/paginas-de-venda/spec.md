# Páginas de venda

## Purpose

Apresentar o Código Divino em espanhol e levar o visitante ao checkout da Hotmart.
Documentado em 09/12/2026 a partir do commit 83ea334; conferido contra o código em 10/12/2026 e 11/12/2026 (mesmo commit).

## Requirements

### Requirement: Página principal com oferta
A rota `/` SHALL apresentar o produto em espanhol com preço de US$ 6,90, 5 materiais principais, 5 bônus, depoimentos, garantia de 7 dias e perguntas frequentes.

#### Scenario: Visitante abre a página principal
- **WHEN** o visitante acessa `/`
- **THEN** vê o preço de US$ 6,90 ao lado do preço riscado de US$ 19,90 no topo e na chamada final
- **AND** vê o preço riscado de US$ 49,90 na seção do que está incluído

### Requirement: Compra pela Hotmart
Os botões de compra da página principal SHALL abrir o checkout da Hotmart na mesma aba. O site MUST NOT coletar dados de pagamento.

#### Scenario: Clique em comprar na página principal
- **WHEN** o visitante clica em qualquer botão de compra de `/`
- **THEN** o navegador segue para o checkout do produto em `pay.hotmart.com`

### Requirement: Variação v3
A rota `/v3/` SHALL oferecer uma variação da página de venda em tema claro, com o mesmo preço de US$ 6,90 e o mesmo checkout, acrescentando audiobook em MP3, acesso vitalício, seção de público e seção sobre a marca.

#### Scenario: Chamadas iniciais levam à oferta
- **WHEN** o visitante clica no botão do topo, no botão da lista de conteúdos ou no link da garantia
- **THEN** a página rola suavemente até a seção `#oferta`, sem sair do site

#### Scenario: Compra na v3
- **WHEN** o visitante clica no botão da oferta, da chamada final ou da barra flutuante
- **THEN** o navegador segue para o checkout da Hotmart

### Requirement: Cópia landing-v2 acessível
O arquivo `/landing-v2.html` SHALL continuar acessível com o mesmo conteúdo da página principal, exceto a linha de links legais do rodapé.

#### Scenario: Acesso direto à landing-v2
- **WHEN** o visitante acessa `/landing-v2.html`
- **THEN** vê a mesma oferta da página principal
- **AND** os links legais do rodapé apontam para `#`

### Requirement: Barra de compra flutuante no celular
As páginas de venda SHALL controlar por rolagem uma barra fixa de compra no rodapé em telas de até 600 px de largura.

#### Scenario: Antes da primeira rolagem no celular
- **WHEN** a página abre em tela de até 600 px e ainda não houve rolagem
- **THEN** a barra aparece, pela regra de CSS

#### Scenario: Rolagem no celular
- **WHEN** o visitante rola a página em tela de até 600 px
- **THEN** a barra aparece se a posição passar de 600 px e some caso contrário

#### Scenario: Tela maior
- **WHEN** a tela tem mais de 600 px de largura
- **THEN** a barra fica oculta

### Requirement: Perguntas frequentes expansíveis
As respostas das perguntas frequentes SHALL começar fechadas e alternar a cada clique, de forma independente entre si.

#### Scenario: Abrir uma pergunta
- **WHEN** o visitante clica em uma pergunta fechada
- **THEN** a resposta dela aparece e as demais não mudam

### Requirement: Links legais no rodapé
O rodapé da página principal SHALL apontar para `/privacidad/`, `/terminos/` e `/eliminacion-de-datos/`. Na v3 os links de privacidade e termos SHALL permanecer como marcadores `#`, sem destino.

#### Scenario: Link legal na página principal
- **WHEN** o visitante clica em um link legal do rodapé de `/`
- **THEN** abre a página legal correspondente

#### Scenario: Link legal na v3
- **WHEN** o visitante clica em um link legal do rodapé de `/v3/`
- **THEN** nenhuma página legal é aberta
