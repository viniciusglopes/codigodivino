# paginas-legais

## Purpose

Páginas legais em espanhol (Política de Privacidad, Términos de Servicio e Eliminación de Datos
del Usuario) da marca "Jesús nos Guía / Código Divino", usadas também para atender a Meta.
Criado em 01/12/2026 a partir dos commits bbfc781 e 83ea334.

## Requirements

### Requirement: Três páginas legais publicadas
O site SHALL servir `/privacidad/`, `/terminos/` e `/eliminacion-de-datos/`, cada uma com
`lang="es"`, `robots index, follow`, cabeçalho com a marca levando a `/`, navegação entre as três
(com `aria-current="page"` na atual) e data de "Última actualización".

#### Scenario: Navegar entre páginas legais
- **WHEN** o visitante abre `/terminos/`
- **THEN** vê o link "Términos de Servicio" marcado como atual e links para as outras duas páginas

### Requirement: Geração a partir dos corpos
As páginas legais MUST ser geradas por `tools/legal/gen.sh`, que junta um cabeçalho/estilo comum
ao conteúdo de `tools/legal/<pagina>.body.html` e grava `app/<pagina>/index.html`.

#### Scenario: Alterar texto legal
- **WHEN** o texto de `tools/legal/terminos.body.html` é editado e `gen.sh` é executado
- **THEN** `app/terminos/index.html` é reescrito com o novo conteúdo e o layout comum

### Requirement: Conteúdo mínimo
A Política de Privacidad SHALL cobrir responsável, dados coletados, finalidade, base legal,
compartilhamento, cookies, retenção, direitos, menores, contato e mudanças. Os Términos SHALL
cobrir produtos digitais, compra e pagamento, garantia e reembolso, licença de uso, uso das redes
sociais, limitação de responsabilidade, privacidade, contato e mudanças. As páginas SHALL exibir um
e-mail de contato.

#### Scenario: Visitante procura contato
- **WHEN** o visitante lê a seção de contato de qualquer página legal
- **THEN** encontra o e-mail de contato da marca

### Requirement: Pedido de eliminação de dados
A página `/eliminacion-de-datos/` SHALL explicar como pedir a eliminação (por e-mail ou mensagem
direta no Instagram/Facebook com o texto "Eliminar mis datos", informando usuário e e-mail da
compra na Hotmart), o prazo de até 30 dias, o que é apagado, o que pode ficar guardado por
obrigação legal ou como estatística anônima, e como apagar dados diretamente na Meta e na Hotmart.
O pedido é atendido manualmente; o site não tem formulário nem automação para isso.

#### Scenario: Usuário quer apagar seus dados
- **WHEN** o usuário abre `/eliminacion-de-datos/`
- **THEN** vê os passos para solicitar, o prazo de até 30 dias e os caminhos de exclusão no Centro de cuentas da Meta e no suporte da Hotmart
