# hospedagem-estatica

Criado em 24/12/2026 a partir do código em origin/master (último commit 83ea334). Conferido de novo em 25/12/2026 (master sem commits novos; código idêntico).

## Purpose

Empacotar e servir o site como arquivos estáticos em um contêiner nginx.

## Requirements

### Requirement: Imagem Docker com nginx
O `Dockerfile` SHALL usar `nginx:alpine`, copiar `app/` para a raiz web do nginx, instalar
`nginx.conf` como configuração padrão e expor a porta 80. Não há etapa de build.

#### Scenario: Construção da imagem
- **WHEN** a imagem é construída a partir do repositório
- **THEN** o contêiner serve o conteúdo de `app/` na porta 80

### Requirement: Fallback para a página principal
O nginx MUST responder `index.html` do diretório quando existir e, para qualquer caminho
inexistente, MUST servir `/index.html` (página de vendas principal) em vez de 404.

#### Scenario: Caminho inexistente
- **WHEN** o visitante acessa um caminho que não existe em `app/`
- **THEN** recebe a página de vendas principal

### Requirement: Compressão e cache de arquivos estáticos
O nginx SHALL ativar gzip (mínimo 256 bytes) para texto, CSS, JS, JSON, XML e woff2, e MUST
enviar `expires 30d` com `Cache-Control: public, immutable` para js, css, imagens, ícones e
fontes. Arquivos HTML não recebem esse cache longo.

#### Scenario: Imagem servida com cache
- **WHEN** o navegador pede um `.png` do site
- **THEN** a resposta vem com validade de 30 dias e `Cache-Control: public, immutable`
