# Rádio Logos

App de rádio FM para os auto-rádios Android dos carros, com os logótipos das estações e um ecrã ao estilo dos Volkswagen recentes.

Há duas versões, uma por carro:

| Carro | Rádio | Pasta | APKs |
|---|---|---|---|
| **Passat** | Rockchip PX5, app original KaiGeLe | `app/` + `src/java/` | `releases/passat/` |
| **Touran** | MTK 8227L, plataforma `com.ts.MainUI` | `touran/` | `releases/touran/` |

> ⚠️ **Repositório privado.** A pasta `app/` contém a app de rádio original do fabricante (KaiGeLe) descompilada e alterada, e a pasta `logos/` tem logótipos que pertencem às respetivas rádios. Não é para tornar público.

## Passat — o rádio

| | |
|---|---|
| Processador | Rockchip PX5 (RK3368) |
| MCU | `S32F0_LingYun-18-W_20190923_HA1_6686_D_FF_C8` |
| Firmware | `PX5C_C01_HA6_PUBLIC_XrcUI2-0000-10-EN_2019-11-21-1224` |
| App de rádio original | `android.car.app.radio`, versão `KaiGeLe_2019-10-25` |
| Root | Não tem |

Sem root e sem firmware alternativo para a plataforma S32F0, a solução foi fazer uma cópia alterada da app de rádio original, instalada **ao lado** dela (a original não se desinstala: é ela que liga o som do rádio).

## O que a Rádio Logos faz

- Ecrã preto ao estilo VW: pequena régua de sintonia, `‹ frequência ›`, nome da estação, e as 6 memórias em quadrados com logótipo.
- Logótipo da estação a tocar ao lado da frequência, mesmo que não esteja gravada.
- Nomes das estações aprendidos do RDS (fica o nome mais completo que se repete) ou escritos à mão (toque longo na frequência ou no RDS).
- Logótipos de Portugal incluídos na app (fundo branco removido para o ecrã escuro); logótipos de Espanha descarregados pelo rádio na primeira vez.
- Pasta `RadioLogos` na memória do rádio para logótipos próprios (o nome do ficheiro = nome da rádio).
- BAND (FM1/FM2/FM3) a funcionar: mostra a original por instantes, carrega BAND e volta.
- Abre sozinha ao ligar o carro se a última fonte era o rádio (precisa da autorização "Sobrepor a outras aplicações").
- Widget para o ecrã inicial com logótipo, frequência, nome e setas.

## Instalar

1. Copiar `releases/radio-logos/Radio_Logos_v12.apk` para uma pen.
2. No rádio, abrir o ficheiro e instalar (aceitar o aviso do Play Protect: "Instalar mesmo assim").
3. Abrir a Rádio Logos e aceitar as autorizações pedidas.

## Construir a partir do código

```sh
./tools/build.sh      # resultado em build/Radio_Logos.apk
```

Precisa de Java (JDK 11+), `curl`, `unzip` e `zip`. O script descarrega o apktool, o uber-apk-signer, o dex2jar e o `android.jar`.

## Estrutura

| Pasta | Conteúdo |
|---|---|
| `src/java/pt/clovi/` | Código novo: ecrã VW (`Vw`), nomes (`Names`), logótipos (`Logos`), aspeto e BAND (`Ui`), arranque (`WakeReceiver`), widget (`RadioWidget`) |
| `app/` | App de rádio original descompilada (apktool) com as alterações em smali, recursos do widget e logótipos em `assets/logos/` |
| `radio-plus/app/` | Versão anterior, a Rádio+ (v7), só com nomes nas memórias |
| `logos/originais/` | Logótipos portugueses tal como foram descarregados |
| `releases/` | APKs de todas as versões guardadas |
| `CHANGELOG.md` | Histórico de todas as versões |

## Fontes dos logótipos

- Portugal: projeto [LITUATUI/M3UPT](https://github.com/LITUATUI/M3UPT) (pasta `logos/`).
- Espanha: imagens de perfil oficiais de cada rádio (Facebook / X), endereços retirados da lista do TDTChannels.
- Rádio Maria: ícone da app oficial na App Store.
