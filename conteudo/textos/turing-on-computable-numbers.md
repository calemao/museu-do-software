@@ fontes
Alan Turing (Andrew Hodges) || Stanford Encyclopedia of Philosophy || Enciclopédia acadêmica || || https://plato.stanford.edu/entries/turing/
Turing Machines (Liesbeth De Mol) || Stanford Encyclopedia of Philosophy || Enciclopédia acadêmica || || https://plato.stanford.edu/entries/turing-machine/
@@ texto
## Uma pergunta sobre os limites da matemática

Em 1935, num curso do matemático Max Newman em Cambridge, o jovem Alan Turing conheceu dois temas que dominavam a lógica da época: o teorema da incompletude de Kurt Gödel, de 1931, e o **Entscheidungsproblem** ("problema da decisão") proposto por David Hilbert. A pergunta de Hilbert era ambiciosa: existe um procedimento mecânico capaz de decidir, para qualquer afirmação da lógica, se ela pode ou não ser demonstrada?

[[imagem 1]]

Para responder, Turing precisava antes definir com precisão o que significa "procedimento mecânico". Trabalhou sozinho por cerca de um ano e, em abril de 1936, apresentou o resultado a Newman. O artigo, *On Computable Numbers, with an application to the Entscheidungsproblem*, saiu nos *Proceedings of the London Mathematical Society* em 1936.

## Uma máquina feita de ideias

Turing imaginou uma máquina abstrata, que nunca precisou existir fisicamente. Ela tem uma **fita** dividida em casas, cada uma com um símbolo; uma **cabeça** que lê uma casa por vez, pode escrever nela e andar uma casa para a esquerda ou para a direita; e um conjunto finito de **estados**. O que a máquina faz a cada passo depende apenas do estado em que ela está e do símbolo que está lendo. Toda a "inteligência" está numa **tabela de instruções**: para cada combinação de estado e símbolo, o que escrever, para onde andar e qual o próximo estado.

Essa tabela é, na prática, um programa. A máquina abaixo segue exatamente esse modelo.

[[interativo maquina-turing]]

## A máquina universal: programas como dados

A ideia mais profunda do artigo é a **máquina universal**: uma única máquina que lê, na própria fita, a descrição codificada de qualquer outra máquina de Turing e imita seu comportamento passo a passo. Tudo o que uma máquina de Turing pode calcular, essa máquina também pode.

> **Por que isso importa para o software?** A máquina universal trata a descrição de uma máquina, ou seja, um programa, como um dado qualquer, que pode ser guardado, lido e manipulado. É o mesmo princípio que permite a um computador atual carregar e executar programas diferentes sem trocar de hardware.

## A resposta de Turing: não

Com seu modelo, Turing mostrou que não existe um procedimento geral capaz de decidir, para toda afirmação da lógica de primeira ordem, se ela é demonstrável. A resposta ao problema de Hilbert era negativa. Um problema muito próximo, conhecido hoje como **problema da parada** (saber se um programa qualquer termina ou roda para sempre), também não tem solução geral.

Turing não chegou sozinho a esse tipo de resultado. Nos Estados Unidos, Alonzo Church havia definido a noção de cálculo efetivo pouco antes, usando outro formalismo, o cálculo lambda. Depois se demonstrou que as duas definições têm o mesmo alcance. A ideia de que tudo o que é efetivamente calculável pode ser calculado por uma máquina de Turing ficou conhecida como **tese de Church-Turing**. É uma tese, e não um teorema: não pode ser provada, mas até hoje ninguém encontrou um contraexemplo convincente.

## Do papel aos computadores reais

Entre 1936 e 1938, Turing fez o doutorado em Princeton, sob orientação de Church. Na Segunda Guerra, trabalhou em Bletchley Park, principalmente na quebra das mensagens cifradas pela máquina alemã Enigma. A partir de 1945, no National Physical Laboratory, em Londres, projetou um computador eletrônico de programa armazenado e escreveu o relatório *Proposed Electronic Calculator* (1946). Em 1948, mudou-se para a Universidade de Manchester, onde ajudou a planejar o software do computador pioneiro de lá. Em 1950, publicou *Computing Machinery and Intelligence*, o artigo que propôs o hoje chamado teste de Turing. Morreu em 7 de junho de 1954, em Wilmslow, na Inglaterra.

## A influência: o que se sabe e o que se discute

Para o historiador Andrew Hodges, o computador moderno nasce da maneira como Turing formalizou o comportamento mecânico em 1936. Mas é preciso cuidado com a cronologia: em 1936 nenhum computador desse tipo existia, e o relatório de John von Neumann sobre o [EDVAC](/evento/first-draft-of-a-report-on-the-edvac) apareceu em 1945, antes do relatório de Turing. Alguns historiadores, como Martin Davis, defendem que von Neumann tirou sua ideia central do contato com o trabalho lógico de Turing; essa é uma interpretação, não um fato estabelecido.

Há um consenso mais firme num ponto: nos primeiros anos, a dificuldade de construir o hardware eletrônico dominava as discussões, e as ideias de Turing sobre software passaram em grande parte despercebidas.

> **Curiosidade.** No artigo de 1936, Turing não chamava os estados da máquina de "estados", mas de *m-configurations* (configurações da máquina).

## Linha do tempo

:: 1931 | Gödel publica o teorema da incompletude.
:: 1935 | Turing conhece o Entscheidungsproblem no curso de Max Newman.
:: 1936 | Publicação de On Computable Numbers.
:: 1938 | Doutorado em Princeton, orientado por Alonzo Church.
:: 1946 | Relatório Proposed Electronic Calculator, no NPL.
:: 1950 | Computing Machinery and Intelligence, na revista Mind.
