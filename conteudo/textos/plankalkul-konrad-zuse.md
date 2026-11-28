@@ fontes
The "Plankalkül" of Konrad Zuse: A Forerunner of Today's Programming Languages || F. L. Bauer; H. Wössner || Artigo acadêmico (Communications of the ACM) || 1972 || https://web.njit.edu/~evank/download/plankalkul.pdf
Plankalkül || Wikipedia || Enciclopédia || || https://en.wikipedia.org/wiki/Plankalk%C3%BCl
Plankalkül (trabalho de conclusão sobre a linguagem e sua implementação de 2000) || Bram Bruines, Radboud Universiteit || Trabalho acadêmico || 2010 || https://www.cs.ru.nl/bachelors-theses/2010/Bram_Bruines___0213837___Plankalkul.pdf
Key Contributions of Konrad Zuse to the History of Computer Design and Software || HistoryofInformation.com || Artigo de referência || || https://www.historyofinformation.com/detail.php?id=613
@@ texto
## Um engenheiro isolado em Berlim

Konrad Zuse era engenheiro civil e trabalhava fazendo cálculos de estruturas, uma tarefa longa e repetitiva. Para se livrar dela, passou a construir máquinas de calcular no apartamento dos pais, em Berlim. Em 12 de maio de 1941 ficou pronta a **Z3**, uma máquina eletromecânica com cerca de 2.400 relés, controlada por programa. Entre 1936 e 1945, Zuse trabalhou quase sem contato com os pesquisadores de outros países, em plena guerra.

[[imagem 1]]

As máquinas de Zuse liam as instruções em fita perfurada, uma depois da outra. Faltava uma forma de escrever programas em um nível mais próximo do problema do que das operações da máquina. É dessa necessidade que nasce o Plankalkül.

## O "cálculo de planos"

Entre 1942 e 1945, Zuse projetou o **Plankalkül** (algo como "cálculo de planos"), considerado a primeira linguagem de programação de alto nível concebida para um computador. Em 1945, descreveu a linguagem em um manuscrito que não chegou a ser publicado; com o fim da guerra e a destruição da maior parte de suas máquinas, o trabalho ficou sem continuidade. Um artigo curto saiu em 1948, sem grande repercussão.

Em Plankalkül, um programa é formado por **planos**: blocos que recebem valores de entrada, fazem operações e devolvem resultados, como as funções das linguagens atuais. A linguagem já tinha:

- **atribuição** de valores a variáveis;
- **condições** e **laços de repetição**;
- **tipos de dados compostos**, montados a partir de um único tipo primitivo, o bit (o "valor sim ou não");
- **vetores e estruturas**, além de números em ponto flutuante.

Como exemplo de uso, Zuse começou em 1942 a escrever em Plankalkül um programa para jogar xadrez.

> **Uma notação no papel.** Zuse nunca implementou o Plankalkül em nenhuma de suas máquinas da série Z. A linguagem existiu por décadas apenas como notação escrita, com uma grafia bidimensional, em que índices e tipos ficavam em linhas abaixo das variáveis.

## Redescoberta

O texto completo foi publicado com comentários em 1972. No mesmo ano, Friedrich L. Bauer e Hans Wössner analisaram a linguagem na revista *Communications of the ACM* e se disseram surpresos com o quanto ela já continha recursos comuns às linguagens de programação da época. O primeiro compilador foi feito por Joachim Hohmann, em sua tese de 1975. Outras implementações independentes vieram em 1998 e em 2000, esta na Universidade Livre de Berlim.

## Lugar na história

O Plankalkül não influenciou diretamente as linguagens que se espalharam nos anos 1950: quando foi conhecido de forma ampla, o [FORTRAN](/evento/fortran) e o [COBOL](/evento/cobol-codasyl) já eram usados no mundo todo. Seu valor histórico está em mostrar que, ainda nos anos 1940, a ideia de uma linguagem independente das instruções da máquina já tinha sido formulada. Ele divide esse período de fundamentos com a [Nota G de Ada Lovelace](/evento/note-g-de-ada-lovelace), com o artigo de [Turing sobre computabilidade](/evento/turing-on-computable-numbers) e com o [relatório do EDVAC](/evento/first-draft-of-a-report-on-the-edvac), trabalhos feitos de forma independente uns dos outros.

## Linha do tempo

:: 1941 | Zuse conclui a Z3, em Berlim.
:: 1942–1945 | Projeto do Plankalkül; começa um programa de xadrez na linguagem.
:: 1945 | Descrição completa em manuscrito não publicado.
:: 1948 | Artigo curto sobre a linguagem.
:: 1972 | Publicação comentada e análise de Bauer e Wössner.
:: 1975 | Primeiro compilador, na tese de Joachim Hohmann.
:: 2000 | Implementação na Universidade Livre de Berlim.
