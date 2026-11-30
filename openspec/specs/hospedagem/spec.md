# hospedagem

## Purpose

Servir o conteúdo estático de `app/` em contêiner nginx. Criado em 30/11/2026 a partir de
`Dockerfile` e `nginx.conf`.

## Requirements

### Requirement: Contêiner nginx com app estático

A imagem SHALL ser baseada em `nginx:alpine`, copiar `app/` para `/usr/share/nginx/html/`, usar
`nginx.conf` como configuração padrão e expor a porta 80.

#### Scenario: Build da imagem

- **WHEN** a imagem é construída a partir do `Dockerfile`
- **THEN** todos os arquivos de `app/`, incluindo as páginas legais, ficam disponíveis na raiz do site

### Requirement: Fallback de rotas e cache

O nginx SHALL responder com `$uri`, depois `$uri/` e, se nada existir, `/index.html`; MUST ativar gzip
para texto, CSS, JS, JSON, XML e woff2 acima de 256 bytes; e MUST aplicar `expires 30d` com
`Cache-Control: public, immutable` a arquivos js, css, imagens e fontes.

#### Scenario: Rota inexistente

- **WHEN** o visitante acessa um caminho que não existe em `app/`
- **THEN** recebe a landing page principal (`/index.html`)

#### Scenario: Rota de diretório

- **WHEN** o visitante acessa `/terminos/`
- **THEN** o nginx entrega `app/terminos/index.html`
