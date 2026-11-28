@@ fontes
Resumos de dissertações 1969–1973 || Departamento de Informática da PUC-Rio || Documento institucional || || https://bib-di.inf.puc-rio.br/ftp/pub/docs/theses/ABSTRACTS69-73
História do Departamento de Informática || Departamento de Informática da PUC-Rio || Página institucional || || https://www.inf.puc-rio.br/en/?p=130
Recursion (computer science) || Wikipedia || Enciclopédia || || https://en.wikipedia.org/wiki/Recursion_(computer_science)
@@ texto
## Um FORTRAN que não podia chamar a si mesmo

O [FORTRAN](/evento/fortran) dos anos 1960 não permitia **recursividade**: um subprograma não podia chamar a si mesmo, direta ou indiretamente. A razão era técnica. Os compiladores reservavam um único lugar fixo na memória para as variáveis e o endereço de retorno de cada subprograma. Se ele chamasse a si mesmo, a nova chamada apagaria os dados da anterior.

[[imagem 1]]

Linguagens como o ALGOL 60 já admitiam recursão, usando uma **pilha**: a cada chamada, um novo espaço é empilhado, e ele é removido quando a chamada termina.

[[interativo recursao]]

## A dissertação de 1969

Em novembro de 1969, Simão Sirineo Toscani apresentou no Departamento de Informática da PUC-Rio a dissertação de mestrado **"Recursividade em FORTRAN"**, orientada por Raphael Chrisóstomo Barbosa da Silva. Segundo o resumo registrado pelo departamento, Toscani:

- **modificou o compilador FORTRAN IV** do IBM 7044 da universidade, para aceitar subprogramas recursivos;
- **acrescentou uma sub-rotina auxiliar** à biblioteca do sistema operacional, encarregada das operações de pilha que a recursão exige.

O trabalho tem 48 páginas e está entre as primeiras dissertações do mestrado da PUC-Rio, cuja primeira turma regular começou em março de 1968.

## A máquina

O IBM 7044 tinha sido cedido pela IBM à PUC-Rio no fim dos anos 1960 e ficava no Rio Datacentro. Tinha 32 mil palavras de 36 bits, cerca de 180 mil bytes, e era, segundo a universidade, o maior centro de computação científica do país naquele momento.

> **Mexer no compilador.** Mais do que usar o FORTRAN, o trabalho alterou a ferramenta que traduz a linguagem. É um exemplo do domínio de software de sistema que os grupos brasileiros já tinham no fim dos anos 1960.

## Depois

A recursão chegou oficialmente ao FORTRAN apenas na norma Fortran 90. Ela hoje é recurso básico de praticamente todas as linguagens de programação. A dissertação de Toscani é um registro de como pesquisadores brasileiros adaptavam as ferramentas importadas para conceitos que a linguagem original ainda não oferecia.

## Linha do tempo

:: 1957 | Primeiro compilador FORTRAN, sem recursão.
:: 1960 | O ALGOL 60 admite procedimentos recursivos.
:: 03/1968 | Começa o mestrado em Informática da PUC-Rio.
:: 11/1969 | Toscani apresenta "Recursividade em FORTRAN".
:: 1991 | A norma Fortran 90 passa a admitir recursão.
