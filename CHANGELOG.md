# Histórico de versões

Todas as versões foram feitas e testadas no carro a 13/12/2026.

## Passat — Rádio Logos (`pt.clovi.radiologos`)

App nova, instalada ao lado da Rádio+ e da rádio original. Só a v12 tem APK guardado em `releases/`; o código em `app/` e `src/` corresponde à v12.

| Versão | O que mudou |
|---|---|
| v1 | Primeira versão: logótipos de Portugal incluídos (20) e de Espanha descarregados (27); tema escuro; logótipo nas memórias; abrir sozinha ao ligar o carro. |
| v2 | Ecrã novo ao estilo VW: régua de sintonia pequena, `‹ frequência ›`, 6 quadrados com logótipos, linha vermelha. Tentativa de voltar à app depois do BAND. |
| v3 | BAND corrigido: abre a rádio original por instantes, carrega BAND lá e volta. |
| v4 | Margens vazias cortadas dos logótipos (ficam maiores); régua mais visível; texto menor para nomes compridos. |
| v5 | BAND mais rápido (~0,4 s em vez de 1,7 s), sem animações. |
| v6 | Logótipo da Rádio Maria; nomes compridos numa só linha. |
| v7 | Fundo branco removido dos logótipos; textos pretos passados a branco; quadrados todos escuros; logótipos quadrados (Espanha) preenchem o quadrado. |
| v8 | Pasta `RadioLogos` para logótipos próprios (com pedido de acesso aos ficheiros). Retirava o logótipo da Rádio Maria por engano — não usar. |
| v9 | Logótipo da Rádio Maria reposto; widget para o ecrã inicial. |
| v10 | Widget mais pequeno e redimensionável. |
| v11 | Abrir ao ligar o carro mais fiável: pede "Sobrepor a outras aplicações", tenta durante 1 minuto e volta à frente se a original aparecer. |
| v12 | Logótipo da estação a tocar ao lado da frequência, mesmo sem estar gravada. |

## Passat — Rádio+ (`pt.clovi.radio`)

Primeira abordagem: a app de rádio original com nomes nas memórias. APKs de todas as versões em `releases/radio-plus/`; o código em `radio-plus/app/` corresponde à v7.

| Versão | O que mudou |
|---|---|
| v1 | Cópia da app original com outro nome; mostra o nome RDS em cada memória. Só tem som se a original estiver aberta. |
| v2 | Tentativa de ligar o som sozinha (fazendo-se passar pela original) — abria sempre a rádio original. Abandonada. |
| v3 / v3b | Nomes completos (antes só ficavam 2 letras); editar o nome com toque longo; v3b com versão de Android mais recente para o Play Protect não bloquear. |
| v4 | Tentativa de voltar sozinha à app — não funcionou. Abandonada. |
| v5 | Base da v1 + nomes completos + edição; sem truques de som. |
| v6 | Edição do nome com toque longo no botão RDS (a frequência grande não recebia o toque). |
| v7 | Abre a original por instantes para ligar o som e volta sozinha. Primeira versão totalmente funcional. |

## Touran v1 (`pt.clovi.radiologos.ts`)
- Nova app independente (`pt.clovi.radiologos.ts`) para o segundo rádio, sem mexer na app de sistema.
- Lê os nomes RDS gravados nas memórias e o nome da estação a tocar.
- Toque num quadrado = memória; toque longo = gravar a estação atual nessa memória.
- ‹ › procuram estação; toque longo nas setas = passo a passo.
- BAND, FM/AM, PROCURAR (auto-memorizar) e NOME (dar nome à frequência atual).
- Widget com logótipo, frequência e setas.

## Touran v2
- Abre sozinha ao ligar o carro quando a fonte é o rádio (botão "ABRIR AO LIGAR" para desligar).
- Botões da app original: VOL, ST/MONO, FM, AM, BAND, FREQ (escrever a frequência), AUTO, EQ e desligar.
- Opções RDS em cima: AF, TA e PTY, com indicador de estéreo.

## Touran v3
- O ecrã acompanha logo a mudança de estação (setas, memórias, FREQ), sem ter de sair e entrar.
- Não usa o nome RDS da estação anterior logo a seguir a mudar de frequência.

## Touran v4
- Reconhece nomes RDS encurtados sem vogais (COMRCIAL, OBSRVDOR...) e mostra o logótipo.

## Passat v13 e Touran v5
- O RDS só manda 8 letras (COMRCIAL, OBSRVDOR): as estações conhecidas aparecem com o nome completo e o logótipo.
- Lista de frequências da zona de Lisboa/Setúbal: quando a estação não manda nome RDS, o nome vem da frequência.

## Passat v14 e Touran v6
- Estilo VW: em vez das setas aparece o logótipo (ou nome) da estação anterior e da seguinte.
  Toque = vai para essa estação; toque longo = procura como antes.
- As estações vizinhas vêm da lista de Lisboa/Setúbal, dos nomes RDS já vistos e dos nomes escritos à mão.

## Passat v15 e Touran v7
- Logótipos da estação anterior/seguinte mais pequenos (75%).

## Passat v16 e Touran v8
- RDP África com logótipo e nome completo.
- Nomes RDS cortados reconhecidos com mais tolerância (ex.: OBSERVAD).
- Estações sem logótipo incluído: a app procura o logótipo na base aberta Radio Browser (rádios de Portugal)
  na primeira vez que vê o nome, descarrega-o e guarda-o. Se não encontrar, volta a tentar 3 dias depois.

## Passat v17 e Touran v9
- CM Rádio (Correio da Manhã Rádio), Sesimbra FM e Radar com logótipo (TuneIn, descarregado no rádio).
- Procura automática de logótipos: primeiro Radio Browser (sem imagens de substituição nem links do Facebook que expiram),
  depois TuneIn. Só aceita o resultado se o nome da estação contiver o nome RDS.

## Passat v18 e Touran v10
- Rádio Lezíria (89.1 FM) com logótipo, nome completo e na lista de frequências.

## Passat v19 e Touran v11
- RDS Rádio (87.6 FM) com logótipo (site oficial, descarregado no rádio) e nome completo.
- Procura automática mais rigorosa: o nome encontrado tem de ser a mesma estação (ex.: "RDS" já não apanha "RDS Relax").

## Passat v20 e Touran v12
- Popular FM (90.9) com logótipo e nome completo.
- Procura automática de logótipos: 1.º Online Radio Box (só rádios de Portugal), 2.º Radio Browser, 3.º TuneIn (só se a estação for de Portugal). Evita logótipos de rádios com o mesmo nome no Brasil, Equador, etc.

## Passat v21 e Touran v13
- Capsão (106.4 FM) com logótipo, nome e frequência.
- Touran: o toque na estação anterior/seguinte e o botão FREQ passam a sintonizar a frequência certa (o rádio sintoniza por passo, não por frequência).
- Touran: a régua de sintonia no topo pode ser tocada ou arrastada para escolher a frequência.

## Touran v14
- Botão de desligar desenhado (o tipo de letra do rádio não tinha o símbolo e aparecia um quadrado).
