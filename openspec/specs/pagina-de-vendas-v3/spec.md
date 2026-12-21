# pagina-de-vendas-v3

## Purpose

Oferecer em `/v3/` uma versão alternativa e mais longa da página de vendas do Código Divino, que
conduz o visitante até a seção de oferta antes do checkout. Nenhuma outra página do site aponta
para ela, e não há divisão automática de tráfego no repositório.

Documentado em 20/12/2026 a partir do commit 83ea334 (página criada em fbadae5).

## Requirements

### Requirement: Conteúdo ampliado da oferta
A página SHALL apresentar o material com seções de identificação, público indicado, audiobook em
MP3, 6 depoimentos, 8 perguntas frequentes e texto sobre a marca Jesús nos Guía, pelo mesmo preço
de 6,90 USD.

#### Scenario: Visitante abre a versão 3
- **WHEN** o visitante acessa `/v3/`
- **THEN** vê as seções acima em espanhol
- **AND** vê 49,90 USD como valor de referência na oferta e na chamada final

#### Scenario: Itens prometidos só nesta versão
- **WHEN** o visitante lê a seção de oferta
- **THEN** encontra audiobook completo em MP3 e acesso vitalício, que a página principal não cita

### Requirement: Condução até a oferta
Os botões do topo e da seção de conteúdo, e o link da seção de garantia, SHALL rolar suavemente até
a seção `#oferta`, em vez de abrir o checkout.

#### Scenario: Clique no botão do topo
- **WHEN** o visitante clica no botão do topo
- **THEN** a página rola até a seção de oferta, sem sair de `/v3/`

### Requirement: Compra pela Hotmart na versão 3
Os botões da oferta, da chamada final e o flutuante SHALL abrir o mesmo checkout da Hotmart usado
pela página principal.

#### Scenario: Clique no botão da oferta
- **WHEN** o visitante clica no botão da seção de oferta
- **THEN** o navegador abre o checkout da Hotmart na mesma aba

### Requirement: Botão flutuante e perguntas na versão 3
A página SHALL repetir o comportamento da página principal para o botão flutuante em telas de até
600 px e para as perguntas expansíveis.

#### Scenario: Rolagem no celular
- **WHEN** o visitante rola além de 600 px em tela de até 600 px de largura
- **THEN** o botão de compra flutuante aparece

#### Scenario: Pergunta clicada
- **WHEN** o visitante clica em uma pergunta
- **THEN** só a resposta dela abre ou fecha

### Requirement: Textos legais sem destino na versão 3
O rodapé SHALL exibir os textos de política de privacidade e termos de uso, que hoje apontam para
`#` e não abrem as páginas legais existentes.

#### Scenario: Clique no texto legal
- **WHEN** o visitante clica em um dos textos legais do rodapé de `/v3/`
- **THEN** permanece na mesma página
