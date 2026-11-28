@@ fontes
COBOL || Wikipédia (en) || Enciclopédia || || https://en.wikipedia.org/wiki/COBOL
Commodore Grace M. Hopper, USN (covered) || National Defense University Press || Acervo institucional || 1984 || https://ndupress.ndu.edu/Media/Images/igphoto/2002535236/
@@ texto
## Contexto: um computador, uma linguagem

No fim dos anos 1950, empresas e governos já usavam computadores para folhas de pagamento, estoques e contabilidade. Mas cada fabricante tinha suas próprias linguagens, e um programa escrito para uma máquina não rodava em outra. Trocar de computador significava reescrever tudo. O Departamento de Defesa dos Estados Unidos, um dos maiores compradores de computadores do mundo, tinha especial interesse em resolver esse problema.

## Da Pensilvânia ao Pentágono

Em 8 de abril de 1959, Mary K. Hawes, da Burroughs, organizou uma reunião na Universidade da Pensilvânia para propor uma linguagem comum para negócios. Em 28 e 29 de maio, 41 pessoas se reuniram no Pentágono, sob a presidência de Charles Phillips, e apoiaram a ideia de uma linguagem que permitisse rodar os mesmos programas em computadores diferentes. Em 4 de junho, o esforço ganhou o nome de **CODASYL** (Conference on Data Systems Languages).

Um comitê de curto prazo apresentou especificações em setembro e recebeu prazo até dezembro para melhorá-las. Em novembro, um subcomitê de seis pessoas, do qual fazia parte Jean Sammet, escreveu a maior parte da especificação. Em 8 de janeiro de 1960, ela foi aprovada e publicada como **COBOL 60** (COmmon Business-Oriented Language).

## Inglês no lugar de símbolos

O COBOL foi pensado para ser lido por gerentes e auditores, não apenas por programadores. Seus comandos parecem frases em inglês, como `MOVE X TO Y`, e todo programa é organizado em quatro divisões: IDENTIFICATION, ENVIRONMENT, DATA e PROCEDURE. Separar a descrição dos dados das instruções foi uma das ideias herdadas do **FLOW-MATIC**, linguagem criada por Grace Hopper, assim como os nomes longos de variáveis e o uso de palavras em inglês. O **COMTRAN**, da IBM, criado por Bob Bemer, também contribuiu, por exemplo com as fórmulas.

```cobol Soma de 1 a 100, no estilo COBOL-85
       IDENTIFICATION DIVISION.
       PROGRAM-ID. SOMA.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 I      PIC 999.
       01 TOTAL  PIC 9(5) VALUE ZERO.
       PROCEDURE DIVISION.
           PERFORM VARYING I FROM 1 BY 1 UNTIL I > 100
               ADD I TO TOTAL
           END-PERFORM.
           DISPLAY "SOMA: " TOTAL.
           STOP RUN.
```

Compare com o mesmo programa em [FORTRAN](/evento/fortran) e em [C](/evento/linguagem-c). A cláusula `PIC 9(5)` descreve o formato exato do número, com cinco dígitos, algo essencial para valores financeiros.

## O papel de Grace Hopper

[[imagem 1]]

Grace Hopper é frequentemente chamada de "mãe do COBOL", mas a história é mais precisa do que o apelido. Ela atuou como consultora técnica do comitê, não como projetista da linguagem, e sua influência veio sobretudo do FLOW-MATIC. A própria Jean Sammet afirmou que Hopper "was not the mother, creator, or developer of Cobol". Isso não diminui a importância de Hopper, que defendeu por décadas a ideia de linguagens independentes da máquina.

## A prova da portabilidade

Em 6 e 7 de dezembro de 1960, o mesmo programa COBOL rodou num computador da RCA e num UNIVAC da Remington Rand. Era a demonstração de que a promessa central da linguagem, escrever uma vez e rodar em máquinas de fabricantes diferentes, podia ser cumprida.

## Padrões, críticas e longevidade

O COBOL ganhou padrões oficiais da ANSI em 1968, 1974 e 1985, este último com estruturas como `EVALUATE` e o `PERFORM` em linha usado no exemplo acima. A revisão de 2002 acrescentou orientação a objetos. A linguagem também foi muito criticada por ser prolixa e pouco estruturada; Edsger Dijkstra chegou a escrever, em 1975, que usá-la prejudicava o raciocínio de quem programava.

Ainda assim, o COBOL permaneceu no centro de bancos e governos. No fim dos anos 1990, grande parte do esforço para corrigir o **bug do ano 2000** envolveu programas COBOL, já que sistemas de negócios dependem muito de datas.

> **Número com ressalva.** Uma estimativa de 1997 atribuída ao Gartner Group, de 200 bilhões de linhas de código COBOL em uso, é muito citada, mas o relatório original é difícil de verificar.

## Linha do tempo

:: 08/04/1959 | Reunião organizada por Mary Hawes na Universidade da Pensilvânia.
:: 28/05/1959 | Encontro no Pentágono apoia uma linguagem comum.
:: 08/01/1960 | Especificação aprovada como COBOL 60.
:: 12/1960 | O mesmo programa roda em computadores RCA e UNIVAC.
:: 1968 | Primeiro padrão ANSI.
:: 2002 | Padrão com orientação a objetos.
