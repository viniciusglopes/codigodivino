# hospedagem

## Purpose

Como o site estático é empacotado e servido. Documentado em 26/12/2026 a partir do
`Dockerfile` e `nginx.conf` de origin/master.

## Requirements

### Requirement: Imagem nginx com a pasta app
O deploy SHALL usar a imagem `nginx:alpine`, copiando `app/` para a raiz do nginx e o
`nginx.conf` como configuração padrão, expondo a porta 80. A pasta `tools/` não vai para a imagem.

#### Scenario: Build da imagem
- **WHEN** a imagem é construída pelo Dockerfile
- **THEN** só o conteúdo de `app/` fica publicado

### Requirement: Fallback para a landing
O nginx MUST tentar o arquivo, depois o diretório, e por fim responder com `/index.html`
para qualquer caminho inexistente.

#### Scenario: Caminho desconhecido
- **WHEN** o visitante acessa uma URL que não existe
- **THEN** recebe a landing principal (sem 404)

### Requirement: Compressão e cache de estáticos
O nginx SHALL comprimir com gzip respostas de texto, CSS, JS, JSON, XML e woff2 acima de
256 bytes, e servir js, css, imagens e fontes com expiração de 30 dias e
`Cache-Control: public, immutable`. Arquivos `.webp` não entram na regra de cache longo.

#### Scenario: Imagem PNG
- **WHEN** o navegador pede um `.png`
- **THEN** a resposta vem com cache de 30 dias
