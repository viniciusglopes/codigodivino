# hospedagem

## Purpose

Como o site é empacotado e servido. Criado em 01/12/2026 a partir do `Dockerfile` e do
`nginx.conf` da master (commit 83ea334).

## Requirements

### Requirement: Imagem nginx estática
O site SHALL ser servido por uma imagem `nginx:alpine` que copia `app/` para a raiz do nginx e
expõe a porta 80, sem etapa de build.

#### Scenario: Build da imagem
- **WHEN** a imagem Docker é construída
- **THEN** todo o conteúdo de `app/` fica disponível na raiz do site

### Requirement: Fallback para a página principal
Para caminhos que não são arquivos estáticos com extensão conhecida, o nginx MUST tentar o arquivo,
depois o diretório, e por fim servir `/index.html`.

#### Scenario: Caminho inexistente
- **WHEN** o visitante acessa um caminho que não existe, como `/qualquer`
- **THEN** recebe a página principal `/index.html`

#### Scenario: Imagem inexistente
- **WHEN** é pedido um `.png`/`.jpg`/`.css`/`.js` etc. que não existe
- **THEN** o nginx responde 404, pois o bloco de estáticos não tem fallback

### Requirement: Compressão e cache
O nginx SHALL ativar gzip para texto, CSS, JS, JSON, XML e woff2 acima de 256 bytes, e SHALL
servir estáticos (js, css, imagens, fontes) com `expires 30d` e `Cache-Control: public, immutable`.

#### Scenario: Estático em cache
- **WHEN** o navegador baixa uma imagem do site
- **THEN** a resposta vem com cache público imutável de 30 dias
