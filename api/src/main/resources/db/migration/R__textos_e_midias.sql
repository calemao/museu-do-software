-- GERADO por scripts/gerar_textos.py a partir de conteudo/textos/*.md e conteudo/midias.txt.
-- Nao edite a mao. Migracao repetivel: o Flyway a reaplica quando o conteudo muda.
DELETE FROM midia;
DELETE FROM evento_fonte WHERE fonte_id IN (SELECT id FROM fonte WHERE origem = 'texto');
DELETE FROM fonte WHERE origem = 'texto';
UPDATE evento SET texto = NULL;

-- censo-brasileiro-com-cartoes-perfurados
UPDATE evento SET texto = '## Contexto

No começo do século XX, contar a população do Brasil era um desafio de logística. O recenseamento de 1872 havia registrado 9,9 milhões de habitantes, e os levantamentos seguintes enfrentaram problemas: o censo do Distrito Federal de 1900 chegou a ser anulado e refeito em 1906.

Em 1907, o médico sanitarista **José Luiz Sayão de Bulhões Carvalho** assumiu a Diretoria Geral de Estatística (DGE), órgão federal criado em 1871, e dedicou anos à preparação de um levantamento nacional confiável.

## O recenseamento de 1920

Com data de referência em 1º de setembro de 1920, o censo levou cinco anos para ser preparado e, pela primeira vez, unificou a coleta em todos os estados e municípios. Foram mobilizados **18.172 recenseadores** em 643 municípios. Além da população, houve um censo econômico, com dados de produção, estoques, pessoal empregado e máquinas das propriedades rurais e das fábricas.

## Dados que viram furos

Para dar conta do volume, a DGE adotou o sistema criado por **Herman Hollerith** para o censo dos Estados Unidos de 1890. Cada resposta era registrada como um furo numa posição definida de um cartão de papel. Na tabuladora, pinos atravessavam os furos e fechavam circuitos elétricos que avançavam contadores, somando os resultados sem contagem manual.

[[imagem 1]]

Um acordo com a Tabulating Machine Company, empresa que deu origem à IBM, trouxe **110 máquinas de perfurar cartões**. Uma equipe de 382 pessoas transformou os questionários em **44 milhões de cartões**.

> **Por que isso está num museu do software?** Representar informação como posições codificadas num cartão, para que uma máquina a processe, é a ideia que os primeiros computadores herdaram. Durante décadas, programas e dados continuaram a ser escritos em cartões perfurados.

## Resultados

Os questionários começaram a chegar à DGE em 20 de novembro de 1920; os últimos, só em fevereiro de 1922. O censo contou **30,6 milhões de habitantes** e registrou 648.153 estabelecimentos agrícolas e 13.336 fábricas, contra 2.983 em 1907. Os resultados saíram em 19 volumes, a partir de 1924.

- São Paulo e Minas Gerais concentravam 53,3% da área cultivada.
- O milho ocupava 36,9% da área plantada, e o café, 33,3%.
- O país tinha 6,13 milhões de trabalhadores rurais.

> **Curiosidade.** Bulhões Carvalho apresentava os resultados com gráficos, mapas e fotografias, prática que introduziu no país. Na Exposição do Centenário da Independência, em 1922, os gráficos ampliados do censo ganharam um pavilhão próprio, que a imprensa apelidou de "Pavilhão da Ciência da Certeza".

## Linha do tempo

:: 1871 | Criação da Diretoria Geral de Estatística.
:: 1872 | Recenseamento registra 9,9 milhões de habitantes.
:: 1907 | Bulhões Carvalho assume a DGE.
:: 1920 | Censo com data de referência em 1º de setembro.
:: 1924 | Começa a publicação dos 19 volumes de resultados.' WHERE slug = 'censo-brasileiro-com-cartoes-perfurados';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('The punched card tabulator', 'IBM', 'Página institucional', NULL, 'https://www.ibm.com/history/punched-card-tabulator', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'censo-brasileiro-com-cartoes-perfurados' AND f.origem = 'texto' AND f.url = 'https://www.ibm.com/history/punched-card-tabulator' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Hollerith Tabulating Machine', 'Smithsonian, National Museum of American History', 'Acervo de museu', NULL, 'https://www.si.edu/object/hollerith-tabulating-machine%3Anmah_694410', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'censo-brasileiro-com-cartoes-perfurados' AND f.origem = 'texto' AND f.url = 'https://www.si.edu/object/hollerith-tabulating-machine%3Anmah_694410' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Making Sense of the Census: Hollerith''s Punched Card Solution', 'Computer History Museum', 'Exposição on-line', NULL, 'https://www.computerhistory.org/revolution/punched-cards/2/2', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'censo-brasileiro-com-cartoes-perfurados' AND f.origem = 'texto' AND f.url = 'https://www.computerhistory.org/revolution/punched-cards/2/2' GROUP BY e.id;

-- cobol-codasyl
UPDATE evento SET texto = '## Contexto: um computador, uma linguagem

No fim dos anos 1950, empresas e governos já usavam computadores para folhas de pagamento, estoques e contabilidade. Mas cada fabricante tinha suas próprias linguagens, e um programa escrito para uma máquina não rodava em outra. Trocar de computador significava reescrever tudo. O Departamento de Defesa dos Estados Unidos, um dos maiores compradores de computadores do mundo, tinha especial interesse em resolver esse problema.

## Da Pensilvânia ao Pentágono

Em 8 de abril de 1959, Mary K. Hawes, da Burroughs, organizou uma reunião na Universidade da Pensilvânia para propor uma linguagem comum para negócios. Em 28 e 29 de maio, 41 pessoas se reuniram no Pentágono, sob a presidência de Charles Phillips, e apoiaram a ideia de uma linguagem que permitisse rodar os mesmos programas em computadores diferentes. Em 4 de junho, o esforço ganhou o nome de **CODASYL** (Conference on Data Systems Languages).

Um comitê de curto prazo apresentou especificações em setembro e recebeu prazo até dezembro para melhorá-las. Em novembro, um subcomitê de seis pessoas, do qual fazia parte Jean Sammet, escreveu a maior parte da especificação. Em 8 de janeiro de 1960, ela foi aprovada e publicada como **COBOL 60** (COmmon Business-Oriented Language).

## Inglês no lugar de símbolos

O COBOL foi pensado para ser lido por gerentes e auditores, não apenas por programadores. Seus comandos parecem frases em inglês, como `MOVE X TO Y`, e todo programa é organizado em quatro divisões: IDENTIFICATION, ENVIRONMENT, DATA e PROCEDURE. Separar a descrição dos dados das instruções foi uma das ideias herdadas do **FLOW-MATIC**, linguagem criada por Grace Hopper, assim como os nomes longos de variáveis e o uso de palavras em inglês. O **COMTRAN**, da IBM, criado por Bob Bemer, também contribuiu, por exemplo com as fórmulas.

```cobol Soma de 1 a 100, no estilo COBOL-85
       IDENTIFICATION DIVISION.
       PROGRAM-ID. SOMA.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 I      PIC 999.
       01 TOTAL  PIC 9(5) VALUE ZERO.
       PROCEDURE DIVISION.
           PERFORM VARYING I FROM 1 BY 1 UNTIL I > 100
               ADD I TO TOTAL
           END-PERFORM.
           DISPLAY "SOMA: " TOTAL.
           STOP RUN.
```

Compare com o mesmo programa em [FORTRAN](/evento/fortran) e em [C](/evento/linguagem-c). A cláusula `PIC 9(5)` descreve o formato exato do número, com cinco dígitos, algo essencial para valores financeiros.

## O papel de Grace Hopper

[[imagem 1]]

Grace Hopper é frequentemente chamada de "mãe do COBOL", mas a história é mais precisa do que o apelido. Ela atuou como consultora técnica do comitê, não como projetista da linguagem, e sua influência veio sobretudo do FLOW-MATIC. A própria Jean Sammet afirmou que Hopper "was not the mother, creator, or developer of Cobol". Isso não diminui a importância de Hopper, que defendeu por décadas a ideia de linguagens independentes da máquina.

## A prova da portabilidade

Em 6 e 7 de dezembro de 1960, o mesmo programa COBOL rodou num computador da RCA e num UNIVAC da Remington Rand. Era a demonstração de que a promessa central da linguagem, escrever uma vez e rodar em máquinas de fabricantes diferentes, podia ser cumprida.

## Padrões, críticas e longevidade

O COBOL ganhou padrões oficiais da ANSI em 1968, 1974 e 1985, este último com estruturas como `EVALUATE` e o `PERFORM` em linha usado no exemplo acima. A revisão de 2002 acrescentou orientação a objetos. A linguagem também foi muito criticada por ser prolixa e pouco estruturada; Edsger Dijkstra chegou a escrever, em 1975, que usá-la prejudicava o raciocínio de quem programava.

Ainda assim, o COBOL permaneceu no centro de bancos e governos. No fim dos anos 1990, grande parte do esforço para corrigir o **bug do ano 2000** envolveu programas COBOL, já que sistemas de negócios dependem muito de datas.

> **Número com ressalva.** Uma estimativa de 1997 atribuída ao Gartner Group, de 200 bilhões de linhas de código COBOL em uso, é muito citada, mas o relatório original é difícil de verificar.

## Linha do tempo

:: 08/04/1959 | Reunião organizada por Mary Hawes na Universidade da Pensilvânia.
:: 28/05/1959 | Encontro no Pentágono apoia uma linguagem comum.
:: 08/01/1960 | Especificação aprovada como COBOL 60.
:: 12/1960 | O mesmo programa roda em computadores RCA e UNIVAC.
:: 1968 | Primeiro padrão ANSI.
:: 2002 | Padrão com orientação a objetos.' WHERE slug = 'cobol-codasyl';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('COBOL', 'Wikipédia (en)', 'Enciclopédia', NULL, 'https://en.wikipedia.org/wiki/COBOL', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'cobol-codasyl' AND f.origem = 'texto' AND f.url = 'https://en.wikipedia.org/wiki/COBOL' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Commodore Grace M. Hopper, USN (covered)', 'National Defense University Press', 'Acervo institucional', 1984, 'https://ndupress.ndu.edu/Media/Images/igphoto/2002535236/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'cobol-codasyl' AND f.origem = 'texto' AND f.url = 'https://ndupress.ndu.edu/Media/Images/igphoto/2002535236/' GROUP BY e.id;

-- first-draft-of-a-report-on-the-edvac
UPDATE evento SET texto = '## Antes: programar era religar a máquina

O ENIAC, apresentado ao público pelo Exército dos Estados Unidos em 15 de fevereiro de 1946, era rápido para a época, mas tinha uma limitação séria: para mudar o problema a ser resolvido, era preciso reconfigurá-lo fisicamente, ligando cabos e ajustando chaves. Quem fazia esse trabalho eram, em grande parte, mulheres contratadas como "computadoras" pelo Exército, como Betty Jennings e Frances Bilas.

[[comparar 1 2]]

Ainda durante a construção do ENIAC, J. Presper Eckert e John Mauchly, da Moore School of Electrical Engineering da Universidade da Pensilvânia, já planejavam uma máquina sucessora, o **EDVAC**, que guardaria o programa na memória em vez de nos cabos.

## O relatório de 30 de junho de 1945

O matemático John von Neumann, consultor do projeto, reuniu as ideias discutidas pelo grupo num documento escrito à mão durante suas viagens a Los Alamos. O *First Draft of a Report on the EDVAC*, datado de 30 de junho de 1945, tinha 101 páginas e estava incompleto. Herman Goldstine, oficial responsável pela segurança do projeto, distribuiu cópias. Só o nome de von Neumann aparecia como autor.

## A ideia central: programa e dados na mesma memória

O relatório descreve o computador em seis partes e propõe que uma **memória única** guarde tanto os números a serem processados quanto as próprias instruções. Esse é o conceito de **programa armazenado**: para trocar de tarefa, basta carregar outro programa na memória, sem mexer em cabos. O documento também propõe aritmética binária, palavras de 32 bits e válvulas eletrônicas para ganhar velocidade.

[[interativo programa-armazenado]]

Os blocos básicos do projeto, chamados de "elementos E", foram descritos com base num modelo de neurônio proposto por Warren McCulloch e Walter Pitts, um sinal de como a computação e o estudo do cérebro se cruzavam naquele momento.

## De quem era a ideia?

A autoria é a parte mais discutida dessa história. O relatório não credita Eckert e Mauchly, e integrantes da equipe argumentaram que o conceito de programa armazenado vinha de reuniões anteriores na Moore School; von Neumann teria organizado e formalizado essas ideias. Por isso, o nome **"arquitetura de von Neumann"**, usado até hoje, é contestado por parte dos historiadores.

> **Uma consequência inesperada.** Como o relatório circulou amplamente, um tribunal entendeu mais tarde que ele tornou as ideias públicas mais de um ano antes do pedido de patente do EDVAC. Com isso, a patente não pôde ser aplicada, e o conceito ficou livre para ser usado por qualquer um.

## A máquina EDVAC

O contrato para construir o EDVAC foi assinado em abril de 1946, com orçamento inicial de 100 mil dólares; o custo final ficou pouco abaixo de 500 mil. A máquina foi entregue ao Ballistic Research Laboratory, em Aberdeen, em 1949, e só começou a operar em 1951, de forma limitada. Usava memória de **linhas de retardo de mercúrio**, com 1.024 palavras de 44 bits, e trabalhava em binário. Quando enfim ficou pronta, outras máquinas inspiradas no mesmo relatório já haviam passado à frente, e ela era considerada praticamente obsoleta.

## Legado

O relatório influenciou diretamente computadores pioneiros como o EDSAC, na Universidade de Cambridge. A ideia de tratar instruções como números guardados na memória é a base de praticamente todo computador que veio depois, e é ela que torna possível a existência do software como algo separado da máquina. Veja também o verbete sobre [Alan Turing](/evento/turing-on-computable-numbers), cuja relação com essa ideia ainda é debatida.

## Linha do tempo

:: 1944 | Começa o planejamento do EDVAC na Moore School.
:: 30/06/1945 | Data do First Draft, de John von Neumann.
:: 15/02/1946 | O ENIAC é apresentado ao público.
:: 04/1946 | Assinado o contrato de construção do EDVAC.
:: 1949 | O EDVAC é entregue ao Ballistic Research Laboratory.
:: 1951 | O EDVAC começa a operar.' WHERE slug = 'first-draft-of-a-report-on-the-edvac';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('First Draft of a Report on the EDVAC', 'Wikipédia (en)', 'Enciclopédia', NULL, 'https://en.wikipedia.org/wiki/First_Draft_of_a_Report_on_the_EDVAC', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'first-draft-of-a-report-on-the-edvac' AND f.origem = 'texto' AND f.url = 'https://en.wikipedia.org/wiki/First_Draft_of_a_Report_on_the_EDVAC' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('EDVAC', 'Wikipédia (en)', 'Enciclopédia', NULL, 'https://en.wikipedia.org/wiki/EDVAC', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'first-draft-of-a-report-on-the-edvac' AND f.origem = 'texto' AND f.url = 'https://en.wikipedia.org/wiki/EDVAC' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Once Finally Operational, the EDVAC is Obsolete', 'HistoryofInformation.com', 'Página de referência', NULL, 'https://historyofinformation.com/detail.php?id=691', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'first-draft-of-a-report-on-the-edvac' AND f.origem = 'texto' AND f.url = 'https://historyofinformation.com/detail.php?id=691' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Historic Computer Images', 'U.S. Army Research Laboratory', 'Acervo institucional', NULL, 'https://ftp.arl.mil/ftp/historic-computers/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'first-draft-of-a-report-on-the-edvac' AND f.origem = 'texto' AND f.url = 'https://ftp.arl.mil/ftp/historic-computers/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('ENIAC', 'Columbia University Computing History', 'Página acadêmica', NULL, 'https://www.columbia.edu/cu/computinghistory/eniac.html', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'first-draft-of-a-report-on-the-edvac' AND f.origem = 'texto' AND f.url = 'https://www.columbia.edu/cu/computinghistory/eniac.html' GROUP BY e.id;

-- fortran
UPDATE evento SET texto = '## Antes do FORTRAN

No começo dos anos 1950, programar um computador significava escrever, à mão, longas sequências de instruções de máquina. Um único problema podia exigir até mil instruções digitadas uma a uma. Já existiam ferramentas para automatizar parte do trabalho, mas havia uma desconfiança generalizada: um programa traduzido automaticamente seria mais lento do que o escrito por um especialista, e o tempo de computador era caríssimo.

## Uma equipe improvável

Em 1953, John Backus, programador da IBM, recebeu verba para montar uma pequena equipe e testar se uma linguagem poderia expressar a intenção do programa, deixando a tradução para a máquina. O grupo era eclético: incluía um craque de xadrez, um cristalógrafo e um criptógrafo. Entre seus integrantes estavam Lois Haibt, Roy Nutt, David Sayre, Harlan Herrick, Robert Nelson, Sheldon Best, Richard Goldberg e Peter Sheridan.

> **Curiosidade.** Os anúncios de recrutamento da IBM diziam que quem gostava de xadrez ou de quebra-cabeças acharia o trabalho absorvente.

O projeto, planejado para seis meses, levou cerca de três anos.

## Do relatório ao compilador

Em 10 de novembro de 1954, a equipe publicou o *Preliminary Report* com as especificações do **IBM Mathematical FORmula TRANslating System**, o FORTRAN. O manual de referência para o IBM 704 é datado de 15 de outubro de 1956, e o primeiro compilador começou a ser distribuído aos clientes do IBM 704 em abril de 1957.

## Como era programar em FORTRAN

A grande novidade era escrever cálculos quase como fórmulas matemáticas, em vez de instruções de máquina. Segundo a IBM, uma tarefa que exigia até mil instruções podia ser resolvida com 47 comandos FORTRAN. Este é o mesmo problema que aparece nos verbetes de [COBOL](/evento/cobol-codasyl) e da [Linguagem C](/evento/linguagem-c): somar os números de 1 a 100.

```fortran Soma de 1 a 100, no estilo dos anos 1960 (FORTRAN IV)
C     SOMA DOS NUMEROS DE 1 A 100
      ISOMA = 0
      DO 10 I = 1, 100
         ISOMA = ISOMA + I
   10 CONTINUE
      PRINT 20, ISOMA
   20 FORMAT (I6)
      STOP
      END
```

O formato com colunas fixas tinha uma razão física: cada linha do programa era perfurada num **cartão**. As colunas iniciais guardavam o número do comando, como o `10` acima, e um `C` na primeira coluna indicava um comentário.

[[imagem 1]]

## O trunfo: um compilador que otimizava

O FORTRAN só convenceu porque o compilador gerava código quase tão rápido quanto o escrito à mão. Para isso, a equipe investiu em técnicas de **otimização**, analisando o programa para produzir instruções de máquina eficientes. Foi a prova de que linguagens de alto nível podiam ser práticas, e abriu caminho para todas as que vieram depois.

## Legado

A segunda versão, documentada no manual do FORTRAN II de 1958, veio logo em seguida. Em meados dos anos 1960, outros fabricantes já ofereciam FORTRAN em suas máquinas, e a linguagem se tornou o primeiro padrão nacional de computação nos Estados Unidos, usada na maioria dos grandes centros de processamento de dados do país e em parte da Europa.

No Brasil, o FORTRAN foi a porta de entrada de muitos projetos pioneiros, como o compilador [FUSP](/evento/fusp-compilador-fortran-de-valdemar-setzer-na-usp), da USP, e o [COPPEFOR](/evento/coppefor-compilador-fortran-residente-da-coppe-ufrj), da COPPE/UFRJ.

A linguagem continua viva: segundo a IBM, é usada em previsões meteorológicas com radar Doppler, em estudos da atmosfera e dos oceanos e em simulações de nanopartículas, genomas e estruturas atômicas.

## Linha do tempo

:: 1953 | John Backus forma a equipe na IBM.
:: 10/11/1954 | Preliminary Report com a especificação.
:: 15/10/1956 | Manual de referência para o IBM 704.
:: 04/1957 | Primeiro compilador distribuído.
:: 1958 | Manual do FORTRAN II.
:: 1978 | Backus apresenta a história do FORTRAN na primeira conferência da ACM sobre história das linguagens.' WHERE slug = 'fortran';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Fortran', 'IBM', 'Página institucional', NULL, 'https://www.ibm.com/history/fortran', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'fortran' AND f.origem = 'texto' AND f.url = 'https://www.ibm.com/history/fortran' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('History of FORTRAN and FORTRAN II', 'Computer History Museum, Software Preservation Group', 'Acervo de documentos', NULL, 'https://softwarepreservation.computerhistory.org/FORTRAN/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'fortran' AND f.origem = 'texto' AND f.url = 'https://softwarepreservation.computerhistory.org/FORTRAN/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Punch cards', 'University of Washington, Applied Mathematics', 'Material didático', NULL, 'https://staff.washington.edu/rjl/uwhpsc-coursera/punchcard.html', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'fortran' AND f.origem = 'texto' AND f.url = 'https://staff.washington.edu/rjl/uwhpsc-coursera/punchcard.html' GROUP BY e.id;

-- linguagem-c
UPDATE evento SET texto = '## Uma linguagem nascida para escrever o Unix

A primeira versão do [Unix](/evento/unix), em 1969, foi escrita em linguagem de montagem, presa às instruções do minicomputador PDP-7. Ken Thompson logo quis uma linguagem de nível mais alto para escrever as ferramentas do sistema e criou a **B**, derivada da **BCPL**, que Martin Richards havia projetado em meados dos anos 1960. As duas eram linguagens "sem tipos": tudo era tratado como uma palavra da memória.

## Os limites do B no PDP-11

Quando o grupo passou para o PDP-11, por volta de 1970 e 1971, os problemas do B apareceram. O PDP-11 endereçava a memória byte a byte, e o B lidava mal com caracteres. Não havia suporte a números de ponto flutuante, o tratamento de ponteiros gerava trabalho extra e o código, executado por um interpretador, era lento demais para escrever um sistema operacional.

[[imagem 1]]

## De NB a C

Em 1971, Dennis Ritchie acrescentou tipos ao B, como `int` e `char`, e reescreveu o compilador para gerar instruções de máquina do PDP-11. O resultado foi chamado de **NB**, "new B", e durou pouco. Entre 1971 e 1973, a linguagem foi rebatizada de **C**. A mudança decisiva foi permitir que nomes de vetores se convertessem em ponteiros nas expressões, o que abriu espaço para um sistema de tipos mais completo, com **estruturas**. Por volta de 1972 e 1973, ganhou também um pré-processador.

```c Soma de 1 a 100 (C no padrão ANSI de 1989)
#include <stdio.h>

int main(void)
{
    int i, soma = 0;

    for (i = 1; i <= 100; i++)
        soma += i;

    printf("%d\n", soma);
    return 0;
}
```

É o mesmo programa mostrado nos verbetes de [FORTRAN](/evento/fortran) e de [COBOL](/evento/cobol-codasyl). Repare como o C é compacto: o laço inteiro cabe numa linha, e `soma += i` resume uma soma com atribuição.

## O teste decisivo: o verão de 1973

No verão de 1973, o núcleo do Unix foi reescrito em C. Era a prova de que a linguagem era eficiente o bastante para programar um sistema operacional. Entre 1977 e 1979, a necessidade de levar o Unix para outro computador, o Interdata 8/32, trouxe mais tipos (`unsigned`, `long`, `union` e enumerações) e uma ferramenta de verificação, o `lint`, voltadas à portabilidade.

## O livro e o padrão

Em 1978, Brian Kernighan e Dennis Ritchie publicaram *The C Programming Language*, conhecido como "K&R", que serviu como referência de fato da linguagem por mais de uma década. Em 1983, a ANSI formou o comitê X3J11, cujo padrão saiu em 1989 e foi adotado pela ISO como ISO/IEC 9899:1990. Ele trouxe protótipos de funções e as palavras `const` e `volatile`.

> **Nas palavras do criador.** Ritchie atribuiu o sucesso do C a ser pequena, próxima das máquinas reais, pragmática e estável entre implementações, e a resumiu como "quirky, flawed, and an enormous success" (peculiar, falha e um enorme sucesso).

## Legado

O C e a família de linguagens que ele inspirou, como C++ e Java, estão entre as mais usadas da história. Sistemas operacionais, compiladores, bancos de dados e boa parte da infraestrutura de software foram escritos em C, e sua sintaxe, com chaves, ponto e vírgula e `for`, tornou-se familiar para várias gerações de programadores.

## Linha do tempo

:: 1969 | Ken Thompson cria a linguagem B para o PDP-7.
:: 1971 | Ritchie cria o NB, com tipos e compilação para o PDP-11.
:: 1973 | A linguagem já se chama C; o núcleo do Unix é reescrito nela.
:: 1978 | Publicação do livro de Kernighan e Ritchie.
:: 1989 | Padrão ANSI da linguagem C.
:: 1990 | Padrão adotado pela ISO (ISO/IEC 9899:1990).' WHERE slug = 'linguagem-c';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('The Development of the C Language (Dennis M. Ritchie)', 'Bell Labs / Nokia', 'Artigo do autor', 1993, 'https://www.nokia.com/bell-labs/about/dennis-m-ritchie/chist.html', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'linguagem-c' AND f.origem = 'texto' AND f.url = 'https://www.nokia.com/bell-labs/about/dennis-m-ritchie/chist.html' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Ken Thompson', 'Encyclopaedia Britannica', 'Enciclopédia', NULL, 'https://www.britannica.com/biography/Kenneth-Lane-Thompson', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'linguagem-c' AND f.origem = 'texto' AND f.url = 'https://www.britannica.com/biography/Kenneth-Lane-Thompson' GROUP BY e.id;

-- note-g-de-ada-lovelace
UPDATE evento SET texto = '## Contexto

Em 1840, Charles Babbage apresentou em Turim, na Itália, o projeto da sua **Máquina Analítica**, uma calculadora mecânica de uso geral que ele vinha descrevendo desde 1837. O matemático e engenheiro Luigi Menabrea registrou a exposição e publicou, em 1842, um artigo em francês sobre a máquina.

[[imagem 2]]

Ada Lovelace, matemática inglesa que se correspondia com Babbage, traduziu o artigo para o inglês por sugestão de um amigo e acrescentou suas próprias observações. A tradução saiu em agosto de 1843 na coletânea *Scientific Memoirs*, assinada apenas com as iniciais "A.A.L.".

## A máquina que nunca existiu

No papel, a Máquina Analítica já separava duas partes que todo computador tem até hoje: o **moinho** (*mill*), onde as contas eram feitas, e o **armazém** (*store*), uma memória planejada para guardar mil números de 40 dígitos. Programas e dados entrariam por **cartões perfurados**, a mesma técnica que comandava os desenhos dos teares de Jacquard. O projeto também previa desvios condicionais e repetições.

Babbage nunca concluiu a máquina, por falta de dinheiro e por conflitos com seu engenheiro-chefe. Quando morreu, em 1871, havia montado apenas um pequeno modelo experimental de uma de suas partes.

[[imagem 3]]

## O que é a Nota G

As notas de Lovelace, identificadas pelas letras A a G, ficaram cerca de três vezes maiores que o próprio artigo. A última delas mostra, passo a passo, como a máquina calcularia os **números de Bernoulli**, uma sequência importante da matemática. Babbage forneceu as fórmulas; Lovelace as transformou numa tabela de operações que diz, a cada passo, qual conta fazer, com quais variáveis e onde guardar o resultado.

[[imagem 1]]

O programa usa apenas as quatro operações e uma fórmula recursiva, em que cada número é obtido a partir dos anteriores. São 25 operações com um laço aninhado: Lovelace agrupou as instruções que se repetem e indicou no texto quando repeti-las. Para comparar, o maior exemplo do artigo de Menabrea tinha 11 operações, sem laços nem desvios.

> **O primeiro bug?** Na quarta operação, uma divisão aparece com os termos invertidos. Como a máquina nunca foi construída, ninguém executou o programa na época; o erro só foi notado em releituras modernas e pode ter sido um deslize de composição tipográfica.

## Por que é lembrada como o primeiro programa

Babbage já havia escrito dezenas de exemplos mais simples entre 1837 e 1840, mas nunca os publicou. A Nota G foi o primeiro programa para uma máquina de uso geral a chegar ao público, e por isso Lovelace costuma ser apontada como a primeira pessoa programadora. Historiadores ainda discutem quanto do trabalho veio de cada um dos dois.

## Além dos números

Na Nota A, Lovelace sugeriu que a máquina poderia lidar com qualquer coisa que pudesse ser representada por símbolos. Seu exemplo foi a música: se as relações entre os sons fossem expressas na notação da máquina, ela poderia compor peças elaboradas. É uma das primeiras formulações da ideia de que um computador manipula símbolos, e não apenas números, que é a base de todo software.

## Linha do tempo

:: 1837 | Babbage descreve pela primeira vez a Máquina Analítica.
:: 1840 | Babbage apresenta o projeto em Turim.
:: 1842 | Menabrea publica o artigo em francês.
:: 1843 | Sai a tradução de Lovelace, com as notas A a G.
:: 1871 | Babbage morre; resta apenas um modelo experimental parcial.' WHERE slug = 'note-g-de-ada-lovelace';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Ada Lovelace and the Analytical Engine (Note G)', 'Two-Bit History', 'Artigo', 2018, 'https://twobithistory.org/2018/08/18/ada-lovelace-note-g.html', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'note-g-de-ada-lovelace' AND f.origem = 'texto' AND f.url = 'https://twobithistory.org/2018/08/18/ada-lovelace-note-g.html' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Analytical engine', 'Wikipédia (en)', 'Enciclopédia', NULL, 'https://en.wikipedia.org/wiki/Analytical_engine', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'note-g-de-ada-lovelace' AND f.origem = 'texto' AND f.url = 'https://en.wikipedia.org/wiki/Analytical_engine' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Babbage''s Analytical Engine, 1834-1871 (Trial model)', 'Science Museum Group', 'Acervo de museu', NULL, 'https://collection.sciencemuseumgroup.org.uk/objects/co62245/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'note-g-de-ada-lovelace' AND f.origem = 'texto' AND f.url = 'https://collection.sciencemuseumgroup.org.uk/objects/co62245/' GROUP BY e.id;

-- turing-on-computable-numbers
UPDATE evento SET texto = '## Uma pergunta sobre os limites da matemática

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
:: 1950 | Computing Machinery and Intelligence, na revista Mind.' WHERE slug = 'turing-on-computable-numbers';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Alan Turing (Andrew Hodges)', 'Stanford Encyclopedia of Philosophy', 'Enciclopédia acadêmica', NULL, 'https://plato.stanford.edu/entries/turing/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'turing-on-computable-numbers' AND f.origem = 'texto' AND f.url = 'https://plato.stanford.edu/entries/turing/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Turing Machines (Liesbeth De Mol)', 'Stanford Encyclopedia of Philosophy', 'Enciclopédia acadêmica', NULL, 'https://plato.stanford.edu/entries/turing-machine/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'turing-on-computable-numbers' AND f.origem = 'texto' AND f.url = 'https://plato.stanford.edu/entries/turing-machine/' GROUP BY e.id;

-- unix
UPDATE evento SET texto = '## Contexto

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

O Unix deu origem a uma família inteira de sistemas. No Brasil, nos anos 1980, surgiram sistemas compatíveis desenvolvidos no país, como o PLURIX, do NCE/UFRJ, e o SOX, da Cobra. O Linux, criado em 1991, também segue o modelo do Unix.

## Linha do tempo

:: 1969 | Bell Labs deixa o Multics; Thompson cria o sistema no PDP-7.
:: 1970 | Kernighan sugere o nome Unix; o PDP-11 é encomendado.
:: 1971 | Serviço de textos para o departamento de patentes.
:: 1972 | Pipes, por sugestão de Doug McIlroy.
:: 1973 | Núcleo reescrito em C.' WHERE slug = 'unix';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('PDP-7', 'Wikipédia (en)', 'Enciclopédia', NULL, 'https://en.wikipedia.org/wiki/PDP-7', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'unix' AND f.origem = 'texto' AND f.url = 'https://en.wikipedia.org/wiki/PDP-7' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Ken Thompson: biografia', 'Bell Labs (arquivo)', 'Página institucional', NULL, 'https://www.bell-labs.com/unix-history/thompsonbio.html', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'unix' AND f.origem = 'texto' AND f.url = 'https://www.bell-labs.com/unix-history/thompsonbio.html' GROUP BY e.id;

-- urna-eletronica-brasileira
UPDATE evento SET texto = '## Contexto

A ideia de mecanizar o voto é antiga no Brasil: o primeiro Código Eleitoral, de 1932, já previa máquinas de votar. Em 1985, o Tribunal Superior Eleitoral informatizou o cadastro de eleitores. O equipamento de votação, porém, só foi projetado em 1995, quando o TSE formou uma comissão técnica liderada por pesquisadores do **Inpe** e do **CTA**.

## A primeira eleição eletrônica

Nas eleições municipais de 1996, cerca de **70 mil urnas**, então chamadas de Coletor Eletrônico de Votos (CEV), receberam votos de mais de 32 milhões de eleitores em 57 cidades, aproximadamente um terço do eleitorado. Aviões da Força Aérea levaram os equipamentos aos destinos.

O primeiro modelo, a **UE96**, tinha processador Intel 386SX de 40 MHz e 2 MB de memória. Em 2000, pela primeira vez, todo o eleitorado votou eletronicamente.

[[comparar 1 2]]

## Um computador que muda a cada eleição

Até 2024, foram usados 14 modelos de urna. Algumas mudanças marcantes, segundo a linha do tempo do TSE:

:: UE98 | Passa a exibir a foto dos candidatos.
:: UE2002 | Primeira cerimônia pública de lacração dos sistemas.
:: UE2004 | Registro Digital do Voto: votos guardados embaralhados e assinados digitalmente.
:: UE2006 | Primeiros leitores biométricos de impressão digital.
:: UE2008 | Estreia do Uenux, sistema baseado em Linux desenvolvido pela Justiça Eleitoral.
:: UE2009 | Dispositivo de segurança dedicado; pen drives substituem os disquetes.
:: UE2015 | Boletins de urna com QR code.

## O software da urna

Toda a urna é desenvolvida pela própria Justiça Eleitoral; apenas a montagem e os componentes eletrônicos são comprados no mercado. Desde o modelo de 2009, a urna e o sistema de votação só funcionam juntos se ambos forem autênticos. O TSE também realiza **Testes Públicos de Segurança**, com edições em 2009, 2012 e 2016 registradas na linha do tempo do tribunal.

> **Curiosidade.** Antes de ganhar o nome de urna eletrônica, o equipamento se chamava Coletor Eletrônico de Votos.

## Hoje

Nas eleições municipais de 2020, mais de 147 milhões de eleitores votaram em mais de 400 mil urnas, em 5.567 municípios.' WHERE slug = 'urna-eletronica-brasileira';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Electronic ballot box: history', 'TSE', 'Página institucional', NULL, 'https://international.tse.jus.br/en/electronic-ballot-box/history', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'urna-eletronica-brasileira' AND f.origem = 'texto' AND f.url = 'https://international.tse.jus.br/en/electronic-ballot-box/history' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Urna eletrônica 25 anos: 100% brasileira e admirada pelo mundo', 'TSE', 'Notícia', 2021, 'https://www.tse.jus.br/comunicacao/noticias/2021/Maio/urna-eletronica-25-anos-100-brasileira-e-admirada-pelo-mundo', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'urna-eletronica-brasileira' AND f.origem = 'texto' AND f.url = 'https://www.tse.jus.br/comunicacao/noticias/2021/Maio/urna-eletronica-25-anos-100-brasileira-e-admirada-pelo-mundo' GROUP BY e.id;

-- world-wide-web
UPDATE evento SET texto = '## Contexto

No fim dos anos 1980, o **CERN**, laboratório europeu de física de partículas perto de Genebra, reunia pesquisadores de muitos países, cada grupo com seus próprios computadores e sistemas. Encontrar e compartilhar documentos era difícil. Em março de 1989, o físico e programador britânico **Tim Berners-Lee** escreveu uma proposta de sistema de informação distribuído para resolver esse problema.

## As três peças da Web

Até o Natal de 1990, Berners-Lee havia definido as três tecnologias que sustentam a Web até hoje:

- **HTML**, a linguagem de marcação que descreve as páginas;
- **URL**, o endereço único de cada recurso;
- **HTTP**, o protocolo com que navegador e servidor conversam.

Num computador NeXT, ele escreveu também o primeiro navegador, chamado **WorldWideWeb**, e o primeiro servidor, no endereço `info.cern.ch`. Em novembro de 1990, Berners-Lee e Robert Cailliau apresentaram a proposta formal do projeto.

[[imagem 1]]

## Como era o primeiro navegador

O WorldWideWeb, escrito em Objective-C para o sistema NeXTSTEP, ficou pronto em dezembro de 1990. Ele não só exibia páginas como permitia editá-las diretamente na tela, sendo o primeiro editor de HTML visual. Em 1994, foi rebatizado de Nexus para não ser confundido com a própria Web.

Como só funcionava em máquinas NeXT, Nicola Pellow escreveu em março de 1991 o *line-mode browser*, um navegador em modo texto que rodava em muitos tipos de computador e ajudou a espalhar a novidade.

## 6 de agosto de 1991

Nessa data, Berners-Lee publicou no grupo de discussão `alt.hypertext` um resumo do projeto e convidou qualquer pessoa a usar o software. A mensagem original continua arquivada pelo W3C.

Em 30 de abril de 1993, o CERN liberou o software da Web em domínio público, permitindo que qualquer pessoa ou empresa criasse navegadores e servidores sem pagar licenças.

> **Curiosidade.** O NeXT usado como primeiro servidor ganhou uma etiqueta escrita à mão avisando que era um servidor e não devia ser desligado. A máquina foi preservada e já foi exposta em museus.

## Legado

Em outubro de 1994, Berners-Lee fundou o **World Wide Web Consortium (W3C)**, no MIT, em colaboração com o CERN, para coordenar os padrões da Web. No Brasil, a primeira conexão à internet aconteceu em 1991, e o acesso comercial começou em 1995 (veja os verbetes).

## Linha do tempo

:: 03/1989 | Proposta de Berners-Lee no CERN.
:: 11/1990 | Proposta formal com Robert Cailliau.
:: 12/1990 | Primeiro navegador e servidor no ar.
:: 08/1991 | Anúncio público no alt.hypertext.
:: 04/1993 | Software liberado em domínio público.
:: 10/1994 | Fundação do W3C.' WHERE slug = 'world-wide-web';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('WorldWideWeb (navegador)', 'Wikipédia (en)', 'Enciclopédia', NULL, 'https://en.wikipedia.org/wiki/WorldWideWeb', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'world-wide-web' AND f.origem = 'texto' AND f.url = 'https://en.wikipedia.org/wiki/WorldWideWeb' GROUP BY e.id;

INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://commons.wikimedia.org/wiki/Special:FilePath/Hollerith_Punched_Card.jpg?width=1200', 'Cartão no formato criado por Herman Hollerith: cada posição perfurada registra uma característica da pessoa recenseada.', 'Cartão de papel retangular com fileiras de furos redondos', 'Autor desconhecido / Library of Congress', 'Domínio público', 'https://commons.wikimedia.org/wiki/File:Hollerith_Punched_Card.jpg', 1, FALSE, id FROM evento WHERE slug = 'censo-brasileiro-com-cartoes-perfurados';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://commons.wikimedia.org/wiki/Special:FilePath/Commodore_Grace_M._Hopper,_USN_(covered).jpg?width=900', 'Grace Hopper em 1984. Consultora técnica do comitê do COBOL, ela criou antes o FLOW-MATIC, que influenciou a linguagem.', 'Retrato oficial de uma mulher idosa em uniforme da Marinha dos EUA', 'U.S. Navy / James S. Davis', 'Domínio público (obra do governo dos EUA)', 'https://commons.wikimedia.org/wiki/File:Commodore_Grace_M._Hopper,_USN_(covered).jpg', 1, FALSE, id FROM evento WHERE slug = 'cobol-codasyl';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://commons.wikimedia.org/wiki/Special:FilePath/Two_women_operating_ENIAC.gif?width=1200', 'Betty Jennings (à esquerda) e Frances Bilas no painel de controle do ENIAC: o programa era montado em cabos e chaves.', 'Duas mulheres diante de painéis com chaves e cabos do ENIAC', 'U.S. Army Photo', 'Domínio público (obra do governo dos EUA)', 'https://commons.wikimedia.org/wiki/File:Two_women_operating_ENIAC.gif', 1, FALSE, id FROM evento WHERE slug = 'first-draft-of-a-report-on-the-edvac';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://commons.wikimedia.org/wiki/Special:FilePath/Edvac.jpg?width=1200', 'O EDVAC instalado no Ballistic Research Laboratory: o programa passava a ficar na memória, junto com os dados.', 'Armários de um computador antigo enfileirados numa sala, com um operador', 'U.S. Army Photo', 'Domínio público (obra do governo dos EUA)', 'https://commons.wikimedia.org/wiki/File:Edvac.jpg', 2, FALSE, id FROM evento WHERE slug = 'first-draft-of-a-report-on-the-edvac';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://commons.wikimedia.org/wiki/Special:FilePath/FortranCardPROJ039.agr.jpg?width=1400', 'Cartão perfurado com uma linha de um programa FORTRAN: cada linha do programa ocupava um cartão.', 'Cartão retangular com texto impresso no topo e colunas de furos retangulares', 'Arnold Reinhold (Wikimedia Commons)', 'CC BY-SA 2.5', 'https://commons.wikimedia.org/wiki/File:FortranCardPROJ039.agr.jpg', 1, FALSE, id FROM evento WHERE slug = 'fortran';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://commons.wikimedia.org/wiki/Special:FilePath/Pdp-11-40.jpg?width=1000', 'Um PDP-11/40 exposto em Viena. Foi na família PDP-11 que o C nasceu e que o Unix foi reescrito em C, em 1973.', 'Gabinete alto de minicomputador com painéis, unidades de disco e chaves', 'Stefan Kögl (Wikimedia Commons)', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:Pdp-11-40.jpg', 1, FALSE, id FROM evento WHERE slug = 'linguagem-c';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://commons.wikimedia.org/wiki/Special:FilePath/Diagram_for_the_computation_of_Bernoulli_numbers.jpg?width=1400', 'A tabela da Nota G: cada linha é uma operação da Máquina Analítica, com as variáveis usadas e o resultado.', 'Tabela impressa em colunas com números de operação, variáveis e fórmulas', 'Ada Lovelace, em Sketch of the Analytical Engine (1843)', 'Domínio público', 'https://commons.wikimedia.org/wiki/File:Diagram_for_the_computation_of_Bernoulli_numbers.jpg', 1, FALSE, id FROM evento WHERE slug = 'note-g-de-ada-lovelace';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://commons.wikimedia.org/wiki/Special:FilePath/Ada_Lovelace_portrait.jpg?width=900', 'Ada Lovelace em aquarela atribuída a Alfred Edward Chalon, por volta de 1840.', 'Retrato em aquarela de uma jovem com vestido de noite e leque', 'Alfred Edward Chalon (atribuído) / Science Museum Group', 'Domínio público (reprodução de obra bidimensional)', 'https://commons.wikimedia.org/wiki/File:Ada_Lovelace_portrait.jpg', 2, FALSE, id FROM evento WHERE slug = 'note-g-de-ada-lovelace';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://commons.wikimedia.org/wiki/Special:FilePath/Babbages_Analytical_Engine,_1834-1871._(9660574685).jpg?width=1200', 'Modelo experimental de uma parte da Máquina Analítica, em construção quando Babbage morreu, em 1871 (Science Museum, Londres).', 'Mecanismo de metal com colunas de engrenagens sobre uma base', 'Science Museum London / Science and Society Picture Library', 'CC BY-SA 2.0', 'https://commons.wikimedia.org/wiki/File:Babbages_Analytical_Engine,_1834-1871._(9660574685).jpg', 3, FALSE, id FROM evento WHERE slug = 'note-g-de-ada-lovelace';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://commons.wikimedia.org/wiki/Special:FilePath/Alan_Turing_Aged_16.jpg?width=900', 'Alan Turing aos 16 anos, cerca de oito anos antes de escrever On Computable Numbers.', 'Retrato em preto e branco de um adolescente de terno e gravata', 'Possivelmente Arthur Reginald Chaffin (Wikimedia Commons)', 'Domínio público', 'https://commons.wikimedia.org/wiki/File:Alan_Turing_Aged_16.jpg', 1, FALSE, id FROM evento WHERE slug = 'turing-on-computable-numbers';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://commons.wikimedia.org/wiki/Special:FilePath/Ken_n_dennis.jpg?width=900', 'Ken Thompson (à esquerda) e Dennis Ritchie, os principais criadores do Unix.', 'Dois homens lado a lado, um de barba e óculos', 'Autor desconhecido, via The Jargon File', 'Domínio público', 'https://commons.wikimedia.org/wiki/File:Ken_n_dennis.jpg', 1, FALSE, id FROM evento WHERE slug = 'unix';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://commons.wikimedia.org/wiki/Special:FilePath/Pdp-7-oslo-2004.jpeg?width=1200', 'Um PDP-7, minicomputador da DEC lançado em 1964, em restauração em Oslo. Foi numa máquina deste modelo que o Unix nasceu.', 'Armários metálicos de um minicomputador com painel de luzes e chaves', 'Matias Fjeld (Wikimedia Commons)', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:Pdp-7-oslo-2004.jpeg', 2, FALSE, id FROM evento WHERE slug = 'unix';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://www.tse.jus.br/imagens/fotos/foto-antonio-augusto-secom-tse-modelos-de-urna-eletronica-ue-1996/@@images/image-400-e5120ae44354a70479e0de168625f15f.jpeg', 'A UE96, primeiro modelo de urna eletrônica, usado nas eleições municipais de 1996.', 'Urna eletrônica bege com teclado numérico e pequena tela', 'Antonio Augusto / Secom / TSE', '© TSE. Uso acadêmico provisório', 'https://www.tse.jus.br/comunicacao/noticias/2025/Janeiro/conheca-a-evolucao-da-urna-eletronica-de-1996-a-2024', 1, TRUE, id FROM evento WHERE slug = 'urna-eletronica-brasileira';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://www.tse.jus.br/imagens/fotos/foto-antonio-augusto-secom-tse-modelos-de-urna-eletronica-ue-2020/@@images/image-400-916db8f53b3eded7aa3acb0d0cd468cd.jpeg', 'A UE2020, com capacidade de processamento 18 vezes maior que a do modelo de 2015.', 'Urna eletrônica moderna com teclado numérico e tela', 'Antonio Augusto / Secom / TSE', '© TSE. Uso acadêmico provisório', 'https://www.tse.jus.br/comunicacao/noticias/2025/Janeiro/conheca-a-evolucao-da-urna-eletronica-de-1996-a-2024', 2, TRUE, id FROM evento WHERE slug = 'urna-eletronica-brasileira';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://commons.wikimedia.org/wiki/Special:FilePath/First_Web_Server.jpg?width=1400', 'O NeXTcube usado por Tim Berners-Lee como primeiro servidor web, exposto no CERN em 2005. A etiqueta pede que a máquina não seja desligada.', 'Computador preto em forma de cubo com monitor e teclado, sobre uma mesa', 'Coolcaesar (Wikimedia Commons)', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:First_Web_Server.jpg', 1, FALSE, id FROM evento WHERE slug = 'world-wide-web';
