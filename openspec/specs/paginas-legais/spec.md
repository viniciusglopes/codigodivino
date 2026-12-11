# Páginas legais

## Purpose

Publicar em espanhol a política de privacidade, os termos de serviço e as instruções
de eliminação de dados. Documentado em 09/12/2026 a partir do commit 83ea334;
conferido contra o código em 10/12/2026 e 11/12/2026 (mesmo commit).

## Requirements

### Requirement: Três páginas públicas
O site SHALL publicar `/privacidad/`, `/terminos/` e `/eliminacion-de-datos/`, sem login, indexáveis por buscadores e com a data da última atualização.

#### Scenario: Navegação entre páginas legais
- **WHEN** o visitante abre uma das páginas legais
- **THEN** o cabeçalho mostra links para as três, com a atual destacada, e um link para `/`

### Requirement: Política de privacidade
A página `/privacidad/` SHALL informar os dados tratados (navegação, compra, redes sociais e publicidade), os compartilhamentos com Hotmart, Meta e provedores de infraestrutura, e a guarda das estatísticas de navegação por até 24 meses.

#### Scenario: Consulta sobre guarda de dados
- **WHEN** o visitante lê a seção de prazo de guarda
- **THEN** encontra o limite declarado de 24 meses para estatísticas de navegação

### Requirement: Termos de serviço
A página `/terminos/` SHALL informar a compra pela Hotmart, a garantia mínima de 7 dias e a licença pessoal, que proíbe revender, distribuir ou compartilhar publicamente o material sem autorização.

#### Scenario: Consulta sobre reembolso
- **WHEN** o visitante lê a seção de garantia
- **THEN** é orientado a pedir o reembolso na Hotmart ou pelos canais de contato

### Requirement: Pedido manual de eliminação de dados
A página `/eliminacion-de-datos/` SHALL orientar o pedido por e-mail, Instagram ou Facebook e declarar prazo de até 30 dias. O site não tem formulário nem rotina automática para esse pedido.

#### Scenario: Pessoa quer eliminar seus dados
- **WHEN** a pessoa segue as instruções da página
- **THEN** envia por um dos canais o texto "Eliminar mis datos", com o nome de usuário e, se comprou, o e-mail usado na Hotmart

### Requirement: Geração a partir dos corpos
As páginas legais SHALL ser geradas pelo script `tools/legal/gen.sh`, que combina o modelo comum com cada arquivo `tools/legal/*.body.html`. A geração é manual e não faz parte do build Docker.

#### Scenario: Alteração de texto legal
- **WHEN** alguém edita um arquivo `.body.html` e executa `gen.sh`
- **THEN** os três `index.html` correspondentes em `app/` são sobrescritos
