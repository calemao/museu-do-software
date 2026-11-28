@@ fontes
Fortran || IBM || Página institucional || || https://www.ibm.com/history/fortran
History of FORTRAN and FORTRAN II || Computer History Museum, Software Preservation Group || Acervo de documentos || || https://softwarepreservation.computerhistory.org/FORTRAN/
Punch cards || University of Washington, Applied Mathematics || Material didático || || https://staff.washington.edu/rjl/uwhpsc-coursera/punchcard.html
@@ texto
## Antes do FORTRAN

No começo dos anos 1950, programar um computador significava escrever, à mão, longas sequências de instruções de máquina. Um único problema podia exigir até mil instruções digitadas uma a uma. Já existiam ferramentas para automatizar parte do trabalho, mas havia uma desconfiança generalizada: um programa traduzido automaticamente seria mais lento do que o escrito por um especialista, e o tempo de computador era caríssimo.

## Uma equipe improvável

Em 1953, John Backus, programador da IBM, recebeu verba para montar uma pequena equipe e testar se uma linguagem poderia expressar a intenção do programa, deixando a tradução para a máquina. O grupo era eclético: incluía um craque de xadrez, um cristalógrafo e um criptógrafo. Entre seus integrantes estavam Lois Haibt, Roy Nutt, David Sayre, Harlan Herrick, Robert Nelson, Sheldon Best, Richard Goldberg e Peter Sheridan.

> **Curiosidade.** Os anúncios de recrutamento da IBM diziam que quem gostava de xadrez ou de quebra-cabeças acharia o trabalho absorvente.

O projeto, planejado para seis meses, levou cerca de três anos.

## Do relatório ao compilador

Em 10 de novembro de 1954, a equipe publicou o *Preliminary Report* com as especificações do **IBM Mathematical FORmula TRANslating System**, o FORTRAN. O manual de referência para o IBM 704 é datado de 15 de outubro de 1956, e o primeiro compilador começou a ser distribuído aos clientes do IBM 704 em abril de 1957.

## Como era programar em FORTRAN

A grande novidade era escrever cálculos quase como fórmulas matemáticas, em vez de instruções de máquina. Segundo a IBM, uma tarefa que exigia até mil instruções podia ser resolvida com 47 comandos FORTRAN. Este é o mesmo problema que aparece nos verbetes de [COBOL](/evento/cobol-codasyl) e da [Linguagem C](/evento/linguagem-c): somar os números de 1 a 100.

```fortran Soma de 1 a 100, no estilo dos anos 1960 (FORTRAN IV)
C     SOMA DOS NUMEROS DE 1 A 100
      ISOMA = 0
      DO 10 I = 1, 100
         ISOMA = ISOMA + I
   10 CONTINUE
      PRINT 20, ISOMA
   20 FORMAT (I6)
      STOP
      END
```

O formato com colunas fixas tinha uma razão física: cada linha do programa era perfurada num **cartão**. As colunas iniciais guardavam o número do comando, como o `10` acima, e um `C` na primeira coluna indicava um comentário.

[[imagem 1]]

## O trunfo: um compilador que otimizava

O FORTRAN só convenceu porque o compilador gerava código quase tão rápido quanto o escrito à mão. Para isso, a equipe investiu em técnicas de **otimização**, analisando o programa para produzir instruções de máquina eficientes. Foi a prova de que linguagens de alto nível podiam ser práticas, e abriu caminho para todas as que vieram depois.

## Legado

A segunda versão, documentada no manual do FORTRAN II de 1958, veio logo em seguida. Em meados dos anos 1960, outros fabricantes já ofereciam FORTRAN em suas máquinas, e a linguagem se tornou o primeiro padrão nacional de computação nos Estados Unidos, usada na maioria dos grandes centros de processamento de dados do país e em parte da Europa.

No Brasil, o FORTRAN foi a porta de entrada de muitos projetos pioneiros, como o compilador [FUSP](/evento/fusp-compilador-fortran-de-valdemar-setzer-na-usp), da USP, e o [COPPEFOR](/evento/coppefor-compilador-fortran-residente-da-coppe-ufrj), da COPPE/UFRJ.

A linguagem continua viva: segundo a IBM, é usada em previsões meteorológicas com radar Doppler, em estudos da atmosfera e dos oceanos e em simulações de nanopartículas, genomas e estruturas atômicas.

## Linha do tempo

:: 1953 | John Backus forma a equipe na IBM.
:: 10/11/1954 | Preliminary Report com a especificação.
:: 15/10/1956 | Manual de referência para o IBM 704.
:: 04/1957 | Primeiro compilador distribuído.
:: 1958 | Manual do FORTRAN II.
:: 1978 | Backus apresenta a história do FORTRAN na primeira conferência da ACM sobre história das linguagens.
