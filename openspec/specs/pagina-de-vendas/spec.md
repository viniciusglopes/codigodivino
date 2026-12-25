# pagina-de-vendas

Criado em 24/12/2026 a partir do código em origin/master (último commit 83ea334). Conferido de novo em 25/12/2026 (master sem commits novos; código idêntico).

## Purpose

Apresentar o infoproduto digital "Código Divino" em espanhol e levar o visitante ao
checkout da Hotmart. Existem três arquivos de página de vendas em `app/`:
`index.html` (página principal, servida em `/`), `landing-v2.html` (cópia anterior da
principal, ainda publicada) e `v3/index.html` (variante mais longa, servida em `/v3/`).

## Requirements

### Requirement: Página principal em espanhol com oferta e preço
A página `/` (`app/index.html`) SHALL ser servida com `lang="es"`, título e meta
description próprios, e SHALL exibir as seções: chamada principal ("Comprende la Biblia de
Principio a Fin"), dores do leitor, apresentação do produto, itens inclusos (com bônus),
depoimentos, perguntas frequentes, chamada final e rodapé. A oferta exibida MUST mostrar o
preço de US$ 6,90 com preço de referência riscado.

#### Scenario: Visitante abre a página principal
- **WHEN** o visitante acessa `/`
- **THEN** recebe a página em espanhol com a oferta de US$ 6,90 e os botões de compra

### Requirement: Botões de compra levam ao checkout da Hotmart
Todos os botões de compra (classe `cta-btn`) das páginas de vendas MUST apontar para o
mesmo link de checkout da Hotmart (produto `T105915431T`, `checkoutMode=10`). O site NÃO
processa pagamento nem entrega; isso ocorre inteiramente na Hotmart.

#### Scenario: Visitante clica em comprar
- **WHEN** o visitante clica em qualquer botão de compra
- **THEN** o navegador abre o checkout da Hotmart do produto

### Requirement: Botão flutuante de compra no celular
A página principal SHALL exibir um botão de compra fixo no rodapé da tela (`floatingCta`)
somente quando a rolagem passar de 600 px e a largura da janela for de até 600 px; fora
dessas condições o botão MUST ficar oculto.

#### Scenario: Rolagem no celular
- **WHEN** a janela tem até 600 px de largura e o visitante rola além de 600 px
- **THEN** o botão flutuante de compra aparece

#### Scenario: Computador
- **WHEN** a janela tem mais de 600 px de largura
- **THEN** o botão flutuante permanece oculto

### Requirement: Perguntas frequentes expansíveis
Cada item de perguntas frequentes (`faq-item`) SHALL alternar entre aberto e fechado ao ser
clicado, mostrando ou escondendo a resposta.

#### Scenario: Abrir uma pergunta
- **WHEN** o visitante clica numa pergunta fechada
- **THEN** a resposta é exibida; um novo clique a esconde

### Requirement: Rodapé com aviso Hotmart e links legais
O rodapé da página principal MUST conter a identificação "Codigo Divino | VINCULO DIGITAL
LTDA", o aviso de comercialização com apoio da Hotmart e links para `/privacidad/`,
`/terminos/` e `/eliminacion-de-datos/`.

#### Scenario: Visitante procura a política de privacidade
- **WHEN** o visitante clica em "Politica de Privacidad" no rodapé de `/`
- **THEN** é levado a `/privacidad/`

### Requirement: Variante v3 e cópia landing-v2
A página `/v3/` SHALL apresentar a mesma oferta de US$ 6,90 com seções adicionais (lista do
que o leitor vai dominar, para quem é o material, seção de audiolivro, resumo de valor
"Recibe todo esto hoy" e "Sobre Jesus Nos Guia"), botão flutuante no celular, perguntas
frequentes expansíveis e rolagem suave para âncoras internas. Estado atual: o rodapé de
`/v3/` e de `/landing-v2.html` tem os links "Politica de Privacidad" e "Terminos de Uso"
apontando para `#` (não levam às páginas legais).

#### Scenario: Visitante da v3 clica no link legal do rodapé
- **WHEN** o visitante clica em "Politica de Privacidad" no rodapé de `/v3/`
- **THEN** a página não navega para `/privacidad/` (o link aponta para `#`)
