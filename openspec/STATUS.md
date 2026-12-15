# Status do Código Divino

> Atualizado em 15/12/2026 (rotina noturna OpenSpec), conferido contra a `master` (`83ea334`) só
> pelo código. "Na master" não garante que esteja publicado.

## Funcionalidades

| Funcionalidade | Status | Referência |
|---|---|---|
| Landing principal em `/` (e cópia `/landing-v2.html`) | na `master` | `specs/landing-vendas` |
| Landing v3 em `/v3/` | na `master` | `specs/landing-v3` |
| Medição de visitas e cliques (`cd_tracking`) e Píxel da Meta | na `master`; recebimento não conferido | `specs/rastreamento` |
| Páginas legais em espanhol com e-mail de contato | na `master` | `specs/paginas-legais` |
| Contêiner nginx | na `master` | `specs/hospedagem` |

## Pontos a conferir

- O identificador do Píxel da Meta contém letras nas três landings; identificadores de Píxel são numéricos.
- Links legais de `/v3/` e `/landing-v2.html` não têm destino (`#`).
- A v3 anuncia audiobook em MP3 e acesso vitalício, que a landing principal não cita, com o mesmo checkout.
- As regras de acesso da tabela `cd_tracking` não estão versionadas neste repositório.

## Histórico

- 12/12/2026: criação da pasta `openspec/` com 5 specs, `config.yaml` e este status.
- 13/12/2026: nenhum commit novo na `master`. A pasta criada em 12/12 ainda estava só na branch
  `openspec/auto-2026-12-12`; as 5 specs foram reconferidas contra o código (`83ea334`) e trazidas sem
  mudança de comportamento.
- 14/12/2026: nenhum commit novo na `master`, que segue sem a pasta `openspec/`. Documentação trazida de
  `openspec/auto-2026-12-13` e reconferida contra o código (`83ea334`); `landing-vendas` ganhou a
  faixa de oferta fixa no topo, que já existia no site e não estava descrita.
- 15/12/2026: nenhum commit novo na `master`, que segue sem a pasta `openspec/`. As 5 specs, o `config.yaml` e
  este status foram trazidos de `openspec/auto-2026-12-14` e reconferidos contra o código (`83ea334`, o mesmo
  da véspera); preço, Píxel e `cd_tracking` batem. Sem mudança de comportamento.
