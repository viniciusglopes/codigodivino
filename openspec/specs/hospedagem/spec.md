# Hospedagem

## Purpose

Servir o site estático em contêiner nginx.
Documentado em 09/12/2026 a partir do commit 83ea334; conferido contra o código em 10/12/2026 e 11/12/2026 (mesmo commit).

## Requirements

### Requirement: Contêiner estático
A imagem Docker SHALL partir de `nginx:alpine`, copiar `app/` para a raiz do nginx e atender na porta 80, sem etapa de build e sem variáveis de ambiente próprias.

#### Scenario: Subida do contêiner
- **WHEN** o contêiner inicia
- **THEN** o conteúdo de `app/` é servido por HTTP na porta 80 para qualquer nome de host

### Requirement: Rota desconhecida cai na página principal
O nginx SHALL responder com a página principal quando o caminho não corresponde a arquivo nem a diretório e não termina em uma das extensões do bloco de cache.

#### Scenario: Caminho inexistente
- **WHEN** o visitante acessa um caminho que não existe, como `/qualquer-coisa`
- **THEN** recebe o conteúdo de `/index.html` com status 200

#### Scenario: Imagem inexistente
- **WHEN** é solicitado um arquivo `.png` que não existe
- **THEN** a resposta é 404

### Requirement: Cache de arquivos estáticos
O nginx SHALL enviar validade de 30 dias e `Cache-Control: public, immutable` para js, css, png, jpg, jpeg, gif, ico, svg, woff2, woff e ttf. Arquivos `.webp` e HTML não recebem essa regra.

#### Scenario: Imagem trocada com o mesmo nome
- **WHEN** um `.png` é substituído mantendo o nome
- **THEN** quem já visitou o site pode continuar vendo a versão antiga por até 30 dias

### Requirement: Compressão
O nginx SHALL ter gzip ativo para os tipos de texto, CSS, JavaScript, JSON e XML configurados, a partir de 256 bytes.

#### Scenario: Navegador aceita gzip
- **WHEN** um navegador com suporte a gzip solicita a página principal diretamente ao nginx
- **THEN** a resposta é enviada comprimida
