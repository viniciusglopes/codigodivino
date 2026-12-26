# paginas-legais

## Purpose

Páginas públicas de Política de Privacidade, Termos de Serviço e Eliminação de Dados, em
espanhol, exigidas pela Meta (app/API) e pela venda via Hotmart. Documentado em 26/12/2026 a
partir dos commits bbfc781 e 83ea334.

## Requirements

### Requirement: Três páginas legais publicadas
O site SHALL servir `/privacidad/`, `/terminos/` e `/eliminacion-de-datos/`, em espanhol,
indexáveis (`robots: index, follow`), com cabeçalho da marca, navegação entre as três
(a página atual marcada com `aria-current="page"`) e rodapé com o domínio jesusnosguia.com.
O texto informa data de atualização de 29/11/2026 e um e-mail de contato.

#### Scenario: Navegação entre páginas legais
- **WHEN** o visitante está em `/terminos/` e clica em "Eliminación de Datos"
- **THEN** abre `/eliminacion-de-datos/` com esse item destacado na navegação

### Requirement: Geração a partir dos corpos
Os arquivos `app/<pagina>/index.html` MUST ser gerados por `tools/legal/gen.sh`, que envolve
cada `tools/legal/<pagina>.body.html` com o mesmo cabeçalho, estilo e rodapé. Alterar o texto
legal exige editar o `.body.html` e rodar o script; editar o HTML gerado à mão será
sobrescrito na próxima geração.

#### Scenario: Atualizar a política
- **WHEN** o `.body.html` da política é alterado e `gen.sh` é executado
- **THEN** `app/privacidad/index.html` é regenerado com o novo corpo e o layout padrão

### Requirement: Conteúdo de eliminação de dados
A página de eliminação SHALL explicar como pedir a exclusão (e-mail ou mensagem direta no
Instagram/Facebook com "Eliminar mis datos"), o prazo de até 30 dias, o que é apagado, o que
pode ficar guardado por obrigação legal ou como estatística anônima, e como excluir dados
diretamente na Meta e na Hotmart.

#### Scenario: Usuário pede exclusão
- **WHEN** o usuário lê `/eliminacion-de-datos/`
- **THEN** encontra o passo a passo, o prazo de 30 dias e os canais de contato
