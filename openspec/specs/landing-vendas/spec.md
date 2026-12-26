# landing-vendas

## Purpose

Páginas de venda do Código Divino em espanhol: apresentam o material digital de estudo bíblico,
mostram preço, bônus, depoimentos, garantia e FAQ, e levam o visitante ao checkout da Hotmart.
Documentado em 26/12/2026 a partir do código de origin/master (último commit 83ea334).

## Requirements

### Requirement: Página principal na raiz
O site SHALL servir `app/index.html` na raiz `/`, em espanhol (`lang="es"`), com título e
meta description voltados a SEO (sem `noindex`), oferta por US$ 6,90 com preço "de" riscado
(US$ 19,90 e US$ 49,90 aparecem como referência) e seções de dor, apresentação, conteúdo
incluído, depoimentos, garantia de 7 dias e perguntas frequentes.

#### Scenario: Visitante abre a raiz
- **WHEN** o visitante acessa `/`
- **THEN** recebe a landing principal com a oferta de US$ 6,90 e os botões de compra

### Requirement: Botões de compra levam à Hotmart
Todo botão de compra (classe `cta-btn`) MUST apontar para o checkout externo da Hotmart
(`pay.hotmart.com`, com `checkoutMode=10`). O site não processa pagamento.

#### Scenario: Clique em comprar
- **WHEN** o visitante clica em um botão `cta-btn`
- **THEN** é levado ao checkout da Hotmart e o evento `cta_click` é registrado (ver spec `rastreamento`)

### Requirement: CTA flutuante no celular
A página principal e a `/v3/` SHALL exibir o CTA flutuante (`#floatingCta`) somente quando a
rolagem passa de 600 px e a largura da janela é de até 600 px; fora disso ele fica oculto.

#### Scenario: Rolagem no celular
- **WHEN** a janela tem até 600 px de largura e o visitante rola além de 600 px
- **THEN** o CTA flutuante aparece

#### Scenario: Desktop
- **WHEN** a janela tem mais de 600 px de largura
- **THEN** o CTA flutuante permanece oculto

### Requirement: Variantes de landing
O site SHALL manter duas variantes acessíveis por URL: `/landing-v2.html` (mesmo conteúdo da
raiz, sem os links do rodapé para as páginas legais) e `/v3/` (funil alternativo com US$ 6,90,
âncoras com rolagem suave e preços de referência US$ 24,50 e US$ 49,90). Ambas usam o mesmo
checkout Hotmart e o mesmo rastreamento.

#### Scenario: Acesso à v3
- **WHEN** o visitante acessa `/v3/`
- **THEN** recebe a variante v3 e o pageview é gravado com página `/v3/`

### Requirement: Rodapé com páginas legais
A página principal MUST ter no rodapé links para `/privacidad/`, `/terminos/` e
`/eliminacion-de-datos/`.

#### Scenario: Visitante procura a política
- **WHEN** o visitante clica em "Política de Privacidad" no rodapé da raiz
- **THEN** abre `/privacidad/`
