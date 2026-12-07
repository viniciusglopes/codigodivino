# paginas-legais

## Purpose

Páginas legais em espanhol (Política de Privacidad, Términos de Servicio e
Eliminación de Datos del Usuario), exigidas pela Meta e pela Hotmart, geradas a
partir de um molde único.
Documentado em 03/12/2026 a partir dos commits bbfc781 e 83ea334.

## Requirements

### Requirement: Três páginas legais publicadas
O site SHALL servir `/privacidad/`, `/terminos/` e `/eliminacion-de-datos/`,
cada uma com cabeçalho da marca (link para `/`), menu entre as três páginas
com a atual marcada (`aria-current="page"`), conteúdo e rodapé
"Código Divino · Jesús nos Guía · jesusnosguia.com". As páginas são indexáveis
(`robots: index, follow`).

#### Scenario: Navegação entre páginas legais
- **WHEN** o visitante está em `/terminos/`
- **THEN** o menu mostra as três páginas com "Términos de Servicio" destacada

### Requirement: Geração pelo script gen.sh
As páginas legais SHALL ser produzidas por `tools/legal/gen.sh`, que junta o
molde HTML comum com `tools/legal/<pagina>.body.html` e grava em
`app/<pagina>/index.html`. Alterações de texto MUST ser feitas no `.body.html`
e o script rodado de novo; editar só o HTML gerado se perde na próxima geração.

#### Scenario: Atualizar a política
- **WHEN** o texto de `privacidad.body.html` muda e o `gen.sh` é executado
- **THEN** `app/privacidad/index.html` é regravado com o novo texto no mesmo molde

### Requirement: Contato por e-mail nas páginas legais
Cada página legal SHALL trazer um e-mail de contato clicável (`mailto:`).

#### Scenario: Contato
- **WHEN** o visitante clica no e-mail de contato
- **THEN** o cliente de e-mail abre com o endereço preenchido

### Requirement: Pedido de eliminação de dados
A página `/eliminacion-de-datos/` SHALL explicar que o pedido é feito por
e-mail ou mensagem direta no Instagram ou Facebook da página com o texto
"Eliminar mis datos", informando o usuário e, se houve compra, o e-mail usado na
Hotmart, com prazo de até 30 dias e aviso ao concluir. O pedido é atendido
manualmente; o site não tem formulário nem automação para isso.

#### Scenario: Usuário pede exclusão
- **WHEN** o usuário segue as instruções da página
- **THEN** a equipe confirma e apaga os dados em até 30 dias, de forma manual
