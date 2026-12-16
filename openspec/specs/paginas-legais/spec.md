# paginas-legais

## Purpose

Páginas públicas em espanhol de Política de Privacidade, Termos de Serviço e Eliminação de
Dados, exigidas pela Meta (app/API) e pela Hotmart. Documentado em 16/12/2026 a partir dos
commits bbfc781 e 83ea334 (29/11/2026).

## Requirements

### Requirement: Três páginas legais publicadas
O site SHALL servir `/privacidad/`, `/terminos/` e `/eliminacion-de-datos/`, em espanhol,
indexáveis (`robots: index, follow`), com cabeçalho de navegação entre as três (a atual
marcada com `aria-current="page"`), data de última atualização e canais de contato
(e-mail, Instagram e Facebook da marca).

#### Scenario: Navegação entre páginas legais
- **WHEN** o visitante está em `/terminos/` e clica em "Eliminación de Datos"
- **THEN** abre `/eliminacion-de-datos/`, com esse item destacado no menu

### Requirement: Geração a partir dos corpos
As páginas em app/ SHALL ser geradas por `tools/legal/gen.sh`, que envolve cada
`tools/legal/<página>.body.html` no mesmo layout (título, estilos, menu, rodapé). Edições de
conteúdo MUST ser feitas no `.body.html` e regeneradas.

#### Scenario: Atualizar texto de privacidade
- **WHEN** alguém edita `tools/legal/privacidad.body.html` e roda `gen.sh`
- **THEN** `app/privacidad/index.html` é reescrito com o novo corpo

### Requirement: Procedimento de eliminação de dados
A página `/eliminacion-de-datos/` SHALL explicar que o usuário pede a eliminação por e-mail
ou mensagem direta no Instagram/Facebook com o texto "Eliminar mis datos", informando o
usuário e, se comprou, o e-mail usado na Hotmart; prazo de até 30 dias; o que é apagado, o
que pode ficar (obrigação legal, estatística anônima) e como apagar direto na Meta e na
Hotmart.

#### Scenario: Revisor da Meta confere a URL
- **WHEN** a URL de eliminação de dados é aberta
- **THEN** a página mostra as instruções de solicitação e o prazo de 30 dias

### Requirement: Termos de compra e garantia
Os termos SHALL declarar que os produtos são arquivos digitais entregues por e-mail ou área
de membros da Hotmart, que a cobrança é feita pela Hotmart em USD, e que o reembolso segue
o prazo da página de pagamento da Hotmart (mínimo de 7 dias).

#### Scenario: Pedido de reembolso
- **WHEN** o comprador lê a seção "Garantía y reembolso"
- **THEN** é orientado a usar a área de compras da Hotmart ou os canais de contato
