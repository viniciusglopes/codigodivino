# paginas-legais

## Purpose

Publicar, em espanhol, as páginas de Política de Privacidad, Términos de Servicio e Eliminación de
Datos del Usuario do Código Divino (exigidas por Meta e Hotmart), geradas a partir de corpos HTML
versionados. Criado em 30/11/2026 a partir dos commits bbfc781 e 83ea334.

## Requirements

### Requirement: Três páginas legais publicadas como rotas estáticas

O site SHALL servir as páginas `/privacidad/`, `/terminos/` e `/eliminacion-de-datos/`, cada uma em
`app/<rota>/index.html`, em espanhol (`lang="es"`), com `meta robots` "index, follow", título no
formato "<Título> | Código Divino" e data "Última actualización: 29 de noviembre de 2026".

#### Scenario: Visitante abre a política de privacidade

- **WHEN** o visitante acessa `/privacidad/`
- **THEN** o nginx entrega `app/privacidad/index.html` com o título "Política de Privacidad | Código Divino"

### Requirement: Cabeçalho comum com navegação entre as páginas legais

Cada página legal SHALL ter um cabeçalho com a marca "Código Divino" linkando para `/` e uma navegação
com os três links legais, marcando a página atual com `aria-current="page"`, e um rodapé
"Código Divino · Jesús nos Guía · jesusnosguia.com".

#### Scenario: Página atual destacada

- **WHEN** o visitante está em `/terminos/`
- **THEN** só o link "Términos de Servicio" da navegação tem `aria-current="page"`

### Requirement: Geração a partir de tools/legal

As páginas SHALL ser geradas por `tools/legal/gen.sh`, que envolve cada `tools/legal/<rota>.body.html`
com o mesmo cabeçalho, estilo e rodapé e grava em `app/<rota>/index.html`. Alterações de texto MUST
ser feitas no `.body.html` e o script reexecutado; os HTML gerados ficam versionados no repositório.

#### Scenario: Texto legal alterado

- **WHEN** o operador edita `tools/legal/terminos.body.html` e roda `tools/legal/gen.sh`
- **THEN** `app/terminos/index.html` é reescrito com o novo corpo e o script imprime "ok"

### Requirement: Conteúdo da Política de Privacidad

A política SHALL declarar Código Divino, operado pela Vínculo Digital, como responsável; listar os
dados coletados (navegação no site sem nome nem e-mail, dados de compra recebidos da Hotmart sem dados
de cartão, interações em Instagram/Facebook via API oficial da Meta, Píxel de Meta); finalidades; base
legal; compartilhamento (Hotmart, Meta, provedores de infraestrutura); cookies; retenção das
estatísticas de navegação por até 24 meses; direitos do titular; público maior de 18 anos; e uma seção
de contato.

#### Scenario: Visitante procura por quanto tempo guardam a navegação

- **WHEN** o visitante lê a seção 7 de `/privacidad/`
- **THEN** encontra que as estatísticas de navegação são guardadas por até 24 meses

### Requirement: Conteúdo dos Términos de Servicio

Os termos SHALL descrever o produto como arquivos digitais entregues por e-mail ou na área de membros
da Hotmart, pagamento processado pela Hotmart com preços em USD, garantia de reembolso no prazo da
página de pagamento da Hotmart (mínimo 7 dias), licença pessoal e intransferível, regras de uso das
redes sociais, limitação de responsabilidade, links para privacidade e eliminação de dados e contato.

#### Scenario: Comprador quer reembolso

- **WHEN** o comprador lê a seção 4 de `/terminos/`
- **THEN** é orientado a usar a área de compras da Hotmart ou os canais de contato da seção 9

### Requirement: Instruções de eliminação de dados

A página de eliminação SHALL explicar como pedir a remoção dos dados (mensagem "Eliminar mis datos" por
e-mail, DM no Instagram ou mensagem na página do Facebook, informando usuário e, se comprou, o e-mail da
Hotmart), o prazo de até 30 dias, o que é eliminado, o que pode permanecer (obrigação legal e
estatísticas anônimas) e como remover dados diretamente na Meta e na Hotmart.

#### Scenario: Usuário pede eliminação

- **WHEN** o usuário segue as instruções de `/eliminacion-de-datos/`
- **THEN** sabe que deve enviar "Eliminar mis datos" por um dos canais e que a eliminação ocorre em até 30 dias

### Requirement: Contato por e-mail nas páginas legais

Desde o commit 83ea334 (atualizado em 30/11/2026), as três páginas SHALL oferecer um link `mailto:` para
o e-mail de contato do projeto, além do Instagram e da página do Facebook: na seção de contato da
política (seção 10) e dos termos (seção 9), e no passo 1 da página de eliminação.

#### Scenario: Visitante quer contato por e-mail

- **WHEN** o visitante abre a seção de contato de `/privacidad/` ou `/terminos/`
- **THEN** vê a linha "Correo:" com link `mailto:` seguida de Instagram e Facebook
