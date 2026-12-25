# paginas-legais

Criado em 24/12/2026 a partir do código em origin/master (commits bbfc781 e 83ea334). Conferido de novo em 25/12/2026 (master sem commits novos; código idêntico).

## Purpose

Publicar, em espanhol, Política de Privacidade, Termos de Serviço e instruções de exclusão
de dados do usuário (exigências da Meta e da Hotmart), com e-mail de contato.

## Requirements

### Requirement: Três páginas legais publicadas
O site SHALL servir `/privacidad/` ("Política de Privacidad"), `/terminos/` ("Términos de
Servicio") e `/eliminacion-de-datos/` ("Eliminación de Datos del Usuario"), todas com
`lang="es"`, `robots` `index, follow`, data de última atualização (29/11/2026), navegação
entre as três (com a página atual marcada por `aria-current="page"`), link para a home e
link `mailto` de contato.

#### Scenario: Navegar entre páginas legais
- **WHEN** o visitante está em `/privacidad/` e clica em "Términos de Servicio"
- **THEN** é levado a `/terminos/`, onde esse item aparece marcado como atual

### Requirement: Conteúdo das páginas legais
A Política de Privacidade MUST declarar o responsável, os dados coletados (navegação no
site, dados de compra recebidos da Hotmart, interações em redes sociais da Meta, Pixel da
Meta), finalidades, base legal, compartilhamento, cookies, retenção, direitos, menores,
contato e alterações. Os Termos MUST cobrir produtos digitais, compra e pagamento via
Hotmart, garantia e reembolso, licença de uso, uso das redes sociais, limitação de
responsabilidade, privacidade, contato e alterações. A página de exclusão MUST explicar
como solicitar, o que é apagado, o que pode ficar guardado e os dados na Meta e na Hotmart.

#### Scenario: Pedido de exclusão de dados
- **WHEN** o visitante abre `/eliminacion-de-datos/`
- **THEN** encontra o passo a passo para pedir a exclusão e o e-mail de contato

### Requirement: Geração a partir de corpos-fonte
As páginas legais MUST ser geradas pelo script `tools/legal/gen.sh`, que envolve cada
`tools/legal/<pagina>.body.html` no mesmo cabeçalho, estilo e rodapé e grava em
`app/<pagina>/index.html`. Alterações de texto devem ser feitas no `.body.html` e o script
reexecutado; o HTML publicado hoje corresponde exatamente aos corpos-fonte.

#### Scenario: Atualizar o texto da política
- **WHEN** alguém edita `tools/legal/privacidad.body.html` e roda `tools/legal/gen.sh`
- **THEN** `app/privacidad/index.html` é regravado com o novo corpo e o layout padrão
