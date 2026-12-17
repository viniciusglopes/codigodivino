# landing-vendas

## Purpose

Páginas de venda do Código Divino em espanhol: apresentam o material, mostram preço e
garantia e levam o visitante ao checkout da Hotmart. Documentado em 16/12/2026 a partir do
código em origin/master (último commit 83ea334).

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
Todo botão de compra (classe `cta-btn`) SHALL apontar para o mesmo link de checkout da
Hotmart (produto T105915431T, `checkoutMode=10`). O site MUST NOT processar pagamento.

#### Scenario: Clique em comprar
- **WHEN** o visitante clica em qualquer `cta-btn`
- **THEN** o navegador abre o checkout da Hotmart

### Requirement: CTA flutuante no celular
A página SHALL mostrar o CTA flutuante (`#floatingCta`) apenas quando a rolagem passar de
600 px e a largura da janela for de até 600 px; caso contrário o MUST esconder.

#### Scenario: Rolagem no celular
- **WHEN** a janela tem 600 px ou menos e o visitante rola além de 600 px
- **THEN** o CTA flutuante aparece

#### Scenario: Desktop
- **WHEN** a janela tem mais de 600 px
- **THEN** o CTA flutuante fica oculto

### Requirement: Variante v3 da landing
O site SHALL servir em `/v3/` uma variante mais longa (seções extras "Para quien es", oferta
`#oferta`, "Sobre"), com o mesmo preço USD 6,90, o mesmo checkout e rolagem suave para links
âncora (`href="#..."`).

#### Scenario: Link âncora na v3
- **WHEN** o visitante clica num link `#oferta` na v3
- **THEN** a página rola suavemente até a seção, sem salto

### Requirement: Rodapé com links legais na principal
O rodapé de `/` SHALL linkar `/privacidad/`, `/terminos/` e `/eliminacion-de-datos/`.
Observação: app/landing-v2.html (cópia anterior da principal, acessível em `/landing-v2.html`)
ainda tem links legais apontando para `#`.

#### Scenario: Link de privacidade
- **WHEN** o visitante clica em "Politica de Privacidad" no rodapé de `/`
- **THEN** abre `/privacidad/`

### Requirement: Servidor estático com fallback
O nginx SHALL servir os arquivos de app/ com gzip, cache de 30 dias (`public, immutable`)
para js/css/imagens/fontes e MUST devolver /index.html para caminhos inexistentes.

#### Scenario: Caminho inexistente
- **WHEN** o visitante acessa um caminho que não existe
- **THEN** recebe a landing principal (sem 404)
