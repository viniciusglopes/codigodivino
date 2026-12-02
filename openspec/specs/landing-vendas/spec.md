# landing-vendas

## Purpose

Páginas de venda do produto digital "Código Divino", em espanhol, que apresentam a oferta e
levam o visitante ao checkout da Hotmart. Existem três variantes no código: `/` (`app/index.html`,
principal), `/v3/` (`app/v3/index.html`, funil mais longo) e `/landing-v2.html` (cópia anterior
da principal). Criado em 01/12/2026 a partir do estado da master (commit 83ea334).

## Requirements

### Requirement: Oferta com preço e garantia
As páginas de venda SHALL exibir o pacote (ebooks versículo por versículo, devocional de 30 dias
de oração e 5 bônus), o valor "se vendido separadamente" de $49,90 USD, o preço de oferta de
$6,90 USD e a garantia incondicional de 7 dias.

#### Scenario: Visitante abre a página principal
- **WHEN** o visitante acessa `/`
- **THEN** vê o preço riscado de $19,90 USD ao lado de $6,90 USD, o valor total de $49,90 USD e a garantia de 7 dias

#### Scenario: Visitante abre a variante v3
- **WHEN** o visitante acessa `/v3/`
- **THEN** vê o preço de $6,90 USD contra o valor de $49,90 USD, os bônus avaliados em $24,50, e seções extras ("Para quien es", audiobook em MP3, acesso vitalício, perguntas frequentes)

### Requirement: Checkout na Hotmart
Os botões de compra (classe `cta-btn`) MUST levar ao checkout do produto na Hotmart; o site não
processa pagamento nem coleta dados de compra. Em `/v3/`, dois CTAs (`href="#oferta"`) rolam suavemente
até a seção `#oferta`, e os demais vão à Hotmart.

#### Scenario: Clique em comprar
- **WHEN** o visitante clica em um botão de compra que aponta para a Hotmart
- **THEN** é levado ao link de checkout da Hotmart com `checkoutMode=10`

#### Scenario: CTA interno na v3
- **WHEN** o visitante clica em um CTA com `href="#oferta"` em `/v3/`
- **THEN** a página rola suavemente até a seção da oferta

### Requirement: CTA flutuante no celular
As páginas `/`, `/v3/` e `/landing-v2.html` SHALL mostrar um botão de compra flutuante
(`#floatingCta`) apenas em telas de até 600 px de largura e depois de rolar mais de 600 px
(`/landing-v2.html` incluída em 02/12/2026, conferido na master 83ea334).

#### Scenario: Rolagem no celular
- **WHEN** a largura da janela é até 600 px e o visitante rola além de 600 px
- **THEN** o CTA flutuante aparece; ao voltar para cima ou em tela maior ele some

### Requirement: Depoimentos com foto
As páginas `/`, `/v3/` e `/landing-v2.html` SHALL exibir depoimentos com foto de perfil servida
de `app/img/testimonios/` (`/landing-v2.html` incluída em 02/12/2026).

#### Scenario: Seção de depoimentos
- **WHEN** o visitante chega à seção "Lo que dicen quienes ya..."
- **THEN** vê os cartões de depoimento com nome, país, estrelas e foto

### Requirement: Links legais no rodapé
A página principal `/` SHALL ter no rodapé links para `/privacidad/`, `/terminos/` e
`/eliminacion-de-datos/`. Hoje `/v3/` não tem esses links e `/landing-v2.html` aponta para `#`.

#### Scenario: Rodapé da principal
- **WHEN** o visitante clica em "Politica de Privacidad" no rodapé de `/`
- **THEN** abre `/privacidad/`
