@@ fontes
COPPEFOR: o compilador FORTRAN residente da COPPE/UFRJ || José Fabio Marinho de Araújo; Márcia Soeiro; Pedro Salenbauch || Artigo acadêmico (CLEI/SHIALC 2014) || 2014 || https://clei.org/site/wp-content/uploads/2022/11/proceedingsSHIALC2014.pdf
Sistema COPPE-FORTRAN (dissertação de mestrado) || PESC/COPPE-UFRJ || Ficha de dissertação || 1972 || https://pesc.coppe.ufrj.br/index.php/en/publicacoes-pesquisa/details/20/994
Projeto Memória NCE/UFRJ: década de 1970 || NCE/UFRJ || Página institucional || || https://memoria.nce.ufrj.br/decadas/1970-2/
Ícones da Computação || NCE/UFRJ || Página institucional || || https://memoria.nce.ufrj.br/icones-da-computacao/
Memórias da história da computação brasileira (apresentação) || Jayme Luiz Szwarcfiter, PESC/COPPE-UFRJ || Apresentação acadêmica || 2015 || https://pesc.coppe.ufrj.br/semana/2015/slides/slides_jayme.pdf
@@ texto
## Centenas de programas pequenos por dia

No fim dos anos 1960, o centro de computação da COPPE/UFRJ percebeu que cerca de **80% dos programas** que processava vinham de estudantes. Eram programas curtos, com cerca de 40 cartões em média, cheios de erros e quase sempre executados uma única vez. Chegavam às centenas, às vezes aos milhares, por dia.

O computador era um **IBM 1130**, que funcionava em lote: os alunos perfuravam os cartões, entregavam a uma recepcionista e voltavam depois para buscar a listagem impressa num escaninho. O sistema da IBM, porém, não fora pensado para esse tipo de uso: a cada programa, o compilador FORTRAN e o sistema operacional repetiam etapas lentas, e o tempo de espera crescia.

[[imagem 1]]

## Um compilador que ficava na memória

A resposta foi o **COPPEFOR**, escrito por **Pedro Salenbauch** em linguagem de montagem do 1130 e descrito em sua dissertação de mestrado de 1972. Ideias parecidas existiam em universidades norte-americanas e canadenses, como o PUFFT, de Purdue (1965), e o WATFOR, de Waterloo (1967), mas para outras máquinas. O COPPEFOR:

- assumia o controle da máquina enquanto um lote de programas de alunos era processado e só devolvia o controle ao sistema da IBM no fim do lote;
- ficava **inteiramente na memória** e lia o programa-fonte **uma única vez**;
- gerava o programa executável diretamente na memória, sem a etapa de ligação com bibliotecas;
- fazia pouca otimização, já que a maioria dos programas teria erros e nem chegaria a rodar;
- oferecia cerca de **500 mensagens de erro em português**, na compilação e na execução.

O artigo de 2014 sobre o compilador informa que ele era, em média, **25 vezes mais rápido** que o compilador do fabricante para esse tipo de programa. Funcionava na configuração mínima do 1130, com 4 mil palavras de memória.

[[interativo compilacao]]

## Distribuído de graça

O COPPEFOR foi distribuído gratuitamente a qualquer universidade que o pedisse. Além da UFRJ, o usaram a UFRGS, o ITA e o IME; universidades latino-americanas também pediram cópias. Segundo os autores, foi o início de uma prática que o Núcleo de Computação Eletrônica (NCE), nome que o centro recebeu em 1972, manteve com seus programas, como o [PLURIX](/evento/plurix-sistema-operacional-tipo-unix-do-nce-ufrj) e o [TROPIX](/evento/tropix-sistema-operacional-do-nce-ufrj-para-pcs).

> **Mensagens em português.** Para um estudante dos anos 1970, receber o erro explicado na própria língua, e não um código numérico em inglês, encurtava muito o caminho entre o cartão perfurado e o programa funcionando.

## O autor

Antes do COPPEFOR, ainda como aluno do ITA, Salenbauch tinha feito com Orlandoski um [compilador BASIC para o IBM 1130](/evento/basic-para-o-ibm-1130-ita). Mais tarde, participou da liderança técnica do PLURIX e coordenou o TROPIX no NCE/UFRJ.

## Linha do tempo

:: 1965–1967 | PUFFT (Purdue) e WATFOR (Waterloo), compiladores rápidos para estudantes.
:: 1966 | A COPPE/UFRJ recebe seu IBM 1130.
:: 1969 | Salenbauch e Orlandoski fazem um compilador BASIC no ITA.
:: 1972 | Dissertação de Salenbauch sobre o compilador; o centro passa a se chamar NCE.
:: Anos 1970 | O COPPEFOR é distribuído a outras universidades.
