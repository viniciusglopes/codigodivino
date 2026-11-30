# pagina-de-vendas

## Purpose

Landing page em espanhol que apresenta a oferta do Código Divino e leva o visitante ao checkout da
Hotmart. Criado em 30/11/2026 mapeando `app/index.html` (variantes `app/landing-v2.html` e
`app/v3/index.html`).

## Requirements

### Requirement: Oferta e chamada para o checkout Hotmart

A página principal (`/`, arquivo `app/index.html`) SHALL apresentar o material (bosquejos de Josué,
estudos versículo por versículo de Génesis, Éxodo e Levítico, 30 dias de oração e 5 bônus), o preço
promocional de 6,90 USD com preço riscado de 19,90 USD e valor total de 49,90 USD, e botões `.cta-btn`
que levam ao link de checkout da Hotmart.

#### Scenario: Visitante clica para comprar

- **WHEN** o visitante clica em qualquer botão "QUIERO ACCEDER AHORA" / "ACCEDER POR $6,90"
- **THEN** é levado ao checkout da Hotmart do produto

### Requirement: Seções de convencimento

A página SHALL exibir dores do leitor, benefícios, grade "Todo lo que recibirás hoy" com mockups,
depoimentos com foto, garantia de 7 dias, números (10 materiais, 170 bosquejos, 4.200+ acessos), FAQ e
CTA final.

#### Scenario: FAQ expansível

- **WHEN** o visitante clica numa pergunta do FAQ
- **THEN** o item alterna a classe `open` e a resposta aparece ou some

### Requirement: CTA flutuante no celular

A página SHALL mostrar o CTA flutuante (`#floatingCta`) somente quando a rolagem passa de 600px e a
largura da janela é de até 600px; caso contrário o esconde.

#### Scenario: Rolagem no celular

- **WHEN** um visitante com tela de 400px rola além de 600px
- **THEN** o CTA flutuante aparece

### Requirement: Rodapé com aviso Hotmart e links legais

O rodapé da página principal SHALL mostrar "Codigo Divino | VINCULO DIGITAL LTDA", links para
`/privacidad/`, `/terminos/` e `/eliminacion-de-datos/` (desde o commit bbfc781, atualizado em
30/11/2026) e o aviso de que o produto é comercializado com apoio da Hotmart. As variantes
`landing-v2.html` e `v3/index.html` ainda têm os links legais apontando para `#`.

#### Scenario: Visitante abre a política pelo rodapé

- **WHEN** o visitante clica em "Politica de Privacidad" no rodapé de `/`
- **THEN** é levado para `/privacidad/`
