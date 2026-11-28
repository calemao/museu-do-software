@@ fontes
Estudo e Implantação de Um Compilador Snobol (ficha da dissertação) || PESC/COPPE-UFRJ || Ficha de dissertação || 1971 || https://cos.ufrj.br/index.php/en/publicacoes-pesquisa/details/20/2761
Estudo e Implantação de Um Compilador Snobol (repositório institucional) || Guilherme Chagas Rodrigues, UFRJ || Dissertação de mestrado || 1971 || https://hdl.handle.net/11422/3730
SNOBOL || Wikipedia || Enciclopédia || || https://en.wikipedia.org/wiki/SNOBOL
@@ texto
## Uma linguagem para manipular texto

A maioria das linguagens dos anos 1960 nasceu para fazer contas, como o [FORTRAN](/evento/fortran), ou para processar registros comerciais, como o [COBOL](/evento/cobol-codasyl). O **SNOBOL** tinha outro foco: **manipular textos**. Criado nos Bell Labs entre 1962 e 1967 por David Farber, Ralph Griswold e Ivan Polonsky, ele trazia como recurso central a **busca de padrões** em cadeias de caracteres, algo como as expressões regulares usadas hoje, mas mais poderoso. Era usado em processamento de linguagem natural, em análise de textos literários e na construção de compiladores.

## A dissertação de 1971

Em 1971, **Guilherme Chagas Rodrigues** defendeu na COPPE/UFRJ, sob orientação de **Denis França Leite**, a dissertação **"Estudo e Implantação de Um Compilador Snobol"**, voltada a um compilador SNOBOL para o **IBM 1130**, o computador do centro de computação da universidade. O trabalho está catalogado no programa de Engenharia de Sistemas e Computação da COPPE e no repositório institucional da UFRJ.

[[imagem 1]]

> **Um desafio de memória.** O SNOBOL cria e descarta cadeias de texto o tempo todo durante a execução, o que exige gerenciar a memória dinamicamente. Implementar isso no IBM 1130, uma máquina com poucas milhares de palavras de memória, era um problema técnico considerável. A ficha da dissertação não detalha as soluções adotadas.

[[interativo compilacao]]

## Contexto

A dissertação é parte de um conjunto de trabalhos feitos no fim dos anos 1960 e início dos 1970 em torno do IBM 1130, nas universidades brasileiras: o [COPPEFOR](/evento/coppefor-compilador-fortran-residente-da-coppe-ufrj), na própria COPPE, o [montador NAP](/evento/nap-montador-assembler-para-o-ibm-1130-puc-rio), na PUC-Rio, e o [BASIC do ITA](/evento/basic-para-o-ibm-1130-ita). Juntos, mostram a formação de uma comunidade local capaz de implementar linguagens de programação, e não apenas de usá-las.

## Linha do tempo

:: 1962–1967 | Farber, Griswold e Polonsky criam o SNOBOL nos Bell Labs.
:: 1966 | A COPPE/UFRJ recebe seu IBM 1130.
:: 1971 | Dissertação sobre a implantação de um compilador SNOBOL na COPPE/UFRJ.
