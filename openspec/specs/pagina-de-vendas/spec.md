# pagina-de-vendas

## Purpose

Apresentar o Código Divino em espanhol e levar o visitante ao checkout da Hotmart. Cobre a
página principal (`app/index.html`, rota `/`) e sua cópia `app/landing-v2.html`.

Documentado em 20/12/2026 a partir do commit 83ea334.

## Requirements

### Requirement: Apresentação da oferta
A página principal SHALL apresentar, em espanhol, o material, seu conteúdo, os depoimentos, a
garantia de 7 dias e o preço de 6,90 USD, com 19,90 USD riscado no topo e na chamada final.

#### Scenario: Visitante abre a página principal
- **WHEN** o visitante acessa `/`
- **THEN** vê no topo o nome do produto, o preço de 6,90 USD e um botão de compra
- **AND** encontra abaixo os 5 materiais principais e os 5 bônus
- **AND** encontra 4 depoimentos, a garantia e as perguntas frequentes

#### Scenario: Comparação de valor na seção de oferta
- **WHEN** o visitante chega à seção com a lista de materiais
- **THEN** vê o valor de referência de 49,90 USD ao lado do preço de 6,90 USD

### Requirement: Compra pela Hotmart
Todos os botões de compra da página SHALL levar diretamente ao mesmo checkout da Hotmart. O site
MUST NOT coletar dados de pagamento.

#### Scenario: Clique em um botão de compra
- **WHEN** o visitante clica em qualquer botão de compra, inclusive o flutuante
- **THEN** o navegador abre o checkout da Hotmart na mesma aba

### Requirement: Botão de compra flutuante no celular
A página SHALL oferecer um botão de compra fixo no rodapé da janela em telas de até 600 px de
largura, controlado pela rolagem.

#### Scenario: Antes da primeira rolagem no celular
- **WHEN** a página abre em tela de até 600 px e ainda não houve rolagem
- **THEN** o botão flutuante já aparece, por regra de CSS

#### Scenario: Rolagem no celular
- **WHEN** o visitante rola a página em tela de até 600 px
- **THEN** o botão aparece se a posição passar de 600 px e some se for menor ou igual a 600 px

#### Scenario: Tela larga
- **WHEN** a tela tem mais de 600 px de largura
- **THEN** o botão flutuante não aparece

### Requirement: Perguntas frequentes expansíveis
A página SHALL listar 6 perguntas com a resposta recolhida, abrindo e fechando cada uma de forma
independente.

#### Scenario: Abrir e fechar uma pergunta
- **WHEN** o visitante clica em uma pergunta fechada
- **THEN** a resposta aparece e o sinal muda de "+" para "-"
- **AND** um novo clique recolhe a resposta, sem afetar as demais

### Requirement: Links legais no rodapé da página principal
O rodapé da página principal SHALL ter links para a política de privacidade, os termos de serviço
e a eliminação de dados.

#### Scenario: Acesso às páginas legais
- **WHEN** o visitante usa os links do rodapé em `/`
- **THEN** chega a `/privacidad/`, `/terminos/` ou `/eliminacion-de-datos/`

### Requirement: Cópia landing-v2
O site SHALL servir em `/landing-v2.html` uma cópia da página principal que difere apenas nos
links legais do rodapé. Nenhuma outra página do site aponta para ela.

#### Scenario: Rodapé da cópia
- **WHEN** o visitante abre `/landing-v2.html`
- **THEN** vê a mesma oferta da página principal
- **AND** os dois textos legais do rodapé apontam para `#`, sem abrir as páginas legais
