@@ fontes
Autonomia e Soberania Digital: a trajetória dos sistemas operacionais brasileiros no NCE/UFRJ e na Cobra Computadores || Gabriel P. Silva; Valéria M. Bastos; José Antonio S. Borges || Artigo acadêmico (WICS/CSBC 2026) || 2026 || https://sol.sbc.org.br/index.php/wics/article/view/43201
Projeto Memória NCE/UFRJ: década de 1980 || NCE/UFRJ || Página institucional || || https://memoria.nce.ufrj.br/decadas/1980-2/
Ícones da Computação || NCE/UFRJ || Página institucional || || https://memoria.nce.ufrj.br/icones-da-computacao/
PLURIX: a multiprocessing Unix-like operating system || N. Faller; P. Salenbauch || Artigo acadêmico || 1989 || https://semanticscholar.org/topic/Plurix/536060
@@ texto
## O UNIX que não se podia licenciar

Desde meados dos anos 1970, pesquisadores brasileiros que faziam doutorado no exterior voltavam acostumados ao [Unix](/evento/unix). Queriam o mesmo ambiente no Brasil, mas o licenciamento junto à AT&T, dona do sistema, não foi possível. Ao mesmo tempo, a [Política Nacional de Informática](/evento/lei-7-232-politica-nacional-de-informatica) incentivava o desenvolvimento de tecnologia no país.

[[imagem 1]]

## O PLURIX

Em **1982**, o NCE/UFRJ decidiu construir uma alternativa nacional: o **PLURIX**, um sistema operacional compatível com o UNIX no nível do usuário, feito sem o código da AT&T. O projeto foi coordenado por **Newton Faller**, com liderança técnica de **Pedro Salenbauch**, e desenvolvido junto com o **PEGASUS-32X**, um supermicrocomputador projetado para processamento paralelo, com processadores da família Motorola 68000. O primeiro protótipo funcional ficou pronto em **1984**.

[[interativo linhagem-unix]]

Duas características chamam atenção:

- o PLURIX partiu do comportamento do **UNIX versão 7** e depois foi adaptado em direção à compatibilidade com o **System V**;
- foi projetado para **multiprocessamento simétrico**, com vários processadores trabalhando em pé de igualdade, algo pouco comum naquela época.

O sistema foi licenciado a empresas brasileiras, entre elas a Embracomp.

O protótipo de 1984 ainda não era um sistema completo. Segundo o Projeto Memória do NCE, foi em **1987**, com recursos do FIPEC, fundo de apoio à pesquisa do Banco do Brasil, que o PLURIX ganhou utilitários, bibliotecas e compilador C, e passou a poder ser usado no dia a dia. As fontes também divergem sobre a duração do projeto: o artigo do WICS fala em protótipo em 1984, e o repositório do código derivado descreve o sistema como concebido entre 1982 e 1986. As datas medem etapas diferentes, do protótipo ao sistema completo.

> **Compatível, mas não copiado.** Ser "compatível no nível do usuário" significa que os comandos e programas se comportam como no UNIX, mesmo com o código interno escrito do zero.

## Descendentes

O PLURIX deu origem a dois sistemas. O **MULPLIX**, adaptado ao multiprocessador científico MULTIPLUS, do próprio NCE, teve a primeira versão operacional em novembro de 1991. O [TROPIX](/evento/tropix-sistema-operacional-do-nce-ufrj-para-pcs) levou a mesma base aos computadores pessoais. Na indústria, a Cobra seguiu um caminho paralelo com o [SOX](/evento/sox-sistema-operacional-da-cobra-compativel-com-unix).

## Linha do tempo

:: Meados dos anos 1970 | Pesquisadores brasileiros conhecem o UNIX no exterior.
:: 1982 | O NCE inicia o PLURIX, com o PEGASUS-32X.
:: 1984 | Primeiro protótipo funcional.
:: 1987 | Com recursos do FIPEC, o PLURIX vira sistema completo, com compilador C.
:: 1989 | Faller e Salenbauch publicam artigo sobre o sistema.
:: 11/1991 | Primeira versão do MULPLIX.
