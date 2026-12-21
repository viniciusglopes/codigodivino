# hospedagem-estatica

## Purpose

Empacotar e servir o site como arquivos estáticos em um contêiner nginx.

Documentado em 20/12/2026 a partir do commit 83ea334.

## Requirements

### Requirement: Imagem estática
A imagem SHALL partir de `nginx:alpine`, copiar todo o conteúdo de `app/` para a raiz pública e
escutar HTTP na porta 80. HTTPS não é tratado no contêiner.

#### Scenario: Construção da imagem
- **WHEN** a imagem é construída
- **THEN** todo arquivo de `app/` fica acessível publicamente
- **AND** `tools/` e `openspec/` ficam fora da imagem

### Requirement: Rota desconhecida cai na página principal
O nginx SHALL procurar o arquivo, depois a pasta, e por fim responder com a página principal.

#### Scenario: Endereço inexistente
- **WHEN** o visitante acessa um caminho sem extensão estática que não existe
- **THEN** recebe o conteúdo da página principal, em vez de erro 404

### Requirement: Cache de arquivos estáticos
O nginx SHALL enviar validade de 30 dias e `Cache-Control` público e imutável para js, css, png,
jpg, jpeg, gif, ico, svg, woff2, woff e ttf.

#### Scenario: Imagem trocada com o mesmo nome
- **WHEN** uma imagem png ou jpg é substituída mantendo o nome
- **THEN** quem já visitou o site pode continuar vendo a anterior por até 30 dias

#### Scenario: Arquivos fora da regra
- **WHEN** o navegador pede uma página HTML ou imagem webp
- **THEN** a resposta não recebe esses cabeçalhos de cache longo

### Requirement: Compressão
O nginx SHALL ter gzip ligado para os tipos de texto configurados, a partir de 256 bytes.

#### Scenario: Página HTML
- **WHEN** um navegador que aceita gzip pede uma página HTML maior que 256 bytes
- **THEN** a resposta é enviada comprimida
