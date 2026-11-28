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
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://commons.wikimedia.org/wiki/Special:FilePath/Diagram_for_the_computation_of_Bernoulli_numbers.jpg?width=1400', 'A tabela da Nota G: cada linha é uma operação da Máquina Analítica, com as variáveis usadas e o resultado.', 'Tabela impressa em colunas com números de operação, variáveis e fórmulas', 'Ada Lovelace, em Sketch of the Analytical Engine (1843)', 'Domínio público', 'https://commons.wikimedia.org/wiki/File:Diagram_for_the_computation_of_Bernoulli_numbers.jpg', 1, FALSE, id FROM evento WHERE slug = 'note-g-de-ada-lovelace';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://commons.wikimedia.org/wiki/Special:FilePath/Ada_Lovelace_portrait.jpg?width=900', 'Ada Lovelace em aquarela atribuída a Alfred Edward Chalon, por volta de 1840.', 'Retrato em aquarela de uma jovem com vestido de noite e leque', 'Alfred Edward Chalon (atribuído) / Science Museum Group', 'Domínio público (reprodução de obra bidimensional)', 'https://commons.wikimedia.org/wiki/File:Ada_Lovelace_portrait.jpg', 2, FALSE, id FROM evento WHERE slug = 'note-g-de-ada-lovelace';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://commons.wikimedia.org/wiki/Special:FilePath/Babbages_Analytical_Engine,_1834-1871._(9660574685).jpg?width=1200', 'Modelo experimental de uma parte da Máquina Analítica, em construção quando Babbage morreu, em 1871 (Science Museum, Londres).', 'Mecanismo de metal com colunas de engrenagens sobre uma base', 'Science Museum London / Science and Society Picture Library', 'CC BY-SA 2.0', 'https://commons.wikimedia.org/wiki/File:Babbages_Analytical_Engine,_1834-1871._(9660574685).jpg', 3, FALSE, id FROM evento WHERE slug = 'note-g-de-ada-lovelace';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://commons.wikimedia.org/wiki/Special:FilePath/Ken_n_dennis.jpg?width=900', 'Ken Thompson (à esquerda) e Dennis Ritchie, os principais criadores do Unix.', 'Dois homens lado a lado, um de barba e óculos', 'Autor desconhecido, via The Jargon File', 'Domínio público', 'https://commons.wikimedia.org/wiki/File:Ken_n_dennis.jpg', 1, FALSE, id FROM evento WHERE slug = 'unix';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://commons.wikimedia.org/wiki/Special:FilePath/Pdp-7-oslo-2004.jpeg?width=1200', 'Um PDP-7, minicomputador da DEC lançado em 1964, em restauração em Oslo. Foi numa máquina deste modelo que o Unix nasceu.', 'Armários metálicos de um minicomputador com painel de luzes e chaves', 'Matias Fjeld (Wikimedia Commons)', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:Pdp-7-oslo-2004.jpeg', 2, FALSE, id FROM evento WHERE slug = 'unix';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://www.tse.jus.br/imagens/fotos/foto-antonio-augusto-secom-tse-modelos-de-urna-eletronica-ue-1996/@@images/image-400-e5120ae44354a70479e0de168625f15f.jpeg', 'A UE96, primeiro modelo de urna eletrônica, usado nas eleições municipais de 1996.', 'Urna eletrônica bege com teclado numérico e pequena tela', 'Antonio Augusto / Secom / TSE', '© TSE. Uso acadêmico provisório', 'https://www.tse.jus.br/comunicacao/noticias/2025/Janeiro/conheca-a-evolucao-da-urna-eletronica-de-1996-a-2024', 1, TRUE, id FROM evento WHERE slug = 'urna-eletronica-brasileira';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://www.tse.jus.br/imagens/fotos/foto-antonio-augusto-secom-tse-modelos-de-urna-eletronica-ue-2020/@@images/image-400-916db8f53b3eded7aa3acb0d0cd468cd.jpeg', 'A UE2020, com capacidade de processamento 18 vezes maior que a do modelo de 2015.', 'Urna eletrônica moderna com teclado numérico e tela', 'Antonio Augusto / Secom / TSE', '© TSE. Uso acadêmico provisório', 'https://www.tse.jus.br/comunicacao/noticias/2025/Janeiro/conheca-a-evolucao-da-urna-eletronica-de-1996-a-2024', 2, TRUE, id FROM evento WHERE slug = 'urna-eletronica-brasileira';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://commons.wikimedia.org/wiki/Special:FilePath/First_Web_Server.jpg?width=1400', 'O NeXTcube usado por Tim Berners-Lee como primeiro servidor web, exposto no CERN em 2005. A etiqueta pede que a máquina não seja desligada.', 'Computador preto em forma de cubo com monitor e teclado, sobre uma mesa', 'Coolcaesar (Wikimedia Commons)', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:First_Web_Server.jpg', 1, FALSE, id FROM evento WHERE slug = 'world-wide-web';
