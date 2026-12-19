# landing-vendas

## Purpose

Páginas de venda do Código Divino em espanhol: apresentam o material, mostram preço e
garantia e levam o visitante ao checkout da Hotmart. Documentado em 16/12/2026 a partir do
código em origin/master (último commit 83ea334); corrigido em 19/12/2026 no mesmo commit.

## Requirements

### Requirement: Página principal de vendas
O site SHALL servir em `/` (app/index.html) a landing principal em espanhol com as seções:
hero, dores do público, apresentação do produto, conteúdo incluído, depoimentos, garantia de
7 dias, perguntas frequentes e chamada final. O preço anunciado MUST ser USD 6,90, exibido
contra preços "de" riscados (USD 19,90 e USD 49,90).

#### Scenario: Visitante abre a raiz
- **WHEN** o visitante acessa `/`
- **THEN** recebe app/index.html com título "Codigo Divino - Comprende la Biblia como Nunca Antes", meta description e sem noindex

### Requirement: Botões de compra levam ao checkout Hotmart
Em `/` e `/landing-v2.html`, todo `cta-btn` SHALL apontar para o mesmo link de checkout da
Hotmart (produto T105915431T, `checkoutMode=10`). Em `/v3/`, os dois primeiros `cta-btn` (hero
e fim da lista de conteúdo) SHALL levar à seção `#oferta`, e os da oferta, da chamada final e o
flutuante ao checkout. O site MUST NOT processar pagamento.

#### Scenario: Clique em comprar
- **WHEN** o visitante clica em qualquer `cta-btn` de `/`
- **THEN** o navegador abre o checkout da Hotmart

#### Scenario: Botão do topo na v3
- **WHEN** o visitante clica no `cta-btn` do hero de `/v3/`
- **THEN** a página rola até `#oferta`, sem abrir o checkout

### Requirement: CTA flutuante no celular
As landings (`/`, `/v3/` e `/landing-v2.html`) SHALL mostrar o CTA flutuante (`#floatingCta`) apenas quando a rolagem passar de
600 px e a largura da janela for de até 600 px; caso contrário MUST escondê-lo. A
avaliação acontece a cada evento de rolagem.

#### Scenario: Rolagem no celular
- **WHEN** a janela tem 600 px ou menos e o visitante rola além de 600 px
- **THEN** o CTA flutuante aparece

#### Scenario: Desktop
- **WHEN** a janela tem mais de 600 px
- **THEN** o CTA flutuante fica oculto

### Requirement: Variante v3 da landing
O site SHALL servir em `/v3/` uma variante mais longa (faixa de urgência, "Para quien es",
audiobook, números, oferta `#oferta`, "Sobre"), com o mesmo preço USD 6,90 (riscado só
USD 49,90), o mesmo checkout e rolagem suave para links âncora (`href="#..."`).

#### Scenario: Link âncora na v3
- **WHEN** o visitante clica num link `#oferta` na v3
- **THEN** a página rola suavemente até a seção, sem salto

### Requirement: Rodapé com links legais na principal
O rodapé de `/` SHALL linkar `/privacidad/`, `/terminos/` e `/eliminacion-de-datos/`.
Observação: em `/v3/` e em `/landing-v2.html` (cópia da principal que só difere dela nessa linha
do rodapé) os links "Politica de Privacidad" e "Terminos de Uso" ainda apontam para `#`, e não há
link de eliminação de dados.

#### Scenario: Link de privacidade
- **WHEN** o visitante clica em "Politica de Privacidad" no rodapé de `/`
- **THEN** abre `/privacidad/`

#### Scenario: Link legal na v3
- **WHEN** o visitante clica em "Politica de Privacidad" no rodapé de `/v3/`
- **THEN** nenhuma página legal é aberta

### Requirement: Servidor estático com fallback
O nginx SHALL servir os arquivos de app/ com gzip, cache de 30 dias (`public, immutable`)
para js/css/imagens/fontes e MUST devolver /index.html para caminhos inexistentes, exceto os que
terminam nessas extensões estáticas (js, css, png, jpg, jpeg, gif, ico, svg, woff2, woff, ttf),
que não têm fallback.

#### Scenario: Caminho inexistente
- **WHEN** o visitante acessa um caminho que não existe e sem extensão estática
- **THEN** recebe a landing principal (sem 404)

#### Scenario: Arquivo estático inexistente
- **WHEN** é pedido um `.png` ou `.js` que não existe
- **THEN** o nginx responde 404
