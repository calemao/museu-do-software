@@ fontes
Autonomia e Soberania Digital: a trajetória dos sistemas operacionais brasileiros no NCE/UFRJ e na Cobra Computadores || Gabriel P. Silva; Valéria M. Bastos; José Antonio S. Borges || Artigo acadêmico (WICS/CSBC 2026) || 2026 || https://sol.sbc.org.br/index.php/wics/article/view/43201
Ícones da Computação || NCE/UFRJ || Página institucional || || https://memoria.nce.ufrj.br/icones-da-computacao/
tropix-kernel (código-fonte) || Unix History, GitHub || Repositório de código || || https://github.com/unix-history/tropix-kernel
@@ texto
## Do supermicro ao PC

Nos anos 1990, o computador pessoal com processador Intel x86 se tornou a máquina mais comum do mundo, inclusive nas universidades brasileiras. O NCE/UFRJ levou para ela a experiência acumulada com o [PLURIX](/evento/plurix-sistema-operacional-tipo-unix-do-nce-ufrj): o resultado foi o **TROPIX**.

[[imagem 1]]

## O sistema

O TROPIX é um desdobramento direto do PLURIX. Funcionou primeiro no supermicrocomputador PEGASUS-32X e depois foi **portado para a arquitetura Intel x86**. Segue a filosofia do [Unix](/evento/unix): é **multiusuário** e **multitarefa**. A coordenação foi de **Pedro Salenbauch** e **Oswaldo Vernet**.

Ao longo de sua evolução, o sistema ganhou:

- suporte à interface gráfica X Window;
- *threads*, memória compartilhada e semáforos para os programas dos usuários;
- suporte à internet.

[[interativo linhagem-unix]]

## Software livre

O TROPIX foi distribuído sob a **licença GNU GPL**, a mesma criada pelo [Projeto GNU](/evento/projeto-gnu), e usava o compilador C do GNU na versão para PC. Seu código-fonte continua disponível, inclusive em um repositório público de história do Unix no GitHub.

> **Contemporâneo do Linux.** O TROPIX chegou aos PCs na mesma década do [Linux](/evento/linux), que acabou se tornando o sistema livre dominante. O TROPIX ficou restrito ao meio acadêmico, mas é um registro de que o Brasil tinha seu próprio sistema do tipo Unix para PC.

## Quando o TROPIX chegou ao PC

As datas desta passagem não são exatas. O repositório público do código registra que o sistema foi levado em **1987** ao computador **ICARUS**, ainda antes dos PCs. O Núcleo de Memória do NCE conta que, com o fim da reserva de mercado e a chegada dos microcomputadores, Pedro Salenbauch assumiu o desafio de levar para o PC o sistema que rodava no PEGASUS. Nenhuma das fontes consultadas dá o ano exato do porte para a arquitetura x86, por isso o museu usa a década, **anos 1990**, em vez de inventar uma data.

## Legado

Com o TROPIX termina a linhagem de sistemas operacionais do NCE iniciada com o [SOCO](/evento/soco-primeiro-sistema-operacional-do-nce-ufrj), nos anos 1970. A preservação do código permite que ele seja estudado hoje, como documento histórico e como exemplo de projeto de sistema operacional.

## Linha do tempo

:: 1982–1984 | PLURIX, base do TROPIX.
:: 1987 | O sistema é levado ao computador ICARUS, segundo o repositório do código.
:: Anos 1990 | O TROPIX é portado para PCs com processador Intel x86.
:: Anos 1990 | Distribuição sob a licença GNU GPL.
