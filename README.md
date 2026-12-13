# Rádio Logos — rádio FM com logótipos para auto-rádios Android

**Rádio Logos** é uma app de rádio FM para auto-rádios Android chineses (os "head units" de 7" e 9" vendidos para Volkswagen, Seat, Skoda e outras marcas). Mostra o **logótipo de cada estação**, o **nome completo** e as memórias em quadrados, num ecrã escuro inspirado nos rádios dos Volkswagen recentes.

> 🇬🇧 *FM radio app with station logos for Chinese Android car head units (Rockchip PX5 "KaiGeLe" and MTK 8227L "TS / com.ts.MainUI" platforms). VW-style screen, RDS names, preset logos, previous/next station logos, auto-start and home-screen widget. Logos for Portugal and Spain; any other station can be added as a picture. No root needed.*

## Descarregar

| Plataforma do rádio | Última versão | Testado em |
|---|---|---|
| **Rockchip PX5 / RK3368** com a app de rádio `android.car.app.radio` (KaiGeLe) | [`Radio_Logos_Passat_v21.apk`](releases/passat/Radio_Logos_Passat_v21.apk) | VW Passat |
| **MTK 8227L** com a plataforma `com.ts.MainUI` (rádio TS) | [`Radio_Logos_Touran_v14.apk`](releases/touran/Radio_Logos_Touran_v14.apk) | VW Touran |

Todas as versões anteriores estão em [`releases/`](releases/) e o que mudou em cada uma está no [histórico de versões](CHANGELOG.md).

## Qual é a versão certa para o meu rádio?

No rádio, abra **Definições → Acerca de / Informação do sistema**, e veja o nome da app de rádio em **Definições → Aplicações**.

| Se no seu rádio aparece… | Use |
|---|---|
| Processador **PX5** / **RK3368**, MCU começado por `S32F0`, app de rádio **`android.car.app.radio`** (versão `KaiGeLe_…`) | versão **Passat** |
| "Modelo **8227L**", apps de sistema **`com.ts.MainUI`**, `com.ts.car.client`, `com.autochips.*` | versão **Touran** |

Outros rádios (PX6, PX30, UIS7862/"FYT", T3L, etc.) **não são compatíveis**: cada fabricante controla o sintonizador de forma diferente. Se tiver um destes e quiser que seja adaptado, abra um *issue* com o modelo e a lista de apps de sistema.

### Requisitos

- Android 7 ou mais recente (muitos destes rádios dizem "Android 10" mas são Android 7 — funciona na mesma).
- **Não é preciso root.**
- Internet (hotspot do telemóvel) só é preciso para descarregar logótipos que não vêm na app; depois ficam guardados.

## O que faz

- **Ecrã ao estilo VW**: fundo preto, régua de sintonia pequena, frequência e nome ao centro, 6 memórias em quadrados com logótipo.
- **Estação anterior e seguinte com logótipo** em vez das setas (toque = ir para essa estação; toque longo = procurar).
- **Logótipo da estação a tocar**, mesmo que não esteja numa memória.
- **Nome completo da estação**: o RDS só tem 8 letras ("COMRCIAL", "OBSRVDOR"); a app reconhece os nomes cortados e mostra "Comercial", "Observador"…
- **Lista de frequências de Lisboa/Setúbal**: quando a estação não manda nome RDS, o nome vem da frequência.
- **Logótipos**:
  - Portugal incluídos na app (Antena 1/2/3, RFM, Comercial, M80, Cidade, Renascença, Mega Hits, TSF, Smooth, Observador, Oxigénio, Batida, Nove3Cinco, Amália, NoAr, Rádio Quinta do Conde, Cascais, RDP África, Rádio Lezíria, Super FM…);
  - CM Rádio, RDS Rádio, Popular FM, Capsão, Sesimbra FM, Radar, Rádio Maria e rádios de Espanha (SER, COPE, Onda Cero, RNE, Los 40, Cadena 100, Europa FM, Rock FM, Kiss FM…) descarregados uma vez;
  - qualquer outra estação: a app procura o logótipo sozinha na internet (Online Radio Box, Radio Browser e TuneIn, só rádios de Portugal) quando a vê pela primeira vez;
  - logótipos próprios: pôr uma imagem na pasta **`RadioLogos`** da memória do rádio com o nome da estação (ex.: `Rádio Lezíria.png`).
