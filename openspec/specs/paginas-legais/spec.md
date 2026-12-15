# Páginas legais

## Purpose

Publicar em espanhol a Política de Privacidade, os Termos de Serviço e as instruções de exclusão de
dados, com os canais de contato do projeto.

> Documentado em 12/12/2026 a partir dos commits bbfc781 e 83ea334; reconferido em 14/12/2026, sem mudança no código. Esta spec descreve o que as
> páginas declaram; prazos e atendimento dos pedidos são processo manual, sem código aqui.

## Requirements

### Requirement: Três páginas públicas
O sistema SHALL servir `/privacidad/`, `/terminos/` e `/eliminacion-de-datos/` sem login, liberadas
para indexação por buscadores, com a data da última atualização no início.

#### Scenario: Acesso direto
- **WHEN** qualquer pessoa abre `/eliminacion-de-datos/`
- **THEN** vê a página completa em espanhol, com a data da última atualização

### Requirement: Navegação entre páginas legais
Cada página legal SHALL ter no cabeçalho a marca com link para `/` e um menu com as três páginas,
destacando a atual.

#### Scenario: Troca de página
- **WHEN** o visitante está em `/privacidad/`
- **THEN** o menu marca "Política de Privacidad" como atual e oferece links para as outras duas

### Requirement: Conteúdo da política de privacidade
A política SHALL informar os dados recolhidos (navegação, compra via Hotmart, interações em redes
sociais e publicidade), as finalidades, com quem são compartilhados, a guarda das estatísticas de
navegação por até 24 meses e os direitos do titular.

#### Scenario: Consulta sobre dados de pagamento
- **WHEN** o visitante lê a seção de dados recolhidos
- **THEN** encontra que o pagamento é tratado pela Hotmart e que o projeto não recebe dados de cartão

### Requirement: Conteúdo dos termos
Os termos SHALL informar que os produtos são digitais, que a Hotmart processa a compra, que a
garantia é de no mínimo 7 dias e que a licença é pessoal, sem revenda.

#### Scenario: Consulta sobre reembolso
- **WHEN** o visitante lê a seção de garantia
- **THEN** encontra o prazo mínimo de 7 dias e a orientação de pedir pela Hotmart ou pelos canais de contato

### Requirement: Pedido de exclusão de dados por contato
A página de exclusão SHALL orientar o titular a pedir a exclusão por e-mail, Instagram ou Facebook,
informando usuário e, se comprou, o e-mail usado na Hotmart, e SHALL declarar prazo de até 30 dias.
Não existe formulário nem exclusão automática.

#### Scenario: Titular quer excluir seus dados
- **WHEN** o titular abre a página de exclusão
- **THEN** encontra os três canais, o texto a enviar e o prazo declarado de até 30 dias

### Requirement: E-mail de contato nas três páginas
As três páginas SHALL exibir o e-mail de contato do projeto como link de envio, junto com os perfis
do Instagram e do Facebook.

#### Scenario: Clique no e-mail
- **WHEN** o visitante clica no e-mail de contato
- **THEN** o navegador aciona o programa de e-mail com o endereço preenchido

### Requirement: Geração a partir dos corpos
As páginas SHALL ser geradas por `tools/legal/gen.sh`, que junta cabeçalho, estilo e rodapé comuns ao
conteúdo de `tools/legal/<página>.body.html` e sobrescreve `app/<página>/index.html`. A geração é
manual: o `Dockerfile` não executa o script.

#### Scenario: Alteração de texto legal
- **WHEN** alguém edita um arquivo `.body.html` e executa o script
- **THEN** as três páginas em `app/` são regravadas

#### Scenario: Publicação sem gerar
- **WHEN** um `.body.html` é alterado e a imagem é construída sem executar o script
- **THEN** o site continua com o texto anterior
