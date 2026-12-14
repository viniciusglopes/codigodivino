# Landing de vendas principal

## Purpose

Apresentar o pacote digital Código Divino em espanhol na raiz do site e levar o visitante ao
checkout da Hotmart. Arquivos: `app/index.html` e a cópia `app/landing-v2.html`.

> Documentado em 12/12/2026 a partir do commit 83ea334; reconferido em 14/12/2026, sem mudança no código.

## Requirements

### Requirement: Página de oferta na raiz
O sistema SHALL servir em `/` uma página única em espanhol, sem login, com esta ordem: destaque
com preço, faixa de prova social, dores do público, apresentação do produto, itens incluídos,
depoimentos, garantia, números, perguntas frequentes, chamada final e rodapé.

#### Scenario: Visitante abre a raiz
- **WHEN** o visitante acessa `/`
- **THEN** vê o título "Comprende la Biblia de Principio a Fin", a imagem do produto, o preço e o botão de compra

### Requirement: Faixa de oferta no topo
A página SHALL manter no topo, durante a rolagem, a faixa "OFERTA ESPECIAL - Solo por tiempo
limitado". O texto é fixo: não há contador nem data de término no código. (Acrescentado em
14/12/2026 a partir do commit 83ea334.)

#### Scenario: Rolagem da página
- **WHEN** o visitante rola a página
- **THEN** a faixa continua visível no topo

### Requirement: Composição da oferta
A página SHALL listar 5 materiais principais (170 bosquejos de Josué; Gênesis, Êxodo e Levítico
versículo por versículo; 30 dias de oração) e 5 bônus marcados com a etiqueta "BONO" (Os 10
Mandamentos, Milagres de Jesus, Histórias Bíblicas, Devocionais de Poder e Manual de Interpretação).

#### Scenario: Seção de itens incluídos
- **WHEN** o visitante chega em "Todo lo que recibiras hoy"
- **THEN** vê 10 cartões com imagem e título, com os bônus separados pela faixa "+ 5 Bonos Exclusivos"

### Requirement: Preço exibido
A página SHALL exibir o preço de US$ 6,90 como texto fixo. O preço riscado é US$ 19,90 no destaque
e na chamada final, e US$ 49,90 na seção de itens incluídos, onde representa a soma dos itens
vendidos separadamente.

#### Scenario: Preço nos três blocos
- **WHEN** o visitante percorre a página
- **THEN** encontra US$ 6,90 nos três blocos de preço, com US$ 19,90 riscado no primeiro e no último e US$ 49,90 riscado no do meio

### Requirement: Botões levam ao checkout da Hotmart
Todo botão de compra da página SHALL apontar diretamente para a mesma página de pagamento da
Hotmart. O site não coleta dados de pagamento nem possui formulário.

#### Scenario: Clique em comprar
- **WHEN** o visitante clica em qualquer botão de compra
- **THEN** o navegador segue para o checkout da Hotmart

### Requirement: Botão flutuante no celular
A página SHALL mostrar um botão de compra flutuante somente quando a rolagem passa de 600 px e a
janela tem até 600 px de largura.

#### Scenario: Celular com rolagem
- **WHEN** a janela tem até 600 px de largura e o visitante rola mais de 600 px
- **THEN** o botão "ACCEDER POR $6,90" aparece

#### Scenario: Volta ao topo ou tela larga
- **WHEN** há um evento de rolagem com posição de até 600 px ou janela acima de 600 px
- **THEN** o botão flutuante fica oculto

### Requirement: Perguntas frequentes expansíveis
A página SHALL mostrar 6 perguntas que abrem e fecham de forma independente ao clique.

#### Scenario: Abrir e fechar
- **WHEN** o visitante clica em uma pergunta
- **THEN** a resposta alterna entre visível e oculta, sem alterar as demais

### Requirement: Links legais no rodapé
O rodapé da página raiz SHALL apontar para `/privacidad/`, `/terminos/` e `/eliminacion-de-datos/`
e SHALL trazer o aviso de que a Hotmart não faz controle editorial do produto.

#### Scenario: Abrir política pelo rodapé
- **WHEN** o visitante clica em "Politica de Privacidad" no rodapé de `/`
- **THEN** abre a página `/privacidad/`

### Requirement: Cópia da versão 2 acessível
O sistema SHALL servir também `/landing-v2.html`, igual à página raiz exceto pela linha de links
legais do rodapé, que traz só dois links e sem destino (`#`).

#### Scenario: Rodapé da cópia
- **WHEN** o visitante clica em um link legal no rodapé de `/landing-v2.html`
- **THEN** nenhuma página legal é aberta
