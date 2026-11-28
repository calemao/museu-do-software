@@ fontes
History of Linux || Wikipédia (en) || Enciclopédia || || https://en.wikipedia.org/wiki/History_of_Linux
Linus Torvalds Gives GPL Credit for Linux's Success (eWeek, 2016) || eWeek || Reportagem || 2016 || https://www.eweek.com/enterprise-apps/linus-torvalds-gives-gpl-credit-for-linux-s-success/
The GNU Project (Richard Stallman) || GNU Project || Texto do autor || || https://www.gnu.org/gnu/thegnuproject.html
@@ texto
## Um estudante, um 386 e o MINIX

Em 1991, Linus Torvalds estudava ciência da computação na Universidade de Helsinque, na Finlândia, e queria explorar os recursos do processador Intel 386 do seu novo PC. Usava o **MINIX**, sistema parecido com o Unix que o professor Andrew Tanenbaum havia lançado em 1987 para fins didáticos, e o compilador **GCC**, do [Projeto GNU](/evento/projeto-gnu). Insatisfeito com as limitações do MINIX, começou a escrever o próprio núcleo.

[[imagem 1]]

## A mensagem de 25 de agosto de 1991

Nesse dia, Torvalds postou no grupo de discussão `comp.os.minix` que estava fazendo um sistema operacional livre para computadores 386, descrevendo o projeto como "just a hobby" (só um passatempo), sem a pretensão de ser grande e profissional. No pós-escrito, avisava que o código não era portável e dependia de recursos específicos do 386.

A versão 0.01 foi publicada em 17 de setembro de 1991.

## A decisão que mudou tudo: a GPL

As primeiras versões ainda não eram software livre: tinham uma licença do próprio Torvalds, com restrições. Nas notas da versão 0.12, Torvalds propôs adotar a **GPL**, a licença do Projeto GNU, que passou a valer a partir de 1º de fevereiro de 1992. Com isso, qualquer pessoa poderia usar, estudar, modificar e redistribuir o código, desde que as versões derivadas continuassem livres.

Décadas depois, Torvalds atribuiu à GPL boa parte do sucesso do Linux: a licença garantia que melhorias feitas por empresas e voluntários voltassem para o projeto.

> **"O Linux é obsoleto".** No fim de janeiro de 1992, o próprio Tanenbaum criticou o projeto no mesmo grupo de discussão. Para ele, um núcleo monolítico, em que todo o sistema roda como um único programa, era uma escolha ultrapassada diante dos micronúcleos, e a dependência do 386 limitava o futuro do sistema. O debate entre os dois virou um clássico da história do software.

## Kernel, não sistema completo

O Linux é um **kernel**: o núcleo que gerencia processos, memória, arquivos e dispositivos. Sozinho, ele não forma um sistema utilizável. O que as pessoas instalam é uma **distribuição**, que reúne o kernel, as ferramentas do Projeto GNU, interfaces gráficas, aplicativos e um sistema para instalar e atualizar programas. O diagrama abaixo mostra como essas camadas se encaixam; a história das ferramentas está no verbete do [Projeto GNU](/evento/projeto-gnu).

[[interativo camadas-gnu-linux]]

As distribuições surgiram cedo: o **Slackware**, a mais antiga ainda em atividade, e o projeto **Debian** são de 1993. No Brasil, a [Conectiva](/evento/conectiva-linux), de Curitiba, traduziu o Slackware para o português e se tornou uma das distribuições mais relevantes do país.

[[imagem 2]]

## Um modelo de desenvolvimento

O Linux também ficou conhecido pela forma como é feito. Milhares de pessoas e empresas contribuem pela internet, com mantenedores responsáveis por cada parte do código e Torvalds coordenando as versões. Em 2007, duas organizações que apoiavam o projeto se fundiram para formar a **Linux Foundation**.

> **Curiosidade.** Torvalds anunciou em 1996 que o mascote do Linux seria um pinguim. O nome **Tux** foi sugerido depois por James Hughes.

## Legado

O kernel Linux está hoje em servidores, supercomputadores, roteadores e dispositivos embarcados. Também é a base do **Android**: em 2013, sistemas Android já respondiam por cerca de 75% do mercado de smartphones. Nem todo sistema com kernel Linux usa as ferramentas GNU, e o Android é o exemplo mais conhecido, o que reforça a importância de distinguir o kernel do sistema completo.

## Linha do tempo

:: 1987 | Tanenbaum lança o MINIX.
:: 25/08/1991 | Torvalds anuncia o projeto em comp.os.minix.
:: 17/09/1991 | Versão 0.01.
:: 01/02/1992 | O Linux passa a ser distribuído sob a GPL.
:: 1993 | Surgem o Slackware e o Debian.
:: 1994 | Versão 1.0 do kernel.
:: 2007 | Criação da Linux Foundation.
