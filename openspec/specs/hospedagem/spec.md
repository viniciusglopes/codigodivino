# Hospedagem do site estático

## Purpose

Servir os arquivos de `app/` por nginx em contêiner. Arquivos: `Dockerfile` e `nginx.conf`.

> Documentado em 12/12/2026 a partir do commit 83ea334; reconferido em 14/12/2026, sem mudança no código. HTTPS, domínio e disparo de deploy ficam
> fora deste repositório.

## Requirements

### Requirement: Imagem sem etapa de build
A imagem SHALL partir de `nginx:alpine`, copiar `app/` inteira para a raiz pública e escutar na
porta 80 para qualquer nome de host.

#### Scenario: Construção da imagem
- **WHEN** a imagem é construída
- **THEN** todo arquivo de `app/` fica público, e `tools/` e `openspec/` ficam de fora

### Requirement: Caminho inexistente cai na página principal
O servidor SHALL responder com `index.html` da raiz quando o caminho não corresponde a arquivo nem
pasta, exceto para as extensões tratadas pela regra de cache de estáticos.

#### Scenario: Endereço desconhecido
- **WHEN** o visitante abre um caminho que não existe, sem extensão de arquivo estático
- **THEN** recebe a landing principal, em vez de um erro 404

#### Scenario: Imagem PNG inexistente
- **WHEN** é pedido um arquivo `.png` que não existe
- **THEN** o servidor responde 404

### Requirement: Cache longo de estáticos
O servidor SHALL enviar validade de 30 dias e `Cache-Control: public, immutable` para js, css, png,
jpg, jpeg, gif, ico, svg, woff2, woff e ttf. HTML e WebP não entram nessa regra.

#### Scenario: Troca de imagem com o mesmo nome
- **WHEN** uma imagem PNG é substituída mantendo o nome do arquivo
- **THEN** quem já a tinha em cache pode continuar vendo a antiga por até 30 dias

### Requirement: Compressão
O servidor SHALL ter gzip ligado para HTML e os tipos de texto, CSS, JavaScript, JSON, XML e WOFF2
configurados, em respostas a partir de 256 bytes.

#### Scenario: Navegador aceita gzip
- **WHEN** um navegador que aceita gzip pede uma página HTML maior que 256 bytes
- **THEN** recebe a resposta comprimida