- **Nomes à mão**: toque longo na frequência para dar ou mudar o nome.
- **Abre sozinha ao ligar o carro** quando a última fonte era o rádio.
- **Widget** para o ecrã inicial com logótipo, frequência, nome e setas.
- Versão Touran: também VOL, ST/MONO, FM, AM, BAND, FREQ (escrever a frequência), AUTO, EQ, AF, TA e PTY.

## Instalar

1. Descarregue o APK certo (tabela acima) e copie-o para uma pen USB ou cartão.
2. No rádio, abra o ficheiro com o gestor de ficheiros e instale. Se aparecer o aviso do Play Protect, escolha **"Instalar mesmo assim"**.
3. Abra a **Rádio Logos** e aceite as autorizações (armazenamento e, na versão Passat, "Sobrepor a outras aplicações", para abrir sozinha).
4. Para atualizar, instale a versão nova por cima — memórias e nomes mantêm-se.

**Não desinstale a app de rádio original.** As duas versões precisam dela (ou do sistema do rádio) para ligar o sintonizador e o som.

## Como funciona (resumo técnico)

| | Passat (PX5) | Touran (8227L) |
|---|---|---|
| Pacote | `pt.clovi.radiologos` | `pt.clovi.radiologos.ts` |
| Método | Cópia alterada da app de rádio original (apktool + smali + código Java novo), instalada ao lado da original | App independente que se liga ao serviço exportado `android.intent.action.MAIN_UI` da `com.ts.MainUI` (`getSpecialBinder("Radio")` → `ITsRadioCommon`) |
| Código | [`src/java/`](src/java/) + [`app/`](app/) | [`touran/`](touran/) |

### Construir

```sh
./tools/build.sh      # versão Passat → build/Radio_Logos.apk
```

A versão Touran constrói-se como está descrito em [`touran/README.md`](touran/README.md). É preciso Java (JDK 11+), `curl`, `unzip` e `zip`; os scripts descarregam o apktool, o uber-apk-signer, o dex2jar e o `android.jar`.

## Estrutura do repositório

| Pasta | Conteúdo |
|---|---|
| `releases/passat/`, `releases/touran/` | APKs de todas as versões |
| `src/java/pt/clovi/` | Código da versão Passat (ecrã VW, nomes, logótipos, estações vizinhas, arranque, widget) |
| `app/` | App de rádio original do Passat descompilada, com as alterações |
| `touran/` | Código e recursos da versão Touran |
| `radio-plus/` | Versão antiga (Rádio+), só com nomes nas memórias |
| `logos/originais/` | Logótipos originais, antes de adaptados ao ecrã escuro |
| `CHANGELOG.md` | Histórico de todas as versões |

## Fontes dos logótipos e frequências

- Logótipos de Portugal: projeto [LITUATUI/M3UPT](https://github.com/LITUATUI/M3UPT); Rádio Lezíria: logótipo oficial da rádio.
- CM Rádio, Sesimbra FM, Radar: imagens das estações no TuneIn.
- Espanha: imagens de perfil oficiais de cada rádio; Rádio Maria: ícone da app oficial.
- Procura automática: Online Radio Box, [Radio Browser](https://www.radio-browser.info) e TuneIn; Popular FM: Online Radio Box; RDS Rádio: site oficial.
- Frequências de Lisboa/Setúbal: sites das rádios, Wikipedia e Streema.

Os logótipos pertencem às respetivas rádios e são usados apenas para identificar a estação no ecrã.

## Avisos

- Uso por sua conta e risco. A app não altera o sistema do rádio; para remover, basta desinstalá-la.
- Feito para uso pessoal, sem ligação aos fabricantes dos rádios nem às estações.
