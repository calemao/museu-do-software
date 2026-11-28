@@ fontes
PDP-7 || Wikipédia (en) || Enciclopédia || || https://en.wikipedia.org/wiki/PDP-7
Ken Thompson: biografia || Bell Labs (arquivo) || Página institucional || || https://www.bell-labs.com/unix-history/thompsonbio.html
@@ texto
## Contexto

No fim dos anos 1960, os Bell Labs, centro de pesquisa da companhia telefônica AT&T, participavam do **Multics**, um ambicioso sistema de tempo compartilhado. Entre 1968 e 1969, a empresa foi se retirando do projeto. O pequeno grupo que ainda trabalhava nele, com Ken Thompson e Dennis Ritchie, queria continuar tendo um ambiente confortável para programar, ainda que em escala bem menor.

[[imagem 1]]

## Do quadro-negro ao PDP-7

Em 1969, Thompson, Rudd Canaday e Ritchie desenharam num quadro-negro a estrutura de um sistema de arquivos. Thompson fez a maior parte do projeto e o implementou em linguagem de montagem num **PDP-7**, um minicomputador da DEC lançado em 1964, do qual se fabricaram cerca de 120 unidades. Ritchie conta que sua contribuição foi a ideia dos **arquivos de dispositivo**: tratar terminais, discos e impressoras como se fossem arquivos comuns.

[[imagem 2]]

O nome veio depois, já em 1970: Brian Kernighan sugeriu "Unix", um trocadilho com o nome Multics.

## O primeiro cliente: o departamento de patentes

Para trocar o PDP-7 por uma máquina melhor, a equipe propôs em 1970 a compra de um **PDP-11**, de cerca de 65 mil dólares, encomendado em maio daquele ano. A justificativa foi um sistema de edição e formatação de textos. Em meados de 1971, o grupo já oferecia esse serviço ao departamento de patentes dos Bell Labs, onde três datilógrafas usaram o sistema no segundo semestre.

## Ideias que ficaram

- **Tudo é arquivo:** dispositivos aparecem no mesmo sistema de arquivos que documentos e programas.
- **fork e exec:** um processo cria uma cópia de si mesmo e a substitui por outro programa. Segundo Ritchie, o mecanismo foi projetado e implementado em poucos dias.
- **Pipes:** propostos por Doug McIlroy e instalados em 1972, ligam a saída de um programa à entrada de outro, como em `ls | sort`.

> **Curiosidade.** No artigo em que conta essa história, apresentado em 1979 numa conferência em Sydney, Ritchie avisa que, no texto, "nós" quase sempre quer dizer Thompson, com alguma ajuda dele.

## Reescrito em C

Em 1973, o núcleo do sistema foi reescrito em **C**, linguagem que Ritchie desenvolvia desde 1971 a partir da linguagem B, de Thompson. A mudança também trouxe a multiprogramação e, por ter o núcleo numa linguagem de alto nível, facilitou levar o Unix a outros computadores (veja o verbete Linguagem C).

## Legado

O Unix deu origem a uma família inteira de sistemas. No Brasil, nos anos 1980, surgiram sistemas compatíveis desenvolvidos no país, como o PLURIX, do NCE/UFRJ, e o SOX, da Cobra. O [Linux](/evento/linux), criado em 1991, também segue o modelo do Unix.

## Linha do tempo

:: 1969 | Bell Labs deixa o Multics; Thompson cria o sistema no PDP-7.
:: 1970 | Kernighan sugere o nome Unix; o PDP-11 é encomendado.
:: 1971 | Serviço de textos para o departamento de patentes.
:: 1972 | Pipes, por sugestão de Doug McIlroy.
:: 1973 | Núcleo reescrito em C.
