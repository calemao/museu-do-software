@@ fontes
The GNU Project (Richard Stallman) || GNU Project || Texto do autor || || https://www.gnu.org/gnu/thegnuproject.html
Initial Announcement (27/09/1983) || GNU Project || Documento original || 1983 || https://www.gnu.org/gnu/initial-announcement.html
What is Free Software? || GNU Project / Free Software Foundation || Documento oficial || || https://www.gnu.org/philosophy/free-sw.html
GNU General Public License, version 1 || Free Software Foundation || Documento original || 1989 || https://www.gnu.org/licenses/gpl-1.0
Free software || Encyclopaedia Britannica || Enciclopédia || || https://www.britannica.com/science/free-software
@@ texto
## Contexto: o fim de uma comunidade

Em 1971, Richard Stallman começou a trabalhar no Laboratório de Inteligência Artificial do MIT, onde havia uma longa tradição de compartilhar programas: quem melhorava um software repassava as mudanças aos colegas. No início dos anos 1980, essa cultura se desfez. Em 1981, a empresa Symbolics contratou a maior parte dos programadores do laboratório, e em 1982 o MIT trocou seu sistema operacional próprio por um sistema comercial, cujo código não podia ser estudado nem compartilhado.

[[imagem 1]]

Stallman costuma contar um episódio que resume a mudança: ao tentar corrigir um problema de uma impressora do laboratório, teve negado o acesso ao código-fonte do programa que a controlava. Para ele, a questão deixava de ser técnica e passava a ser ética: quem usa um programa deveria poder entendê-lo e adaptá-lo.

## O anúncio de 27 de setembro de 1983

Nessa data, Stallman anunciou o **GNU**, nome recursivo que significa "GNU's Not Unix" ("GNU não é Unix"). A proposta era construir um sistema operacional completo e compatível com o [Unix](/evento/unix), a ser distribuído livremente a qualquer pessoa. O anúncio listava as primeiras peças: um núcleo (kernel), um editor de texto, um interpretador de comandos (shell), um compilador de C, um ligador e um montador.

A compatibilidade com o Unix era estratégica: permitia que usuários e programas migrassem aos poucos. Em janeiro de 1984, Stallman deixou o MIT para trabalhar no projeto em tempo integral.

## Livre como em liberdade, não como em grátis

O projeto deu nome a uma ideia: **software livre**. Em inglês, *free* significa tanto "livre" quanto "grátis", e o GNU sempre insistiu no primeiro sentido. Pela definição da Free Software Foundation, um programa é livre quando quem o usa tem quatro liberdades essenciais:

- **Liberdade 0:** executar o programa como quiser, para qualquer propósito;
- **Liberdade 1:** estudar como o programa funciona e modificá-lo, o que exige acesso ao código-fonte;
- **Liberdade 2:** redistribuir cópias para ajudar outras pessoas;
- **Liberdade 3:** distribuir versões modificadas.

> **Por que começa no zero?** A lista tinha três liberdades no início. A de executar o programa foi acrescentada depois, mas considerada tão fundamental que ficou em primeiro lugar, como "liberdade 0", uma piada com a contagem que começa em zero na programação.

Software livre pode ser vendido: a definição trata da liberdade de quem recebe o programa, não do preço.

## A GPL e o copyleft

Para garantir que essas liberdades não se perdessem quando alguém modificasse um programa, o projeto criou o **copyleft**: o autor usa o direito autoral para exigir que versões derivadas continuem livres. A **GNU General Public License (GPL)**, publicada em fevereiro de 1989, generalizou esse mecanismo para qualquer projeto. A versão 2 saiu em 1991 e a 3, em 2007.

## Ferramentas que viraram infraestrutura

Ao longo dos anos 1980, o projeto produziu peças que se tornaram onipresentes. O **GNU Emacs** começou a ser escrito em setembro de 1984 e ficou utilizável no início de 1985, mesmo ano em que Stallman fundou a **Free Software Foundation (FSF)**. Vieram depois o compilador que se tornaria o **GCC**, a biblioteca C (**glibc**), desenvolvida por Roland McGrath, e o shell **bash**, de Brian Fox.

## A peça que faltava: o kernel

Por volta de 1990, o sistema GNU estava quase completo, exceto pelo núcleo. O kernel do projeto, o **GNU Hurd**, atrasou, em parte porque dependia da liberação de outro software, o micronúcleo Mach. A lacuna foi preenchida por fora: em 1991, o estudante finlandês Linus Torvalds criou o [Linux](/evento/linux), que em 1992 passou a ser software livre. Combinado com as ferramentas GNU, formou um sistema operacional completo e livre.

[[interativo camadas-gnu-linux]]

## GNU/Linux ou Linux?

Stallman pede que o sistema completo seja chamado de **GNU/Linux**, para reconhecer que boa parte dele vem do Projeto GNU, e desaconselha chamá-lo apenas de "Linux". Na prática, o nome curto se popularizou. Para entender a história, vale separar três coisas: o **Projeto GNU** (ferramentas, bibliotecas e a filosofia do software livre), o **kernel Linux** (o núcleo) e as **distribuições** (pacotes prontos para instalar, que reúnem os dois e muitos outros programas).

## Legado

O GNU mostrou que era possível construir software de grande porte de forma colaborativa e aberta, e a GPL se tornou uma das licenças mais usadas do mundo. No Brasil, a [Conectiva](/evento/conectiva-linux), fundada em Curitiba, levou distribuições GNU/Linux em português a empresas e usuários a partir dos anos 1990.

## Linha do tempo

:: 1971 | Stallman entra no Laboratório de IA do MIT.
:: 27/09/1983 | Anúncio do Projeto GNU.
:: 01/1984 | Stallman deixa o MIT e começa a escrever o GNU.
:: 1985 | GNU Emacs utilizável; fundação da FSF.
:: 02/1989 | Primeira versão da GPL.
:: 1992 | Com o kernel Linux livre, surge um sistema GNU/Linux completo.
