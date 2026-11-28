@@ fontes
The Development of the C Language (Dennis M. Ritchie) || Bell Labs / Nokia || Artigo do autor || 1993 || https://www.nokia.com/bell-labs/about/dennis-m-ritchie/chist.html
Ken Thompson || Encyclopaedia Britannica || Enciclopédia || || https://www.britannica.com/biography/Kenneth-Lane-Thompson
@@ texto
## Uma linguagem nascida para escrever o Unix

A primeira versão do [Unix](/evento/unix), em 1969, foi escrita em linguagem de montagem, presa às instruções do minicomputador PDP-7. Ken Thompson logo quis uma linguagem de nível mais alto para escrever as ferramentas do sistema e criou a **B**, derivada da **BCPL**, que Martin Richards havia projetado em meados dos anos 1960. As duas eram linguagens "sem tipos": tudo era tratado como uma palavra da memória.

## Os limites do B no PDP-11

Quando o grupo passou para o PDP-11, por volta de 1970 e 1971, os problemas do B apareceram. O PDP-11 endereçava a memória byte a byte, e o B lidava mal com caracteres. Não havia suporte a números de ponto flutuante, o tratamento de ponteiros gerava trabalho extra e o código, executado por um interpretador, era lento demais para escrever um sistema operacional.

[[imagem 1]]

## De NB a C

Em 1971, Dennis Ritchie acrescentou tipos ao B, como `int` e `char`, e reescreveu o compilador para gerar instruções de máquina do PDP-11. O resultado foi chamado de **NB**, "new B", e durou pouco. Entre 1971 e 1973, a linguagem foi rebatizada de **C**. A mudança decisiva foi permitir que nomes de vetores se convertessem em ponteiros nas expressões, o que abriu espaço para um sistema de tipos mais completo, com **estruturas**. Por volta de 1972 e 1973, ganhou também um pré-processador.

```c Soma de 1 a 100 (C no padrão ANSI de 1989)
#include <stdio.h>

int main(void)
{
    int i, soma = 0;

    for (i = 1; i <= 100; i++)
        soma += i;

    printf("%d\n", soma);
    return 0;
}
```

É o mesmo programa mostrado nos verbetes de [FORTRAN](/evento/fortran) e de [COBOL](/evento/cobol-codasyl). Repare como o C é compacto: o laço inteiro cabe numa linha, e `soma += i` resume uma soma com atribuição.

## O teste decisivo: o verão de 1973

No verão de 1973, o núcleo do Unix foi reescrito em C. Era a prova de que a linguagem era eficiente o bastante para programar um sistema operacional. Entre 1977 e 1979, a necessidade de levar o Unix para outro computador, o Interdata 8/32, trouxe mais tipos (`unsigned`, `long`, `union` e enumerações) e uma ferramenta de verificação, o `lint`, voltadas à portabilidade.

## O livro e o padrão

Em 1978, Brian Kernighan e Dennis Ritchie publicaram *The C Programming Language*, conhecido como "K&R", que serviu como referência de fato da linguagem por mais de uma década. Em 1983, a ANSI formou o comitê X3J11, cujo padrão saiu em 1989 e foi adotado pela ISO como ISO/IEC 9899:1990. Ele trouxe protótipos de funções e as palavras `const` e `volatile`.

> **Nas palavras do criador.** Ritchie atribuiu o sucesso do C a ser pequena, próxima das máquinas reais, pragmática e estável entre implementações, e a resumiu como "quirky, flawed, and an enormous success" (peculiar, falha e um enorme sucesso).

## Legado

O C e a família de linguagens que ele inspirou, como C++ e [Java](/evento/java), estão entre as mais usadas da história. Sistemas operacionais, compiladores, bancos de dados e boa parte da infraestrutura de software foram escritos em C, e sua sintaxe, com chaves, ponto e vírgula e `for`, tornou-se familiar para várias gerações de programadores.

## Linha do tempo

:: 1969 | Ken Thompson cria a linguagem B para o PDP-7.
:: 1971 | Ritchie cria o NB, com tipos e compilação para o PDP-11.
:: 1973 | A linguagem já se chama C; o núcleo do Unix é reescrito nela.
:: 1978 | Publicação do livro de Kernighan e Ritchie.
:: 1989 | Padrão ANSI da linguagem C.
:: 1990 | Padrão adotado pela ISO (ISO/IEC 9899:1990).
