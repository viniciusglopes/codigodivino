# paginas-legais

## Purpose

Publicar em espanhol a política de privacidade, os termos de serviço e as instruções de eliminação
de dados do Código Divino, com os canais de contato da marca.

Documentado em 20/12/2026 a partir dos commits bbfc781 e 83ea334.

## Requirements

### Requirement: Três páginas legais públicas
O site SHALL servir `/privacidad/`, `/terminos/` e `/eliminacion-de-datos/`, sem login, com
indexação permitida e data da última atualização visível.

#### Scenario: Navegação entre as páginas
- **WHEN** o visitante abre uma das páginas legais
- **THEN** vê no cabeçalho links para as três, com a atual destacada
- **AND** o nome Código Divino leva de volta à página principal

### Requirement: Política de privacidade
A política SHALL informar os dados coletados (navegação, compra, redes sociais e publicidade), as
finalidades, a base legal, os parceiros, os direitos do titular e a retenção de até 24 meses para
estatísticas de navegação. O repositório não contém rotina que execute essa exclusão.

#### Scenario: Consulta sobre compartilhamento
- **WHEN** o visitante lê a política
- **THEN** encontra Hotmart, Meta e provedores de infraestrutura como destinatários de dados

### Requirement: Termos de serviço
Os termos SHALL informar a venda e o reembolso pela Hotmart, com garantia mínima de 7 dias, e a
licença pessoal e intransferível do material.

#### Scenario: Consulta sobre reembolso
- **WHEN** o visitante lê a seção de garantia
- **THEN** encontra o prazo mínimo de 7 dias e os canais para pedir o reembolso

### Requirement: Instruções de eliminação de dados
A página de eliminação SHALL orientar o titular a pedir a exclusão por e-mail ou mensagem direta no
Instagram ou Facebook, com prazo informado de até 30 dias. O pedido é manual: não há formulário
nem processamento automático neste repositório.

#### Scenario: Titular quer eliminar seus dados
- **WHEN** o titular abre `/eliminacion-de-datos/`
- **THEN** vê os canais, o texto a enviar e os dados que deve informar
- **AND** vê o que será eliminado e o que pode ser mantido por obrigação legal

### Requirement: Geração a partir dos corpos de texto
As três páginas SHALL ser geradas por `tools/legal/gen.sh`, que junta cabeçalho, estilo e rodapé
comuns a cada `tools/legal/<pagina>.body.html` e sobrescreve `app/<pagina>/index.html`. O script é
executado à mão; o Dockerfile não o chama.

#### Scenario: Alteração de texto legal
- **WHEN** alguém edita um arquivo `.body.html` e roda o gerador
- **THEN** as três páginas publicáveis são reescritas em `app/`

#### Scenario: Gerador não executado
- **WHEN** um `.body.html` é alterado e a imagem é construída sem rodar o gerador
- **THEN** o site continua servindo o texto anterior
