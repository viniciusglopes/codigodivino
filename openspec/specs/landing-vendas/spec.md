# landing-vendas

## Purpose

Página de vendas estática, em espanhol, do produto digital "Código Divino"
(material bíblico), que leva o visitante ao checkout da Hotmart. Existem três
versões no ar: `/` (app/index.html), `/landing-v2.html` e `/v3/`.
Documentado em 03/12/2026 a partir do código da master (último commit 83ea334).

## Requirements

### Requirement: Compra pelo checkout da Hotmart
As três versões SHALL levar ao mesmo produto no checkout da Hotmart
(`pay.hotmart.com`, parâmetro `checkoutMode=10`). Em `/` e `/landing-v2.html`
todos os botões `cta-btn` abrem o checkout. Em `/v3/` só abrem o checkout o
botão da caixa de oferta (`#cta-offer`), o do fim (`#cta-final`) e o flutuante.
O site MUST NOT processar pagamento por conta própria. (Corrigido em 07/12/2026
a partir do código 83ea334: antes constava que todo `cta-btn` da v3 ia à Hotmart.)

#### Scenario: Visitante clica em comprar
- **WHEN** o visitante clica em um botão `cta-btn` de `/` ou `/landing-v2.html`, ou no botão da oferta, do fim ou flutuante de `/v3/`
- **THEN** o navegador abre o checkout da Hotmart do produto Código Divino

### Requirement: Botões da v3 que levam à oferta
Em `/v3/`, os dois primeiros botões `cta-btn` (topo e depois da lista de
conteúdos) e o link `cta-link` da garantia SHALL rolar suavemente até a caixa
de oferta (`#oferta`), sem sair da página. (Acrescentado em 07/12/2026 a partir
do código 83ea334.)

#### Scenario: Clique no botão do topo da v3
- **WHEN** o visitante clica no botão do topo de `/v3/`
- **THEN** a página rola até a caixa de oferta e o checkout não é aberto

### Requirement: Oferta e preço exibidos
A landing principal (`/`) SHALL exibir o preço promocional de US$ 6,90 com o
preço de referência riscado (US$ 19,90 nas caixas de preço do topo e do fim, e
US$ 49,90 na caixa de oferta do meio); a `/landing-v2.html` SHALL exibir os
mesmos valores. A `/v3/` SHALL exibir US$ 6,90 com US$ 49,90 riscado e cita os
bônus como "valor $24,50". O texto informa pagamento na moeda local e acesso
imediato. (Completado em 05/12/2026: v2 e bônus da v3, conferidos no código 83ea334.)

#### Scenario: Leitura do preço
- **WHEN** o visitante chega à caixa de preço
- **THEN** vê o valor promocional de US$ 6,90 e o valor antigo riscado

### Requirement: Botão flutuante no celular
As três versões SHALL ter um botão de compra flutuante (`#floatingCta`) para
janelas de até 600 px de largura. Pelo CSS ele já aparece ao abrir a página; a
partir do primeiro evento de rolagem, o script o mostra só quando a rolagem
passa de 600 px e o esconde abaixo disso. (Corrigido em 08/12/2026 a partir do
código 83ea334: antes constava que ele só aparecia depois de 600 px.)

#### Scenario: Abertura no celular
- **WHEN** a página abre no topo em tela de até 600 px, antes de qualquer rolagem
- **THEN** o botão flutuante está visível

#### Scenario: Início da rolagem no celular
- **WHEN** o visitante começa a rolar e ainda está a até 600 px do topo
- **THEN** o botão flutuante é escondido

#### Scenario: Rolagem no celular
- **WHEN** a tela tem até 600 px de largura e o visitante rola além de 600 px
- **THEN** o botão flutuante de compra aparece

#### Scenario: Computador
- **WHEN** a tela tem mais de 600 px de largura
- **THEN** o botão flutuante permanece oculto

### Requirement: Perguntas frequentes em acordeão
As três versões (`/`, `/landing-v2.html` e `/v3/`) SHALL ter perguntas
frequentes em acordeão: clicar em um item (`faq-item`) abre ou fecha a resposta.
(Corrigido em 04/12/2026: antes constava só na v3; o código da master 83ea334
tem o acordeão nas três.)

#### Scenario: Abrir pergunta
- **WHEN** o visitante clica em uma pergunta fechada
- **THEN** a resposta é exibida; um novo clique a esconde

### Requirement: Rodapé com páginas legais
A landing principal (`/`) SHALL ter no rodapé links para `/privacidad/`,
`/terminos/` e `/eliminacion-de-datos/`. A `/landing-v2.html` e a `/v3/` têm
no rodapé apenas "Politica de Privacidad" e "Terminos de Uso", ambos apontando
para `#` (sem destino). (Corrigido em 04/12/2026 a partir do código 83ea334.)

#### Scenario: Acesso à política pela landing
- **WHEN** o visitante clica em "Politica de Privacidad" no rodapé de `/`
- **THEN** abre a página `/privacidad/`

### Requirement: Hospedagem estática com fallback
O site SHALL ser servido pelo nginx com `index.html` como página padrão e
qualquer caminho inexistente SHALL devolver a landing principal
(`try_files $uri $uri/ /index.html`). Arquivos de imagem, fontes, CSS e JS
SHALL ter cache público de 30 dias e o texto SHALL ser comprimido com gzip.

#### Scenario: Caminho inexistente
- **WHEN** alguém acessa uma URL que não corresponde a arquivo nem pasta
- **THEN** recebe o conteúdo da landing principal

#### Scenario: Imagem estática
- **WHEN** o navegador pede um arquivo `.png`, `.jpg`, `.css` ou `.js`
- **THEN** a resposta vem com expiração de 30 dias e `Cache-Control: public, immutable`
