# Rádio Logos — Touran (MTK 8227L)

App independente (`pt.clovi.radiologos.ts`) para o rádio do Touran, com a plataforma `com.ts.MainUI` (MTK 8227L).

- Não altera a app de sistema: liga-se ao serviço `android.intent.action.MAIN_UI` da `com.ts.MainUI`,
  pede `getSpecialBinder("Radio")` (transação 55) e usa a interface `ITsRadioCommon` para ler a frequência,
  a banda, as memórias com nomes RDS e o PS, e para sintonizar.
- Ecrã estilo VW: régua pequena, estação anterior/seguinte com logótipo, 6 quadrados com logótipos, widget.
- Opções da app original: VOL, ST/MONO, FM, AM, BAND, FREQ, AUTO, EQ, desligar, AF, TA, PTY.
- Abre sozinha ao ligar o carro quando a fonte é o rádio (`com.ts.main.uiaccon`, modo de trabalho 1).

Build: `javac` contra `android.jar` → `d2j-jar2dex` → `apktool b touran/app` → juntar `classes.dex` → assinar.
