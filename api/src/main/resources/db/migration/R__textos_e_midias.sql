-- GERADO por scripts/gerar-migracoes.mjs a partir de conteudo/textos/*.md e conteudo/midias.txt.
-- Nao edite a mao. Migracao repetivel: o Flyway a reaplica quando o conteudo muda.
DELETE FROM midia;
DELETE FROM evento_fonte WHERE fonte_id IN (SELECT id FROM fonte WHERE origem = 'texto');
DELETE FROM fonte WHERE origem = 'texto';
UPDATE evento SET texto = NULL;

-- advpl-advanced-protheus-language
UPDATE evento SET texto = '## Milhões de linhas em Clipper

No início dos anos 1990, os sistemas da [Microsiga](/evento/fundacao-da-microsiga-futura-totvs) eram escritos em **Clipper**, um compilador da família **xBase**, nascida com o dBase. Era a linguagem de boa parte dos aplicativos comerciais brasileiros da época, feitos para o MS-DOS.

Segundo apresentação de 2020 da equipe TOTVS Developers, a empresa tinha **milhões de linhas de código em Clipper** quando o Windows e as redes cliente/servidor mudaram o mercado. Migrar para outra linguagem exigiria reescrever e testar tudo de novo. A alternativa escolhida foi criar uma linguagem própria, que aceitasse o código xBase existente e acrescentasse o que faltava.

> **ADVPL quer dizer *Advanced Protheus Language*.** O nome liga a linguagem ao [Protheus](/evento/do-siga-advanced-ao-erp-protheus), o ERP para o qual foi criada. A TOTVS a descreve como a linguagem e plataforma tecnológica usada no desenvolvimento do Protheus.

## Três datas, três etapas

As fontes oficiais da TOTVS dão datas diferentes para a linguagem, e a diferença não é um erro de uma delas:

- A página de relações com investidores registra o **lançamento** do ADVPL em **1999**, depois de **sete anos de desenvolvimento**, o que coloca o início do trabalho por volta de **1992**.
- A documentação técnica (TDN) diz que o ADVPL é uma linguagem **criada em 1994** para o desenvolvimento dos sistemas ERP do grupo.
- O lançamento de 1999 coincide com o **Advanced Protheus 5**, cuja versão 5.07 já tinha o sistema escrito em ADVPL, segundo manuais e o blog de Júlio Wittwer.

A leitura mais coerente é que as datas medem etapas diferentes: início do projeto, criação da linguagem e chegada ao mercado com o novo ERP. O museu posiciona o verbete em 1999, a data de lançamento registrada pela empresa.

## Como é a linguagem

Segundo o TDN, o ADVPL segue o padrão xBase, com herança do Clipper, do Visual Objects e do FiveWin, e permite programar de forma **procedural** ou **orientada a objetos**. Um mesmo programa pode ter telas ou rodar sem interface, como processo agendado (*job*), chamada remota (RPC) ou página web: o servidor compila arquivos HTML com ADVPL embutido, chamados **ADVPL ASP**.

Algumas marcas da herança xBase:

- **Arrays que começam em 1**, e não em 0 como em C e Java.
- **Blocos de código**, trechos de programa guardados numa variável e executados depois.
- **Prefixos nos nomes** das variáveis indicando o tipo esperado (`c` para caractere, `n` para número, `a` para array, `l` para lógico), uma convenção de estilo, não uma regra do compilador.
- **Alcance das funções** declarado no nome: `User Function` para as rotinas de clientes e parceiros, `Static Function` para as que só existem dentro do arquivo.

```advpl Exemplo do TDN: a função SubStr
user function substr1()
  Local cTexto := "1234567"
  conout( SubStr( cTexto, 1 ) )    // Resultado: "1234567"
  conout( SubStr( cTexto, 1, 5 ) ) // Resultado: "12345"
  conout( SubStr( cTexto, 5 ) )    // Resultado: "567"
return
```

[[imagem 1]]

## Compilar e executar no servidor

No ADVPL, o compilador e o interpretador são o próprio **TOTVS Application Server**, segundo o TDN. Cada arquivo-fonte compilado vira um **APO** (*Advanced Protheus Object*), guardado no **repositório de objetos (RPO)** e carregado pelo servidor quando é chamado. Não há a etapa de ligação (*linkedição*) que, em C, junta o código compilado num executável.

[[interativo advpl-ciclo]]

Essa arquitetura tem consequências práticas: uma rotina corrigida pode ser recompilada e passa a valer para todos os usuários conectados ao servidor, e as personalizações de cada cliente convivem com as rotinas padrão no mesmo repositório.

## Comparando com C e Java

O ADVPL não deriva do C nem do Java, mas compará-los ajuda a ver o que é herança xBase. Em C e Java, o programador declara os tipos e fecha blocos com chaves; em ADVPL, os blocos terminam com palavras e os tipos são dinâmicos.

[[interativo advpl-c-java]]

## Uma linguagem proprietária

Manter uma linguagem própria tem custos: a empresa precisa evoluir compilador, servidor, ferramentas e documentação, e os desenvolvedores aprendem uma tecnologia usada principalmente nesse ecossistema. Em troca, a TOTVS controla a compatibilidade e pode levar o código dos clientes para novos sistemas operacionais e bancos de dados sem reescrita, argumento central da apresentação de 2020.

As ferramentas acompanharam o mercado: o ambiente de desenvolvimento, que já foi um IDE próprio e depois um plugin do Eclipse, hoje tem extensão oficial para o **Visual Studio Code**, publicada como código aberto no GitHub da TOTVS. Em 2019, a linguagem ganhou uma sucessora projetada a partir dela, o [TL++](/evento/tl-plus-plus-tlpp-a-evolucao-do-advpl).

## Por que está no museu

O ADVPL é um caso raro de linguagem de programação criada e mantida por uma empresa brasileira, usada por desenvolvedores da própria empresa, de clientes, de parceiros e de franquias. Sua origem ilustra um problema clássico da engenharia de software, que aparece também no [COBOL](/evento/cobol-codasyl): o que fazer quando o código acumulado vale mais do que a tecnologia em que foi escrito.

## Linha do tempo

:: 1991 | O Siga Advanced é lançado, escrito em Clipper.
:: c. 1992 | Início do desenvolvimento, contando os sete anos citados pela TOTVS.
:: 1994 | Criação da linguagem, segundo a documentação técnica (TDN).
:: 1999 | Lançamento do ADVPL com o Advanced Protheus 5.
:: 2019 | O TL++ é apresentado como evolução do ADVPL.' WHERE slug = 'advpl-advanced-protheus-language';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('AdvPL – Sobre', 'TOTVS Development Network (TDN)', 'Documentação técnica', 2023, 'https://tdn-homolog.totvs.com/display/tec/AdvPL%2B-%2BSobre', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'advpl-advanced-protheus-language' AND f.origem = 'texto' AND f.url = 'https://tdn-homolog.totvs.com/display/tec/AdvPL%2B-%2BSobre' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Histórico e perfil', 'TOTVS Relações com Investidores', 'Página institucional', NULL, 'https://ri.totvs.com/a-companhia/historico-e-perfil/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'advpl-advanced-protheus-language' AND f.origem = 'texto' AND f.url = 'https://ri.totvs.com/a-companhia/historico-e-perfil/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('AdvPL – As vantagens de se manter uma linguagem proprietária', 'Ricardo Mansano, TOTVS Developers', 'Apresentação técnica', 2020, 'https://speakerdeck.com/totvsdevelopers/advpl-as-vantagens-de-se-manter-uma-linguagem-proprietaria', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'advpl-advanced-protheus-language' AND f.origem = 'texto' AND f.url = 'https://speakerdeck.com/totvsdevelopers/advpl-as-vantagens-de-se-manter-uma-linguagem-proprietaria' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Protheus – do AP5 ao P11', 'Júlio Wittwer', 'Blog técnico', 2016, 'https://siga0984.wordpress.com/2016/06/17/protheus-do-ap5-ao-p11/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'advpl-advanced-protheus-language' AND f.origem = 'texto' AND f.url = 'https://siga0984.wordpress.com/2016/06/17/protheus-do-ap5-ao-p11/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Função SubStr (exemplos)', 'TOTVS (TDN)', 'Documentação técnica', NULL, 'https://tdn.totvs.com/x/2YZc', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'advpl-advanced-protheus-language' AND f.origem = 'texto' AND f.url = 'https://tdn.totvs.com/x/2YZc' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('AdvPL', 'Wikipedia', 'Enciclopédia', NULL, 'https://en.wikipedia.org/wiki/AdvPL', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'advpl-advanced-protheus-language' AND f.origem = 'texto' AND f.url = 'https://en.wikipedia.org/wiki/AdvPL' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Glossário (ADVPL)', 'TOTVS Relações com Investidores', 'Página institucional', NULL, 'https://ri.totvs.com/en/investor-services/glossary', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'advpl-advanced-protheus-language' AND f.origem = 'texto' AND f.url = 'https://ri.totvs.com/en/investor-services/glossary' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('TOTVS Developer Studio para VS Code', 'TOTVS (GitHub)', 'Repositório oficial', NULL, 'https://github.com/totvs/tds-vscode', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'advpl-advanced-protheus-language' AND f.origem = 'texto' AND f.url = 'https://github.com/totvs/tds-vscode' GROUP BY e.id;

-- amazonia-ia-widelabs
UPDATE evento SET texto = '## Um modelo nativo do português

Depois do [ChatGPT](/evento/lancamento-do-chatgpt), empresas e governos de vários países passaram a discutir modelos de linguagem próprios, treinados com dados locais e operados em infraestrutura nacional. No Brasil, uma das iniciativas foi a **Amazônia IA**, da **WideLabs**, empresa de Porto Alegre.

## Apresentação e lançamento

Em **30 de julho de 2024**, a WideLabs anunciou o modelo, descrito pela empresa como um dos primeiros grandes modelos de linguagem nativos do português brasileiro, e o apresentou em Brasília, na **5ª Conferência Nacional de Ciência, Tecnologia e Inovação**, realizada de 30 de julho a 1º de agosto, o mesmo evento em que foi divulgada a proposta do Plano Brasileiro de Inteligência Artificial. Quatro dias antes, o presidente da empresa, Nelson Leoni, tinha sido recebido no gabinete da ministra da Ciência, Tecnologia e Inovação. O chat gratuito foi aberto ao público no início de agosto de 2024, segundo o Startupi e a Mobile Time.

[[imagem 1]]

> **Abril de 2025?** Reportagens do TecMundo e do Canaltech publicadas em 2025 situam o lançamento em abril daquele ano. As reportagens de 2024 mostram o anúncio em julho e o chat aberto em agosto de 2024. Em abril de 2025, a WideLabs apresentou a plataforma a clientes e à imprensa junto com a Ascenty, empresa de centros de dados, segundo a DCD Brasil.

> **Primeiro?** O TecMundo afirma que a WideLabs teve o primeiro grande modelo de linguagem brasileiro, em agosto de 2024. O museu não usa essa formulação: a [Maritaca AI](/evento/maritalk-e-sabia-maritaca-ai) já oferecia o MariTalk em 2023. A diferença está no critério, porque cada empresa destaca um aspecto, como o tamanho do modelo ou o treinamento desde o início em português.

O desenvolvimento foi feito em parceria com a **Nvidia** e a **Oracle**, e o modelo roda em dois centros de dados da Oracle no Brasil. A empresa informou ter usado grandes conjuntos de dados de fontes brasileiras, como institutos de pesquisa e universidades, seguindo a [LGPD](/evento/lgpd-lei-13-709), e planejava modelos menores especializados em áreas como direito, comunicação e medicina.

[[interativo fluxo-llm]]

> **O que não foi divulgado.** A WideLabs não publicou detalhes técnicos como o número de parâmetros do modelo. Afirmações sobre desempenho vêm da própria empresa e não puderam ser verificadas de forma independente nas fontes consultadas.

## Dados e infraestrutura no país

A proposta da Amazônia IA combina duas ideias: treinar com dados culturais e linguísticos brasileiros e manter o processamento em centros de dados no Brasil. Ambas fazem parte do debate sobre soberania digital, que no setor de software brasileiro tem raízes antigas, da reserva de mercado dos anos 1980 aos sistemas operacionais do [NCE/UFRJ](/evento/plurix-sistema-operacional-tipo-unix-do-nce-ufrj).

## Contexto

A Amazônia IA convive com outras iniciativas nacionais, como os modelos [Sabiá, da Maritaca AI](/evento/maritalk-e-sabia-maritaca-ai), e, como eles, se baseia na arquitetura [Transformer](/evento/transformer-attention-is-all-you-need).

## Linha do tempo

:: 2017 | Publicação da arquitetura Transformer.
:: 11/2022 | Lançamento do ChatGPT.
:: 26/07/2024 | Audiência da WideLabs no Ministério da Ciência, Tecnologia e Inovação.
:: 30/07/2024 | Anúncio da Amazônia IA, na 5ª Conferência Nacional de CT&I, em Brasília.
:: 08/2024 | Chat aberto ao público.
:: 04/2025 | Apresentação da plataforma com a Ascenty.' WHERE slug = 'amazonia-ia-widelabs';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('IAs brasileiras começam a nascer; capacidade de computação é o grande gargalo', 'Brazil Journal', 'Reportagem', 2024, 'https://braziljournal.com/ias-brasileiras-comecam-a-nascer-capacidade-de-computacao-e-o-grande-gargalo', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'amazonia-ia-widelabs' AND f.origem = 'texto' AND f.url = 'https://braziljournal.com/ias-brasileiras-comecam-a-nascer-capacidade-de-computacao-e-o-grande-gargalo' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('ChatGPT do Brasil: conheça algumas IAs nacionais e como elas funcionam', 'TecMundo', 'Reportagem', 2025, 'https://tecmundo.com.br/software/406610-chatgpt-do-brasil-conheca-algumas-ias-nacionais-e-como-elas-funcionam.htm', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'amazonia-ia-widelabs' AND f.origem = 'texto' AND f.url = 'https://tecmundo.com.br/software/406610-chatgpt-do-brasil-conheca-algumas-ias-nacionais-e-como-elas-funcionam.htm' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Gaia, Amazônia e mais 5 IAs generativas brasileiras', 'Canaltech', 'Reportagem', 2025, 'https://canaltech.com.br/inteligencia-artificial/gaia-amazonia-e-mais-5-ias-generativas-brasileiras/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'amazonia-ia-widelabs' AND f.origem = 'texto' AND f.url = 'https://canaltech.com.br/inteligencia-artificial/gaia-amazonia-e-mais-5-ias-generativas-brasileiras/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('WideLabs lança Amazônia IA', 'Startupi', 'Reportagem', 2024, 'https://startupi.com.br/widelabs-lanca-amazonia-ia/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'amazonia-ia-widelabs' AND f.origem = 'texto' AND f.url = 'https://startupi.com.br/widelabs-lanca-amazonia-ia/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Amazônia IA "fala" em português e foi criada por pesquisadores brasileiros', 'Canaltech', 'Reportagem', 2024, 'https://canaltech.com.br/inteligencia-artificial/amazonia-ia-fala-em-portugues-e-foi-criada-por-pesquisadores-brasileiros/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'amazonia-ia-widelabs' AND f.origem = 'texto' AND f.url = 'https://canaltech.com.br/inteligencia-artificial/amazonia-ia-fala-em-portugues-e-foi-criada-por-pesquisadores-brasileiros/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Reportagem sobre a Amazônia IA, de 06/08/2024', 'Mobile Time', 'Reportagem', 2024, 'https://www.mobiletime.com.br/?p=798826', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'amazonia-ia-widelabs' AND f.origem = 'texto' AND f.url = 'https://www.mobiletime.com.br/?p=798826' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Ascenty e WideLabs apresentam plataforma de IA brasileira', 'DCD Brasil', 'Reportagem', 2025, 'https://www.datacenterdynamics.com/br/not%C3%ADcias/ascenty-e-widelabs-apresentam-plataforma-de-ia-brasileira/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'amazonia-ia-widelabs' AND f.origem = 'texto' AND f.url = 'https://www.datacenterdynamics.com/br/not%C3%ADcias/ascenty-e-widelabs-apresentam-plataforma-de-ia-brasileira/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('26/07/2024 - Audiência com o Nelson Leoni, CEO da Widelabs', 'Ministério da Ciência, Tecnologia e Inovação (Flickr)', 'Registro fotográfico', 2024, 'https://www.flickr.com/photos/sintonizemcti/53883346033/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'amazonia-ia-widelabs' AND f.origem = 'texto' AND f.url = 'https://www.flickr.com/photos/sintonizemcti/53883346033/' GROUP BY e.id;

-- app-store
UPDATE evento SET texto = '## Um telefone que não aceitava programas

Quando a Apple lançou o primeiro iPhone, em 2007, ele não permitia que desenvolvedores de fora instalassem aplicativos nativos. A empresa sugeria que fossem criados aplicativos web, acessados pelo navegador. A pressão de desenvolvedores, e a existência de iPhones desbloqueados com programas não autorizados, mostraram que havia demanda por algo mais.

Em março de 2008, a Apple anunciou um kit de desenvolvimento (SDK) para o iPhone e uma loja para distribuir os aplicativos.

## 10 de julho de 2008

A **App Store** foi aberta em **10 de julho de 2008**, por meio do iTunes 7.7. Nos aparelhos, ela chegou no dia seguinte, com a versão 2.0 do software do iPhone e o lançamento do **iPhone 3G**.

[[imagem 1]]

O modelo era simples para o usuário e novo para o mercado:

- um único lugar, instalado no próprio telefone, para buscar, comprar e instalar aplicativos;
- desenvolvedores de qualquer lugar podiam publicar, depois de uma revisão da Apple;
- a Apple ficava com uma parte da receita das vendas, e o restante ia para o desenvolvedor;
- as atualizações eram distribuídas pela própria loja.

[[interativo loja-apps]]

Segundo o comunicado da Apple de 10 de julho de 2008, a loja abriu com **mais de 500 aplicativos**, gratuitos e pagos. Nos computadores, ela ficou disponível naquele dia, pelo iTunes 7.7; nos iPhones, a partir do dia seguinte, com o software 2.0 e o lançamento do iPhone 3G. Por isso as datas de 10 e 11 de julho aparecem em fontes diferentes: as duas estão corretas para canais distintos.

> **Software no bolso.** A App Store transformou o celular em plataforma: em vez de comprar um aparelho com funções fixas, o usuário passou a montar o seu conjunto de programas, de jogos a bancos.

## Efeitos

O modelo foi copiado rapidamente: o Google abriu o Android Market, mais tarde Google Play, no mesmo ano. Os aplicativos criaram novas profissões e empresas, mudaram setores inteiros, como transporte, comércio e bancos, e abriram debates sobre o controle das lojas e as taxas cobradas. No Brasil, bancos digitais como o [Nubank](/evento/fundacao-do-nubank) nasceram já pensados para o aplicativo.

## Linha do tempo

:: 06/2007 | Lançamento do primeiro iPhone, sem aplicativos de terceiros.
:: 03/2008 | Anúncio do SDK do iPhone.
:: 10/07/2008 | Abertura da App Store, pelo iTunes 7.7.
:: 11/07/2008 | iPhone 3G e software 2.0 chegam com a loja.' WHERE slug = 'app-store';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('iPhone 3G on Sale Tomorrow', 'Apple Newsroom', 'Comunicado oficial', 2008, 'https://www.apple.com/newsroom/2008/07/10iPhone-3G-on-Sale-Tomorrow/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'app-store' AND f.origem = 'texto' AND f.url = 'https://www.apple.com/newsroom/2008/07/10iPhone-3G-on-Sale-Tomorrow/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('App Store (Apple)', 'Wikipedia', 'Enciclopédia', NULL, 'https://en.wikipedia.org/wiki/App_Store_(Apple)', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'app-store' AND f.origem = 'texto' AND f.url = 'https://en.wikipedia.org/wiki/App_Store_(Apple)' GROUP BY e.id;

-- b-205-na-puc-rio
UPDATE evento SET texto = '## Um "cérebro eletrônico" no campus

Em 1960, a Pontifícia Universidade Católica do Rio de Janeiro recebeu um **Burroughs Datatron B-205**. A máquina chegou por um consórcio formado pelo CNPq, pelo Instituto de Pesquisas da Marinha (IPqM) e pelo Ministério das Relações Exteriores (Itamaraty), articulado pelo professor Cardoso, da PUC-Rio, que presidia o CNPq. Foi instalada em um Centro de Processamento de Dados criado especialmente para ela e é apresentada pelas fontes como **o primeiro computador a operar em uma universidade brasileira**.

[[imagem 1]]

## Como era a máquina

O B-205 era um computador **a válvulas**: cerca de 1.600 triodos duplos, além de milhares de diodos, resistores e capacitores, num conjunto de pouco mais de uma tonelada. Tinha memória de 4 mil palavras de 10 dígitos decimais e consumia cerca de 30 kVA. Para não superaquecer, o centro de processamento era o único lugar da universidade com ar-condicionado.

Uma soma levava de 0,1 a 1 milissegundo. Os resultados saíam em uma máquina de escrever ou em uma tabuladora IBM programada por painel de conexões, a 60 linhas por minuto. O custo foi de cerca de um milhão de dólares da época.

## Programar com hora marcada

O B-205 executava um trabalho de cada vez. Quem queria usá-lo marcava horário, às vezes com dias de antecedência. Para encontrar erros, o programador executava as instruções uma a uma, observando as luzes do painel. Como os programas rodavam por horas, a equipe, formada em grande parte por estudantes, se revezava em turnos, e um alarme tocava quando uma válvula ou um resistor queimava.

Entre os primeiros trabalhos estão simulações para a operação de reservatórios e para o fluxo de carga da Furnas, conduzidas por Jacques Cohen, um dos poucos pós-graduados em computação no país naquela época. Cohen e o padre Amaral organizaram o primeiro curso de programação do centro, que depois ficou a cargo do estudante de engenharia Sérgio Machado Rezende. O grupo também criou um [protótipo de compilador Algol e um simulador do B-205](/evento/puc-rio-prototipo-de-compilador-algol-e-simulador-do-b-205).

> **"Primeiro computador do Brasil"?** A própria PUC-Rio às vezes chama o B-205 de primeiro computador instalado no país. Outras fontes dão esse título ao [Univac 120 do governo paulista](/evento/univac-120-em-sao-paulo-1957), de 1957, que tecnicamente era uma calculadora eletrônica programada por painel. A afirmação mais segura, aceita pelas fontes consultadas, é a de primeiro computador em uma universidade brasileira.

## O que veio depois

Em torno do centro de processamento cresceu a computação na PUC-Rio. No fim dos anos 1960, a universidade passou a ter um IBM 7044, cedido pela IBM, no recém-criado Rio Datacentro. O Departamento de Informática foi criado no fim de 1967, e a primeira turma regular de mestrado começou em março de 1968. Trabalhos como a [recursividade em FORTRAN no IBM 7044](/evento/recursividade-em-fortran-na-puc-rio-ibm-7044) e o [montador NAP para o IBM 1130](/evento/nap-montador-assembler-para-o-ibm-1130-puc-rio) saíram desse ambiente.

## Linha do tempo

:: 1960 | O B-205 é instalado na PUC-Rio.
:: Anos 1960 | Primeiros cursos de programação, simulações para a Furnas, protótipo de compilador Algol.
:: Fim dos anos 1960 | Chega o IBM 7044, no Rio Datacentro.
:: 1967–1968 | Criação do Departamento de Informática e início do mestrado.' WHERE slug = 'b-205-na-puc-rio';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Burroughs Datatron B-205: o primeiro computador do Brasil', 'Departamento de Informática da PUC-Rio', 'Página institucional', NULL, 'https://www.inf.puc-rio.br/?p=7748', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'b-205-na-puc-rio' AND f.origem = 'texto' AND f.url = 'https://www.inf.puc-rio.br/?p=7748' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('História do Departamento de Informática', 'Departamento de Informática da PUC-Rio', 'Página institucional', NULL, 'https://www.inf.puc-rio.br/en/?p=130', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'b-205-na-puc-rio' AND f.origem = 'texto' AND f.url = 'https://www.inf.puc-rio.br/en/?p=130' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('The B-205 at PUC-Rio. History of the first computer to operate in a Brazilian university', 'M. Neves; S. Byington; A. von Staa', 'Artigo acadêmico (CLEI 2012)', 2012, 'https://nucleodememoria.vrac.puc-rio.br/node/19081', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'b-205-na-puc-rio' AND f.origem = 'texto' AND f.url = 'https://nucleodememoria.vrac.puc-rio.br/node/19081' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Une brève histoire du Département d''informatique de la PUC-Rio', 'Arndt von Staa', 'Artigo (Histoire de la recherche contemporaine)', 2018, 'https://hal.sorbonne-universite.fr/hal-01840931/document', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'b-205-na-puc-rio' AND f.origem = 'texto' AND f.url = 'https://hal.sorbonne-universite.fr/hal-01840931/document' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Sessenta anos de Tecnologia da Informação na USP', 'Universidade de São Paulo', 'Revista institucional', 2025, 'https://www.eesc.usp.br/informatica-admin/wp-content/uploads/2026/02/Revista_60_Anos_TI_USP.pdf', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'b-205-na-puc-rio' AND f.origem = 'texto' AND f.url = 'https://www.eesc.usp.br/informatica-admin/wp-content/uploads/2026/02/Revista_60_Anos_TI_USP.pdf' GROUP BY e.id;

-- basic-para-o-ibm-1130-ita
UPDATE evento SET texto = '## Uma linguagem feita para iniciantes

O **BASIC** (*Beginner''s All-purpose Symbolic Instruction Code*) foi criado em 1964 por John Kemeny e Thomas Kurtz, no Dartmouth College, nos Estados Unidos, para que estudantes de qualquer curso, e não só de engenharia ou matemática, pudessem programar. Seus comandos eram poucos e próximos do inglês, e cada linha do programa era numerada.

## Um trabalho de graduação no ITA

No Instituto Tecnológico de Aeronáutica, em São José dos Campos, os estudantes Pedro Salenbauch e Orlandoski desenvolveram, como trabalho de conclusão de curso, um **compilador BASIC residente** para o **IBM 1130**, o computador de mesa que a IBM lançara em 1965 e que se espalhou pelas universidades brasileiras. O trabalho está registrado como publicação interna do ITA de 1969.

[[imagem 1]]

> **O que se sabe.** A principal fonte sobre esse compilador é a citação que o artigo sobre o [COPPEFOR](/evento/coppefor-compilador-fortran-residente-da-coppe-ufrj) faz a ele, como trabalho anterior de Salenbauch. O artigo não descreve o projeto nem os recursos do compilador, e a publicação interna do ITA não foi localizada em versão digital. Por isso este verbete não detalha seu funcionamento.

## "Residente": o que isso significa

Um compilador **residente** fica inteiro na memória do computador enquanto trabalha, em vez de ser carregado do disco em partes. Em máquinas pequenas como o 1130, com poucas milhares de palavras de memória, isso exigia um programa compacto, mas tornava a compilação de programas curtos, como os de estudantes, muito mais rápida. Foi exatamente a ideia que Salenbauch desenvolveu em escala maior no COPPEFOR, alguns anos depois.

[[interativo compilacao]]

## Por que importa

O compilador BASIC do ITA é um dos registros mais antigos de software de sistema produzido por estudantes brasileiros. Ele marca o início da trajetória de um dos nomes centrais da computação acadêmica do país, que depois participaria do COPPEFOR, do [PLURIX](/evento/plurix-sistema-operacional-tipo-unix-do-nce-ufrj) e do [TROPIX](/evento/tropix-sistema-operacional-do-nce-ufrj-para-pcs).

## Linha do tempo

:: 1964 | Kemeny e Kurtz criam o BASIC, em Dartmouth.
:: 1965 | A IBM lança o 1130.
:: 1969 | Salenbauch e Orlandoski fazem um compilador BASIC para o IBM 1130, no ITA.
:: 1972 | Salenbauch defende na COPPE/UFRJ a dissertação sobre o COPPEFOR.' WHERE slug = 'basic-para-o-ibm-1130-ita';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('COPPEFOR: o compilador FORTRAN residente da COPPE/UFRJ', 'José Fabio Marinho de Araújo; Márcia Soeiro; Pedro Salenbauch', 'Artigo acadêmico (CLEI/SHIALC 2014)', 2014, 'https://clei.org/site/wp-content/uploads/2022/11/proceedingsSHIALC2014.pdf', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'basic-para-o-ibm-1130-ita' AND f.origem = 'texto' AND f.url = 'https://clei.org/site/wp-content/uploads/2022/11/proceedingsSHIALC2014.pdf' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('BASIC', 'Wikipedia', 'Enciclopédia', NULL, 'https://en.wikipedia.org/wiki/BASIC', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'basic-para-o-ibm-1130-ita' AND f.origem = 'texto' AND f.url = 'https://en.wikipedia.org/wiki/BASIC' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('IBM 1130', 'Wikipedia', 'Enciclopédia', NULL, 'https://en.wikipedia.org/wiki/IBM_1130', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'basic-para-o-ibm-1130-ita' AND f.origem = 'texto' AND f.url = 'https://en.wikipedia.org/wiki/IBM_1130' GROUP BY e.id;

-- booknet-primeira-loja-virtual-brasileira
UPDATE evento SET texto = '## Comprar livros sem sair de casa

Em 1995, a [internet comercial](/evento/inicio-da-internet-comercial-no-brasil) mal começava no Brasil, e pouca gente tinha acesso. Nos Estados Unidos, a Amazon, fundada em 1994, vendia livros pela web. Depois de visitar a sede da Amazon, o empreendedor **Jack London** fundou, ainda em **1995**, a **Booknet**, apontada pela Fast Company Brasil como a **primeira loja virtual do Brasil**. É uma afirmação da revista: o museu não encontrou uma segunda fonte que confirme a primazia.

## Como funcionava uma loja na web dos anos 1990

Uma loja virtual reunia, em um site, o que antes estava espalhado entre catálogo impresso, telefone e balcão: o cliente procurava o produto, fazia o pedido por um formulário e escolhia como pagar e receber. Por trás, havia um banco de dados de produtos, um sistema de pedidos e a logística de entrega.

[[interativo loja-virtual]]

> **Uma ilustração, não um registro.** O diagrama acima mostra as etapas de uma compra on-line em geral. As fontes consultadas não descrevem o sistema específico da Booknet.

## De Booknet a Submarino

No fim dos anos 1990, os investidores Antonio Bonchristiano, Marcelo Ballona e Flávio Jansen, com apoio do fundo GP Investimentos, criaram a TBL, que comprou a Booknet. Ela serviu de base para o **Submarino.com**, lançado em **novembro de 1999**. Meses depois veio o estouro da bolha das empresas de internet, mas o Submarino sobreviveu e se tornou uma das principais marcas do comércio eletrônico brasileiro. Em 2006, Submarino, Americanas.com e Shoptime se uniram na B2W.

[[imagem 1]]

## Por que importa

A Booknet abriu um caminho que mudaria o varejo brasileiro. O comércio eletrônico depende de software em todas as etapas: vitrine, busca, carrinho, pagamento, estoque e entrega. Mais tarde, meios de pagamento digitais como o [Pix](/evento/pix) se tornariam parte essencial dessa cadeia.

## Linha do tempo

:: 1994 | Fundação da Amazon, nos Estados Unidos.
:: 1995 | Jack London funda a Booknet.
:: 11/1999 | A Booknet dá origem ao Submarino.com.
:: 2006 | Fusão de Submarino, Americanas.com e Shoptime na B2W.' WHERE slug = 'booknet-primeira-loja-virtual-brasileira';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Os 25 momentos mais marcantes da internet brasileira', 'Fast Company Brasil', 'Reportagem', NULL, 'https://fastcompanybrasil.com/tech/os-25-momentos-mais-marcantes-da-internet-brasileira/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'booknet-primeira-loja-virtual-brasileira' AND f.origem = 'texto' AND f.url = 'https://fastcompanybrasil.com/tech/os-25-momentos-mais-marcantes-da-internet-brasileira/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Ibase e RNP, pai e mãe da rede verde-e-amarela', 'Senado Federal', 'Notícia', NULL, 'https://www2.senado.leg.br/jspui/bitstream/id/390130/1/noticia.htm', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'booknet-primeira-loja-virtual-brasileira' AND f.origem = 'texto' AND f.url = 'https://www2.senado.leg.br/jspui/bitstream/id/390130/1/noticia.htm' GROUP BY e.id;

-- bradesco-adota-o-ibm-1401
UPDATE evento SET texto = '## Um banco para a classe média urbana

O Banco Brasileiro de Descontos, o Bradesco, foi fundado em Marília, no interior de São Paulo, em 10 de março de 1943, por Amador Aguiar. Ao contrário dos bancos voltados aos cafeicultores, mirava comerciantes, funcionários públicos e pequenos proprietários. Em 1951 já era o maior banco privado do país, e em 1953 transferiu a sede para a **Cidade de Deus**, em Osasco. Com milhões de lançamentos manuais, o crescimento esbarrava no limite do trabalho em papel.

## O IBM 1401

Em **1962**, o Bradesco comprou um **IBM 1401** com 4 K de memória e passou a automatizar suas operações. As fontes do próprio banco e de histórias empresariais o apresentam como o primeiro banco brasileiro a incorporar o computador ao dia a dia.

[[imagem 1]]

O 1401 foi anunciado pela IBM em 5 de outubro de 1959 e se tornou um dos computadores mais populares de sua época, porque era barato o bastante para substituir as máquinas de cartões perfurados que dominavam os escritórios. Trabalhava com caracteres e números decimais, ideal para contas, folhas de pagamento e extratos. No Brasil, a fábrica da IBM em Benfica, no Rio de Janeiro, começou a montar o 1401 em 1961, segundo a própria empresa.

> **Afirmações de pioneirismo.** Várias fontes dizem que o Bradesco foi o primeiro banco do Brasil, ou mesmo a primeira empresa da América Latina, a comprar um computador. Essas afirmações vêm do próprio banco ou de textos baseados nele; outras empresas, como a Anderson Clayton e a Volkswagen do Brasil, já tinham computadores IBM desde 1959. O que as fontes sustentam com segurança é o pioneirismo do Bradesco na automação bancária no país.

## Software para o dinheiro de todos os dias

O computador transformou o trabalho bancário em processamento de dados: saldos, cheques e cobranças passaram a ser calculados por programas, em lote, a partir de cartões perfurados. Nas décadas seguintes, a automação bancária se tornou uma das áreas mais fortes do software brasileiro, com redes de agências interligadas, caixas eletrônicos e, mais tarde, o internet banking. Esse caminho chega ao [Sistema de Pagamentos Brasileiro](/evento/sistema-de-pagamentos-brasileiro-e-o-str) e ao [Pix](/evento/pix), já como infraestrutura nacional.

## Linha do tempo

:: 1943 | Fundação do Bradesco, em Marília.
:: 1953 | Sede transferida para a Cidade de Deus, em Osasco.
:: 05/10/1959 | A IBM anuncia o 1401.
:: 1961 | A IBM começa a montar o 1401 no Rio de Janeiro.
:: 1962 | O Bradesco compra um IBM 1401.' WHERE slug = 'bradesco-adota-o-ibm-1401';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Nossa história', 'Banco Bradesco', 'Página institucional', NULL, 'https://banco.bradesco/html/classic/sobre/index.shtm', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'bradesco-adota-o-ibm-1401' AND f.origem = 'texto' AND f.url = 'https://banco.bradesco/html/classic/sobre/index.shtm' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Bradesco', 'Tecnoblog', 'Artigo de referência', NULL, 'https://tecnoblog.net/sobre/bradesco/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'bradesco-adota-o-ibm-1401' AND f.origem = 'texto' AND f.url = 'https://tecnoblog.net/sobre/bradesco/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Banco Bradesco S.A. History', 'Funding Universe', 'Histórico empresarial', NULL, 'https://www.fundinguniverse.com/company-histories/banco-bradesco-s-a-history/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'bradesco-adota-o-ibm-1401' AND f.origem = 'texto' AND f.url = 'https://www.fundinguniverse.com/company-histories/banco-bradesco-s-a-history/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('IBM Brasil 100 anos', 'IBM Brasil', 'Publicação institucional', 2017, 'https://www.ibm.com/downloads/cas/LZXKE5DD', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'bradesco-adota-o-ibm-1401' AND f.origem = 'texto' AND f.url = 'https://www.ibm.com/downloads/cas/LZXKE5DD' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('The IBM 1401', 'IBM', 'Página histórica', NULL, 'https://www.ibm.com/history/1401', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'bradesco-adota-o-ibm-1401' AND f.origem = 'texto' AND f.url = 'https://www.ibm.com/history/1401' GROUP BY e.id;

-- cade-buscador-brasileiro
UPDATE evento SET texto = '## Como achar um site em 1995?

Quando a web começou a se popularizar, não havia um jeito fácil de descobrir o que existia nela. Nos Estados Unidos, o Yahoo!, criado em 1994 e transformado em empresa em 1995, organizava os sites em um **catálogo por categorias**, montado por pessoas. Os brasileiros precisavam de algo parecido para o conteúdo em português.

## Cadê? Achei!

Em **1995**, **Gustavo Viberti** e **Fábio de Oliveira** criaram o **Cadê?**, o primeiro buscador brasileiro a se popularizar. Como o Yahoo!, o site catalogava páginas manualmente e as dividia em categorias, como uma lista telefônica de endereços da web. O slogan "Cadê? Achei!" ficou na memória de quem usou a internet discada.

[[interativo catalogo-busca]]

Segundo reportagem da *Folha de S.Paulo* citada pelo Diário do Pará, em abril de 1999 o site somava mais de 41 milhões de páginas vistas por mês. O Cadê? também passou a oferecer busca de imagens, notícias e produtos.

> **Catálogo ou robô?** Os primeiros buscadores dependiam de pessoas para cadastrar e classificar sites. O Google, lançado em 1998, apostou em programas que percorrem a web sozinhos e ordenam os resultados pelos links entre as páginas. Com o crescimento da web, a classificação manual não conseguiu acompanhar.

## Vendas sucessivas

Em **1999**, o Cadê? foi comprado pela StarMedia, empresa voltada à internet latino-americana. Em **janeiro de 2002**, a StarMedia o vendeu ao **Yahoo!**. O endereço passou a redirecionar para o buscador da empresa norte-americana, e o Google acabou dominando o mercado brasileiro de buscas.

## Por que importa

O Cadê? mostra como a primeira geração da internet brasileira copiou e adaptou modelos estrangeiros, com sucesso local, e como a escala global das empresas de tecnologia acabou absorvendo essas iniciativas. Ele fez parte da mesma onda de 1995 e 1996 que trouxe a [Booknet](/evento/booknet-primeira-loja-virtual-brasileira), o [UOL e o BOL](/evento/lancamento-do-uol-e-do-bol).

## Linha do tempo

:: 1994–1995 | O Yahoo! surge nos Estados Unidos.
:: 1995 | Viberti e Oliveira criam o Cadê?.
:: 1998 | Lançamento do Google.
:: 1999 | A StarMedia compra o Cadê?.
:: 01/2002 | O Yahoo! compra o Cadê?.' WHERE slug = 'cade-buscador-brasileiro';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Conheça a história dos buscadores e veja como o Google alcançou o topo', 'Canaltech', 'Reportagem', NULL, 'https://canaltech.com.br/internet/conheca-a-historia-dos-buscadores-e-veja-como-o-google-alcancou-o-topo-47289/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'cade-buscador-brasileiro' AND f.origem = 'texto' AND f.url = 'https://canaltech.com.br/internet/conheca-a-historia-dos-buscadores-e-veja-como-o-google-alcancou-o-topo-47289/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('23 anos do Google: como se buscava termos pela internet antes dele?', 'Rolling Stone Brasil', 'Reportagem', 2021, 'https://rollingstone.com.br/?p=124840', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'cade-buscador-brasileiro' AND f.origem = 'texto' AND f.url = 'https://rollingstone.com.br/?p=124840' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('StarMedia Sells Search Engine to Yahoo! Brasil', 'Internet News', 'Reportagem', 2002, 'https://www.internetnews.com/it-management/starmedia-sells-search-engine-to-yahoo-brasil/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'cade-buscador-brasileiro' AND f.origem = 'texto' AND f.url = 'https://www.internetnews.com/it-management/starmedia-sells-search-engine-to-yahoo-brasil/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('O que aconteceu com o Cadê?', 'Diário do Pará', 'Reportagem', NULL, 'https://diariodopara.com.br/noticias/curiosidades/o-que-aconteceu-com-o-cade/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'cade-buscador-brasileiro' AND f.origem = 'texto' AND f.url = 'https://diariodopara.com.br/noticias/curiosidades/o-que-aconteceu-com-o-cade/' GROUP BY e.id;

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

-- cescem-vestibular-processado-por-computador-na-usp
UPDATE evento SET texto = '## Um vestibular para seis escolas

Em 1964, seis escolas médicas e de ciências biológicas do estado de São Paulo decidiram unificar seus exames de ingresso. Para isso foi criado o **CESCEM** (Centro de Seleção de Candidatos às Escolas Médicas e Biológicas), que mais tarde daria origem à Fundação Carlos Chagas. Corrigir à mão milhares de provas iguais, no mesmo prazo, era um trabalho lento e sujeito a erros. O professor Walter Leser confiou a correção e o processamento das provas ao **Centro de Cálculo Numérico (CCN)** da USP.

## O primeiro computador da USP

O CCN tinha sido criado para abrigar o primeiro computador da universidade, um **IBM 1620** comprado em 1962 e instalado no prédio do Biênio da Escola Politécnica. Era uma máquina modesta mesmo para a época: 20 mil dígitos decimais de memória, sem discos e sem impressora ligada diretamente a ela. Os dados entravam e saíam em cartões perfurados.

[[imagem 1]]

## Como as provas viravam dados

A primeira edição do CESCEM, em 1964 e 1965, foi processada nesse IBM 1620:

- as folhas de resposta, marcadas a lápis pelos candidatos, passavam por uma leitora **IBM Mark Sense**, que perfurava cartões a partir das marcas;
- os programas de correção e classificação foram escritos em **SPS** (Symbolic Programming System), a linguagem de montagem do IBM 1620, por Cláudio Lucchesi, Reinaldo Braga e Sílvio Ursic, sob orientação de Valdemar Setzer;
- quando uma marca estava fraca demais e o cartão era rejeitado, os estagiários Routo Terada e Siang Wun Song reforçavam a lápis as marcações e o cartão era processado de novo.

> **Linguagem de montagem.** Em SPS, cada linha do programa corresponde a uma instrução da máquina, escrita com abreviações em vez de números. É bem mais trabalhoso do que programar em [FORTRAN](/evento/fortran), mas dava controle total sobre a pouca memória disponível.

O CESCEM doou discos de 2 milhões de dígitos ao centro, e a FAPESP financiou a ampliação da memória para 40 mil dígitos.

## Depois do 1620

A partir de 1968, o processamento passou para um **Burroughs B-3500**, máquina bem maior, sob coordenação do professor Isaías Raw; Tomasz Kowaltowski escreveu os programas de convocação dos candidatos. No mesmo ano, o CCN passou a se chamar Centro de Computação Eletrônica (CCE).

## Por que importa

O CESCEM é um dos primeiros exemplos no Brasil de um grande processo público, que afetava milhares de pessoas, resolvido com software escrito no país. Vários dos estudantes e professores envolvidos se tornaram nomes importantes da computação brasileira. O mesmo centro foi o ambiente da tese de Valdemar Setzer sobre o [compilador FUSP](/evento/fusp-compilador-fortran-de-valdemar-setzer-na-usp).

## Linha do tempo

:: 1962 | A USP compra o IBM 1620; criação do CCN.
:: 1964 | Criação do CESCEM.
:: 1964–1965 | Primeiro vestibular do CESCEM processado no IBM 1620.
:: 1968 | Processamento passa ao Burroughs B-3500; o CCN vira CCE.' WHERE slug = 'cescem-vestibular-processado-por-computador-na-usp';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('História do Centro de Cálculo Numérico (CCN) e suas Contribuições', 'Isu Fang; Paulo Feofiloff; Tomasz Kowaltowski; Cláudio L. Lucchesi; Valdemar W. Setzer; Siang Wun Song; Routo Terada', 'Relato histórico (IME-USP)', 2017, 'https://users.ime.usp.br/~song/ime/ccn-origem-comp.pdf', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'cescem-vestibular-processado-por-computador-na-usp' AND f.origem = 'texto' AND f.url = 'https://users.ime.usp.br/~song/ime/ccn-origem-comp.pdf' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('IBM 1620', 'Wikipedia', 'Enciclopédia', NULL, 'https://en.wikipedia.org/wiki/IBM_1620', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'cescem-vestibular-processado-por-computador-na-usp' AND f.origem = 'texto' AND f.url = 'https://en.wikipedia.org/wiki/IBM_1620' GROUP BY e.id;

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

-- compilador-snobol-para-o-ibm-1130-coppe-ufrj
UPDATE evento SET texto = '## Uma linguagem para manipular texto

A maioria das linguagens dos anos 1960 nasceu para fazer contas, como o [FORTRAN](/evento/fortran), ou para processar registros comerciais, como o [COBOL](/evento/cobol-codasyl). O **SNOBOL** tinha outro foco: **manipular textos**. Criado nos Bell Labs entre 1962 e 1967 por David Farber, Ralph Griswold e Ivan Polonsky, ele trazia como recurso central a **busca de padrões** em cadeias de caracteres, algo como as expressões regulares usadas hoje, mas mais poderoso. Era usado em processamento de linguagem natural, em análise de textos literários e na construção de compiladores.

## A dissertação de 1971

Em 1971, **Guilherme Chagas Rodrigues** defendeu na COPPE/UFRJ, sob orientação de **Denis França Leite**, a dissertação **"Estudo e Implantação de Um Compilador Snobol"**, voltada a um compilador SNOBOL para o **IBM 1130**, o computador do centro de computação da universidade. O trabalho está catalogado no programa de Engenharia de Sistemas e Computação da COPPE e no repositório institucional da UFRJ.

[[imagem 1]]

> **Um desafio de memória.** O SNOBOL cria e descarta cadeias de texto o tempo todo durante a execução, o que exige gerenciar a memória dinamicamente. Implementar isso no IBM 1130, uma máquina com poucas milhares de palavras de memória, era um problema técnico considerável. A ficha da dissertação não detalha as soluções adotadas.

[[interativo compilacao]]

## Contexto

A dissertação é parte de um conjunto de trabalhos feitos no fim dos anos 1960 e início dos 1970 em torno do IBM 1130, nas universidades brasileiras: o [COPPEFOR](/evento/coppefor-compilador-fortran-residente-da-coppe-ufrj), na própria COPPE, o [montador NAP](/evento/nap-montador-assembler-para-o-ibm-1130-puc-rio), na PUC-Rio, e o [BASIC do ITA](/evento/basic-para-o-ibm-1130-ita). Juntos, mostram a formação de uma comunidade local capaz de implementar linguagens de programação, e não apenas de usá-las.

## Linha do tempo

:: 1962–1967 | Farber, Griswold e Polonsky criam o SNOBOL nos Bell Labs.
:: 1966 | A COPPE/UFRJ recebe seu IBM 1130.
:: 1971 | Dissertação sobre a implantação de um compilador SNOBOL na COPPE/UFRJ.' WHERE slug = 'compilador-snobol-para-o-ibm-1130-coppe-ufrj';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Estudo e Implantação de Um Compilador Snobol (ficha da dissertação)', 'PESC/COPPE-UFRJ', 'Ficha de dissertação', 1971, 'https://cos.ufrj.br/index.php/en/publicacoes-pesquisa/details/20/2761', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'compilador-snobol-para-o-ibm-1130-coppe-ufrj' AND f.origem = 'texto' AND f.url = 'https://cos.ufrj.br/index.php/en/publicacoes-pesquisa/details/20/2761' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Estudo e Implantação de Um Compilador Snobol (repositório institucional)', 'Guilherme Chagas Rodrigues, UFRJ', 'Dissertação de mestrado', 1971, 'https://hdl.handle.net/11422/3730', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'compilador-snobol-para-o-ibm-1130-coppe-ufrj' AND f.origem = 'texto' AND f.url = 'https://hdl.handle.net/11422/3730' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('SNOBOL', 'Wikipedia', 'Enciclopédia', NULL, 'https://en.wikipedia.org/wiki/SNOBOL', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'compilador-snobol-para-o-ibm-1130-coppe-ufrj' AND f.origem = 'texto' AND f.url = 'https://en.wikipedia.org/wiki/SNOBOL' GROUP BY e.id;

-- conectiva-linux
UPDATE evento SET texto = '## O Linux em português

Em meados dos anos 1990, o [Linux](/evento/linux) se espalhava entre estudantes e profissionais pela internet, mas instalá-lo exigia conhecimento técnico e quase toda a documentação estava em inglês. Para a maioria dos usuários brasileiros, essa era uma barreira real.

[[imagem 1]]

## A Conectiva

Em **28 de agosto de 1995**, um grupo liderado por **Arnaldo Carvalho de Melo** fundou a **Conectiva**, em **Curitiba**. A empresa traduziu para o português a distribuição Slackware e passou a produzir a sua própria distribuição, o **Conectiva Linux**, que se tornou uma das mais relevantes do país. Além do suporte completo ao português, a Conectiva desenvolveu ferramentas gráficas de instalação e configuração e melhorou o reconhecimento de hardware.

[[interativo camadas-gnu-linux]]

O modelo de negócio era típico das empresas de software livre: o sistema podia ser copiado, e a receita vinha da venda de caixas com manuais, de **consultoria, treinamento, desenvolvimento e manutenção**. No início dos anos 2000, a empresa ganhou espaço entre usuários domésticos e empresas.

> **Distribuição, não sistema próprio.** A Conectiva não criou um novo sistema operacional: reuniu o kernel Linux, as ferramentas do [Projeto GNU](/evento/projeto-gnu) e outros programas livres, adaptou tudo para o público brasileiro e acrescentou suas próprias ferramentas. É exatamente o papel de uma distribuição.

## O fim da marca

Em **2005**, a francesa Mandrakesoft comprou a Conectiva por cerca de 2,23 milhões de dólares. Da fusão nasceram a empresa Mandriva e a distribuição **Mandriva Linux**, e a marca Conectiva deixou de existir. A versão brasileira foi descontinuada algum tempo depois.

## Legado

A Conectiva formou desenvolvedores que continuaram atuando no software livre e mostrou que uma empresa brasileira podia participar de um ecossistema internacional de software aberto. Ela é uma das pontes entre o [TROPIX](/evento/tropix-sistema-operacional-do-nce-ufrj-para-pcs), sistema livre acadêmico do NCE/UFRJ, e a adoção do Linux em governos e empresas brasileiras nos anos 2000.

## Linha do tempo

:: 1991 | Linus Torvalds anuncia o Linux.
:: 28/08/1995 | Fundação da Conectiva, em Curitiba.
:: Início dos anos 2000 | O Conectiva Linux ganha usuários domésticos e empresas.
:: 2005 | Compra pela Mandrakesoft e criação da Mandriva.' WHERE slug = 'conectiva-linux';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Conectiva Linux: o sistema operacional do Paraná que quase venceu o Windows no Brasil dos anos 2000', 'Exame', 'Reportagem', NULL, 'https://exame.com/tecnologia/conectiva-linux-sistema-operacional-do-parana-que-quase-venceu-o-windows-no-brasil-dos-anos-2000/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'conectiva-linux' AND f.origem = 'texto' AND f.url = 'https://exame.com/tecnologia/conectiva-linux-sistema-operacional-do-parana-que-quase-venceu-o-windows-no-brasil-dos-anos-2000/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Conectiva: the birth of a Linux distribution', 'Linux.co.cr', 'Artigo', 2000, 'https://linux.co.cr/free-unix-os/review/2000/07-a.html', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'conectiva-linux' AND f.origem = 'texto' AND f.url = 'https://linux.co.cr/free-unix-os/review/2000/07-a.html' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Conectiva Linux 3, 4 e 5', 'Hardware.com.br', 'Artigo', NULL, 'https://hardware.com.br/?p=76058', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'conectiva-linux' AND f.origem = 'texto' AND f.url = 'https://hardware.com.br/?p=76058' GROUP BY e.id;

-- conferencia-da-otan-sobre-engenharia-de-software
UPDATE evento SET texto = '## Quando o software começou a atrasar

Nos anos 1960, os computadores ficaram muito mais rápidos e baratos, e os sistemas encomendados a eles cresceram na mesma proporção: sistemas operacionais, controle de tráfego aéreo, reservas de passagens, defesa. Os projetos de software passaram a estourar prazos e orçamentos e a chegar cheios de erros. Muitos participantes da época descreveram essa situação como uma **"crise do software"**.

[[imagem 1]]

## Garmisch, outubro de 1968

O Comitê de Ciência da OTAN patrocinou uma conferência de trabalho sobre o tema em **Garmisch-Partenkirchen**, na Alemanha, de **7 a 11 de outubro de 1968**. Mais de **50 pessoas de 11 países** participaram: professores, fabricantes de computadores e usuários de grandes sistemas. O presidente da conferência foi o alemão **Friedrich L. Bauer**, a quem se atribui a escolha do nome.

O nome era uma provocação. O relatório oficial explica que a expressão **"software engineering"** foi escolhida por sugerir que a produção de software precisava das bases teóricas e das disciplinas práticas das engenharias tradicionais, algo que ainda não existia.

[[interativo otan-temas]]

## O relatório

O relatório, editado por **Peter Naur** e **Brian Randell** e publicado em janeiro de 1969, reúne muitas citações diretas das discussões, inclusive as divergências. Ele se organiza em torno das etapas da vida de um software: a relação com o hardware, o **projeto**, a **produção** (implementação), a distribuição e a **manutenção** (*service*). Entre os assuntos estavam como estimar prazos, como dividir sistemas grandes em módulos, como testar e como documentar.

Uma segunda conferência foi realizada em Roma, em 1969, mas Randell contou mais tarde que saiu dela desiludido com os rumos do debate.

> **Marco fundador ou mito?** A visão mais comum é a de que a crise do software levou à conferência, e a conferência criou a disciplina. Historiadores como Hans Dieter Hellige consideram essa narrativa simplificada: a expressão e o debate sobre a crise já circulavam antes, e a importância de Garmisch foi reforçada pelas comemorações de aniversário feitas pelos próprios participantes. As duas leituras concordam que 1968 virou o ponto de referência da área.

## Legado

A expressão "engenharia de software" se espalhou por cursos, livros e empresas. Métodos que vieram depois, do projeto estruturado ao [Manifesto Ágil](/evento/manifesto-agil), de 2001, são respostas diferentes à mesma pergunta levantada em Garmisch: como produzir software grande com qualidade, no prazo e no custo previstos. Randell observou em 2018 que grandes projetos de software sob encomenda ainda sofrem com problemas parecidos com os discutidos em 1968.

## Linha do tempo

:: 07–11/10/1968 | Conferência em Garmisch, presidida por F. L. Bauer.
:: 01/1969 | Publicação do relatório editado por Naur e Randell.
:: 10/1969 | Segunda conferência, em Roma.
:: 2001 | O Manifesto Ágil propõe outra forma de organizar o desenvolvimento.
:: 2018 | Randell revisita os 50 anos de Garmisch.' WHERE slug = 'conferencia-da-otan-sobre-engenharia-de-software';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Software Engineering: Report on a conference sponsored by the NATO Science Committee (Garmisch, 7–11 Oct. 1968)', 'Peter Naur; Brian Randell (eds.)', 'Relatório original', 1969, 'https://homepages.cs.ncl.ac.uk/brian.randell/NATO/nato1968.PDF', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'conferencia-da-otan-sobre-engenharia-de-software' AND f.origem = 'texto' AND f.url = 'https://homepages.cs.ncl.ac.uk/brian.randell/NATO/nato1968.PDF' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Fifty Years of Software Engineering, or The View from Garmisch', 'Brian Randell', 'Artigo (arXiv)', 2018, 'https://arxiv.org/abs/1805.02742', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'conferencia-da-otan-sobre-engenharia-de-software' AND f.origem = 'texto' AND f.url = 'https://arxiv.org/abs/1805.02742' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Cold War comfort on software engineering''s birthday', 'The Register', 'Reportagem', 2008, 'https://www.theregister.com/2008/10/07/software_engineering_birthday/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'conferencia-da-otan-sobre-engenharia-de-software' AND f.origem = 'texto' AND f.url = 'https://www.theregister.com/2008/10/07/software_engineering_birthday/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Software Engineering Approaches (sobre a recepção das conferências de 1968/69)', 'Hans Dieter Hellige, Universidade de Bremen', 'Artigo acadêmico', 2006, 'https://www.uni-bremen.de/fileadmin/user_upload/sites/artec/Publikationen/Mitglieder/Hellige_2006_Software_Engineering_Approaches.pdf', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'conferencia-da-otan-sobre-engenharia-de-software' AND f.origem = 'texto' AND f.url = 'https://www.uni-bremen.de/fileadmin/user_upload/sites/artec/Publikationen/Mitglieder/Hellige_2006_Software_Engineering_Approaches.pdf' GROUP BY e.id;

-- coppefor-compilador-fortran-residente-da-coppe-ufrj
UPDATE evento SET texto = '## Centenas de programas pequenos por dia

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
:: Anos 1970 | O COPPEFOR é distribuído a outras universidades.' WHERE slug = 'coppefor-compilador-fortran-residente-da-coppe-ufrj';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('COPPEFOR: o compilador FORTRAN residente da COPPE/UFRJ', 'José Fabio Marinho de Araújo; Márcia Soeiro; Pedro Salenbauch', 'Artigo acadêmico (CLEI/SHIALC 2014)', 2014, 'https://clei.org/site/wp-content/uploads/2022/11/proceedingsSHIALC2014.pdf', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'coppefor-compilador-fortran-residente-da-coppe-ufrj' AND f.origem = 'texto' AND f.url = 'https://clei.org/site/wp-content/uploads/2022/11/proceedingsSHIALC2014.pdf' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Sistema COPPE-FORTRAN (dissertação de mestrado)', 'PESC/COPPE-UFRJ', 'Ficha de dissertação', 1972, 'https://pesc.coppe.ufrj.br/index.php/en/publicacoes-pesquisa/details/20/994', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'coppefor-compilador-fortran-residente-da-coppe-ufrj' AND f.origem = 'texto' AND f.url = 'https://pesc.coppe.ufrj.br/index.php/en/publicacoes-pesquisa/details/20/994' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Projeto Memória NCE/UFRJ: década de 1970', 'NCE/UFRJ', 'Página institucional', NULL, 'https://memoria.nce.ufrj.br/decadas/1970-2/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'coppefor-compilador-fortran-residente-da-coppe-ufrj' AND f.origem = 'texto' AND f.url = 'https://memoria.nce.ufrj.br/decadas/1970-2/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Ícones da Computação', 'NCE/UFRJ', 'Página institucional', NULL, 'https://memoria.nce.ufrj.br/icones-da-computacao/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'coppefor-compilador-fortran-residente-da-coppe-ufrj' AND f.origem = 'texto' AND f.url = 'https://memoria.nce.ufrj.br/icones-da-computacao/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Memórias da história da computação brasileira (apresentação)', 'Jayme Luiz Szwarcfiter, PESC/COPPE-UFRJ', 'Apresentação acadêmica', 2015, 'https://pesc.coppe.ufrj.br/semana/2015/slides/slides_jayme.pdf', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'coppefor-compilador-fortran-residente-da-coppe-ufrj' AND f.origem = 'texto' AND f.url = 'https://pesc.coppe.ufrj.br/semana/2015/slides/slides_jayme.pdf' GROUP BY e.id;

-- criacao-do-comite-gestor-da-internet-no-brasil-cgi-br
UPDATE evento SET texto = '## Quem cuida da internet brasileira?

Com a abertura da [internet comercial](/evento/inicio-da-internet-comercial-no-brasil), em 1995, surgiram perguntas novas: quem distribuiria os nomes terminados em .br e os endereços IP, quem recomendaria padrões técnicos, como coordenar governo, empresas, universidades e usuários? A resposta foi criar um comitê com representantes dos vários setores, e não entregar a internet a um único órgão.

[[imagem 1]]

## A portaria de 1995

A **Portaria Interministerial nº 147**, de **31 de maio de 1995**, dos ministérios das Comunicações e da Ciência e Tecnologia, criou o **Comitê Gestor Internet do Brasil**. Entre suas atribuições estavam:

- acompanhar a oferta de serviços de internet no país;
- estabelecer recomendações sobre padrões e procedimentos técnicos e operacionais;
- coordenar a atribuição de endereços IP e o registro de nomes de domínio;
- coletar, organizar e disseminar informações sobre os serviços de internet.

Os primeiros membros foram nomeados por outra portaria interministerial, a nº 183, do mesmo ano.

## Um modelo multissetorial

Em 2003, o **Decreto nº 4.829** reorganizou o comitê, que passou a se chamar Comitê Gestor da Internet no Brasil (CGI.br), com membros do governo, do setor empresarial, do terceiro setor e da comunidade científica e tecnológica, 21 membros ao todo, parte deles eleitos pelos próprios setores.

[[interativo cgi-composicao]]

Para executar as decisões do comitê foi criado o **NIC.br**, entidade civil sem fins lucrativos que opera o Registro.br, responsável pelos [domínios .br](/evento/registro-do-dominio-br), e mantém centros de estudos, de tratamento de incidentes de segurança e de medição da qualidade da internet.

> **Um decálogo para a rede.** Em 5 de junho de 2009, o CGI.br aprovou dez princípios para a governança e o uso da internet, como liberdade de expressão, privacidade, neutralidade da rede e governança democrática. Segundo o próprio CGI.br, esses princípios inspiraram o [Marco Civil da Internet](/evento/marco-civil-da-internet-lei-12-965), de 2014.

## Legado

O modelo brasileiro de governança, com participação de vários setores, é citado internacionalmente como exemplo. Em 2014, São Paulo sediou o NETmundial, encontro global sobre o futuro da governança da internet organizado com participação do CGI.br.

## Linha do tempo

:: 31/05/1995 | A Portaria Interministerial nº 147 cria o Comitê Gestor.
:: 1995 | A Portaria nº 183 nomeia os primeiros membros.
:: 2003 | O Decreto nº 4.829 reorganiza o CGI.br; criação do NIC.br.
:: 2009 | Os dez princípios para a governança e uso da internet.
:: 2014 | Marco Civil da Internet e NETmundial, em São Paulo.' WHERE slug = 'criacao-do-comite-gestor-da-internet-no-brasil-cgi-br';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Portaria Interministerial nº 147, de 31 de maio de 1995', 'Ministério das Comunicações; Ministério da Ciência e Tecnologia (acervo CGI.br)', 'Norma', 1995, 'https://cgi.br/portarias/numero/Portaria_147.pdf', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'criacao-do-comite-gestor-da-internet-no-brasil-cgi-br' AND f.origem = 'texto' AND f.url = 'https://cgi.br/portarias/numero/Portaria_147.pdf' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Portaria Interministerial nº 183, de 1995', 'Ministério das Comunicações; Ministério da Ciência e Tecnologia (acervo CGI.br)', 'Norma', 1995, 'https://cgi.br/portarias/numero/Portaria_183.pdf', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'criacao-do-comite-gestor-da-internet-no-brasil-cgi-br' AND f.origem = 'texto' AND f.url = 'https://cgi.br/portarias/numero/Portaria_183.pdf' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Decreto nº 4.829, de 3 de setembro de 2003 (composição do CGI.br)', 'Presidência da República', 'Decreto', 2003, 'https://www.planalto.gov.br/ccivil_03/decreto/2003/d4829.htm', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'criacao-do-comite-gestor-da-internet-no-brasil-cgi-br' AND f.origem = 'texto' AND f.url = 'https://www.planalto.gov.br/ccivil_03/decreto/2003/d4829.htm' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('O CGI.br e o Marco Civil da Internet', 'CGI.br', 'Publicação institucional', NULL, 'https://cg.org.br/media/docs/publicacoes/4/CGI-e-o-Marco-Civil.pdf', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'criacao-do-comite-gestor-da-internet-no-brasil-cgi-br' AND f.origem = 'texto' AND f.url = 'https://cg.org.br/media/docs/publicacoes/4/CGI-e-o-Marco-Civil.pdf' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Uma breve história da internet e do Comitê Gestor da Internet no Brasil', 'Migalhas', 'Artigo', NULL, 'https://migalhas.com.br/coluna/direito-digital/227866/uma-breve-historia-da-internet-e-do-comite-gestor-da-internet-no-brasil', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'criacao-do-comite-gestor-da-internet-no-brasil-cgi-br' AND f.origem = 'texto' AND f.url = 'https://migalhas.com.br/coluna/direito-digital/227866/uma-breve-historia-da-internet-e-do-comite-gestor-da-internet-no-brasil' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Princípios para a governança e uso da internet (Resolução CGI.br/RES/2009/003/P)', 'CGI.br', 'Resolução', 2009, 'https://www.cgi.br/resolucoes/documento/2009/003', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'criacao-do-comite-gestor-da-internet-no-brasil-cgi-br' AND f.origem = 'texto' AND f.url = 'https://www.cgi.br/resolucoes/documento/2009/003' GROUP BY e.id;

-- declaracao-do-irpf-pela-internet
UPDATE evento SET texto = '## Do formulário de papel ao disquete

Durante décadas, a declaração do Imposto de Renda era um formulário de papel, preenchido à mão, entregue em agências e depois digitado por operadores para entrar nos sistemas do [Serpro](/evento/serpro-e-os-primeiros-grandes-sistemas-nacionais-cpf-e-irpf). Era um trabalho enorme, sujeito a erros de preenchimento e de digitação. Em **1991**, a Receita Federal passou a aceitar a declaração em **disquete**, gerada por um programa de computador, o **PGD** (Programa Gerador da Declaração), desenvolvido pelo Serpro.

[[imagem 1]]

## A declaração pela internet

Em **1997**, o Serpro criou o **ReceitaNet**, e a Receita Federal passou a receber declarações do Imposto de Renda **pela internet**. O contribuinte instalava o programa a partir de um CD ou baixando-o da rede, preenchia a declaração no próprio computador e a transmitia on-line, recebendo um recibo de entrega.

[[interativo irpf-internet]]

> **Erros evitados na origem.** O programa conferia contas e campos obrigatórios antes do envio. Com isso, boa parte dos erros que antes só apareciam depois da digitação passou a ser corrigida pelo próprio contribuinte.

## Uma mudança de hábito

A declaração pela internet foi um dos primeiros serviços públicos digitais usados em massa no Brasil, numa época em que poucas famílias tinham computador e acesso à rede, e muitos recorriam a contadores ou a computadores de terceiros. Com os anos, o papel e o disquete deixaram de ser aceitos, e hoje todos os tributos são declarados de forma eletrônica, assim como a escrituração das empresas, pelo sistema SPED.

## Por que importa

O caso mostra a continuidade de uma linha de software público que começou com o CPF e o IRPF, nos anos 1960, e chegou ao [gov.br](/evento/gov-br-portal-unico-do-governo-federal). É também um dos primeiros exemplos brasileiros de **governo eletrônico**: um serviço desenhado para ser usado diretamente pelo cidadão, sem intermediários.

## Linha do tempo

:: 1968–1969 | O Serpro implanta o CPF e o sistema do IRPF.
:: 1991 | Declaração em disquete, com o PGD.
:: 1997 | ReceitaNet: declaração pela internet.
:: 2019 | O Serpro lança o gov.br.' WHERE slug = 'declaracao-do-irpf-pela-internet';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('PGD: trinta anos', 'Serpro', 'Notícia institucional', 2021, 'https://serpro.gov.br/menu/noticias/noticias-2021/pgd-trinta-anos', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'declaracao-do-irpf-pela-internet' AND f.origem = 'texto' AND f.url = 'https://serpro.gov.br/menu/noticias/noticias-2021/pgd-trinta-anos' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('A Receita Federal na internet', 'ENAP', 'Estudo de caso', NULL, 'https://repositorio.enap.gov.br/handle/1/841', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'declaracao-do-irpf-pela-internet' AND f.origem = 'texto' AND f.url = 'https://repositorio.enap.gov.br/handle/1/841' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Seis décadas de muita inovação e muitas realizações', 'Serpro, Revista Tema 239', 'Publicação institucional', 2025, 'https://serpro.gov.br/menu/noticias/noticias-2025/seis-decadas-de-muita-inovacao-e-muitas-realizacoes', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'declaracao-do-irpf-pela-internet' AND f.origem = 'texto' AND f.url = 'https://serpro.gov.br/menu/noticias/noticias-2025/seis-decadas-de-muita-inovacao-e-muitas-realizacoes' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Os 25 momentos mais marcantes da internet brasileira', 'Fast Company Brasil', 'Reportagem', NULL, 'https://fastcompanybrasil.com/tech/os-25-momentos-mais-marcantes-da-internet-brasileira/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'declaracao-do-irpf-pela-internet' AND f.origem = 'texto' AND f.url = 'https://fastcompanybrasil.com/tech/os-25-momentos-mais-marcantes-da-internet-brasileira/' GROUP BY e.id;

-- do-siga-advanced-ao-erp-protheus
UPDATE evento SET texto = '## O que é um ERP

Uma empresa tem vendas, compras, estoque, contas a pagar e a receber, contabilidade, impostos e folha de pagamento. Durante décadas, cada área teve seu próprio programa, quando tinha algum, e os dados passavam de um para outro em papel ou redigitados.

[[imagem 1]]

Um **ERP** (*Enterprise Resource Planning*, planejamento de recursos empresariais) junta essas áreas num só sistema, dividido em **módulos** que gravam no **mesmo banco de dados**. Uma venda registrada no faturamento baixa o estoque, gera a conta a receber e produz o lançamento contábil, sem redigitação.

[[interativo erp-modulos]]

No Brasil, esse tipo de sistema tem um desafio extra: a legislação fiscal e trabalhista muda com frequência e varia entre estados e municípios. Um ERP brasileiro precisa ser atualizado o tempo todo e permitir que cada cliente adapte o sistema às suas regras.

## Siga Advanced (1991)

A linha de produtos da [Microsiga](/evento/fundacao-da-microsiga-futura-totvs) chega aos anos 1990 com o **Siga Advanced**, lançado em **1991** segundo publicação da própria TOTVS e várias fontes do setor. O sistema era escrito em **Clipper**, linguagem do padrão **xBase** muito usada no Brasil para aplicativos comerciais em MS-DOS.

Com a chegada do Windows, a empresa precisou levar milhões de linhas de código para a interface gráfica. Segundo apresentação de 2020 da equipe TOTVS Developers, a primeira iniciativa foi portar o sistema para o **FiveWin**, um conjunto de bibliotecas que dava telas do Windows a programas em Clipper; a documentação técnica da TOTVS cita o caminho Clipper, Visual Objects e depois FiveWin.

> **Por que não reescrever tudo?** Reescrever um ERP inteiro em outra linguagem significaria anos de trabalho e de testes, com o risco de introduzir erros em regras fiscais que já funcionavam. A resposta da Microsiga foi criar a própria linguagem, compatível com o código existente: o [ADVPL](/evento/advpl-advanced-protheus-language).

## Advanced Protheus (1999)

Em **1999**, a quinta geração do sistema ganhou um nome novo: **Advanced Protheus**, ou **AP5**. Segundo Júlio Wittwer, engenheiro de tecnologia da TOTVS, a primeira versão (5.07) já trazia um servidor de aplicação para Windows 9x e Windows NT, um programa cliente de interface, um ambiente de desenvolvimento (IDE) e um monitor de processos.

A grande mudança foi de arquitetura. No Siga Advanced, as regras de negócio rodavam no computador de cada usuário. No Protheus, elas passaram a rodar num **servidor de aplicação**, que compila e executa os programas em ADVPL; o computador do usuário só desenha as telas.

[[interativo protheus-arquitetura]]

> **Uma única base para muitos clientes.** Como os programas compilados ficam num repositório no servidor, a TOTVS pode distribuir atualizações das rotinas padrão sem mexer nas personalizações de cada cliente, que ficam em objetos separados.

## Personalizar sem alterar o padrão

Duas ferramentas explicam por que o Protheus pôde ser adaptado a empresas de segmentos e portes diferentes:

- **Dicionário de dados.** Tabelas, campos, validações e menus são descritos em metadados que o cliente pode ampliar, por exemplo criando um campo novo num cadastro, sem programar.
- **Pontos de entrada.** Em pontos previstos das rotinas padrão, o sistema verifica se o cliente escreveu uma função com um nome combinado e, se ela existir, a executa. O exemplo abaixo vem da documentação oficial de um ponto de entrada da rotina de documentos de entrada:

```advpl Ponto de entrada MT103TPC (exemplo do TDN)
User Function MT103TPC()
Local cTes := PARAMIXB[1]
// Tratamentos do cliente
Return cTes
```

A rotina padrão passa um parâmetro (`PARAMIXB`), a função do cliente devolve um valor e o processamento segue. Assim, a regra particular de uma empresa convive com as atualizações do produto.

## Versões e evolução

Do AP5 ao Protheus 11, segundo Wittwer, o produto ganhou novos módulos, funcionalidades e extensões da linguagem, até o **framework MVC** para ADVPL. A versão 12 teve lançamento interno em setembro de 2014, com 42 clientes voluntários no piloto, e passou a ser entregue em *releases* incrementais semestrais, segundo apresentação técnica da TOTVS.

Duas atualizações mostram como o produto acompanha leis e tecnologias:

- A partir do release 12.1.27, de fevereiro de 2020, a TOTVS começou a liberar pacotes de adequação à [LGPD](/evento/lgpd-lei-13-709), com controle de dados pessoais e sensíveis.
- Em novembro de 2020, a empresa anunciou uma nova interface com **front-end em Angular**, usando a biblioteca PO UI, e *back-end* REST que aceita APIs tradicionais em ADVPL e as novas em [TL++](/evento/tl-plus-plus-tlpp-a-evolucao-do-advpl). É a mesma tecnologia de interface usada neste museu.

## Por que está no museu

O Protheus é um exemplo de software empresarial brasileiro que atravessou quatro décadas de mudanças de plataforma: do MS-DOS ao Windows, do cliente/servidor à web e à nuvem. Sua história mostra problemas centrais da engenharia de software, como manter milhões de linhas de código funcionando enquanto a tecnologia muda, permitir personalização sem perder a capacidade de atualizar e acompanhar uma legislação em movimento constante.

## Linha do tempo

:: 1983 | Fundação da Microsiga.
:: 1991 | Lançamento do Siga Advanced.
:: 1999 | Advanced Protheus 5 (AP5) e lançamento do ADVPL.
:: 2014 | Lançamento interno da versão 12, com piloto em 42 clientes.
:: 2020 | Pacotes de adequação à LGPD (release 12.1.27) e nova interface em Angular com PO UI.' WHERE slug = 'do-siga-advanced-ao-erp-protheus';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Protheus – do AP5 ao P11', 'Júlio Wittwer', 'Blog técnico', 2016, 'https://siga0984.wordpress.com/2016/06/17/protheus-do-ap5-ao-p11/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'do-siga-advanced-ao-erp-protheus' AND f.origem = 'texto' AND f.url = 'https://siga0984.wordpress.com/2016/06/17/protheus-do-ap5-ao-p11/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Acesso a dados – Drivers e RDDs no AdvPL', 'Júlio Wittwer', 'Blog técnico', 2015, 'https://siga0984.wordpress.com/2015/10/24/acesso-a-dados-drivers-e-rdds-no-advpl/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'do-siga-advanced-ao-erp-protheus' AND f.origem = 'texto' AND f.url = 'https://siga0984.wordpress.com/2015/10/24/acesso-a-dados-drivers-e-rdds-no-advpl/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Histórico e perfil', 'TOTVS Relações com Investidores', 'Página institucional', NULL, 'https://ri.totvs.com/a-companhia/historico-e-perfil/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'do-siga-advanced-ao-erp-protheus' AND f.origem = 'texto' AND f.url = 'https://ri.totvs.com/a-companhia/historico-e-perfil/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('AdvPL – Sobre', 'TOTVS Development Network (TDN)', 'Documentação técnica', 2023, 'https://tdn-homolog.totvs.com/display/tec/AdvPL%2B-%2BSobre', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'do-siga-advanced-ao-erp-protheus' AND f.origem = 'texto' AND f.url = 'https://tdn-homolog.totvs.com/display/tec/AdvPL%2B-%2BSobre' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Webinar Release 12.1.23: linha do tempo da Linha Protheus', 'TOTVS (TDN)', 'Apresentação técnica', 2019, 'https://tdn.totvs.com.br/download/attachments/374310999/Webinar_Release_12.1.23%20%281%29.pdf?api=v2', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'do-siga-advanced-ao-erp-protheus' AND f.origem = 'texto' AND f.url = 'https://tdn.totvs.com.br/download/attachments/374310999/Webinar_Release_12.1.23%20%281%29.pdf?api=v2' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Nova interface do Protheus com PO UI', 'TOTVS (TDN)', 'Documentação técnica', 2020, 'https://tdn.totvs.com/display/framework/Nova+interface+do+Protheus+com+PO+UI', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'do-siga-advanced-ao-erp-protheus' AND f.origem = 'texto' AND f.url = 'https://tdn.totvs.com/display/framework/Nova+interface+do+Protheus+com+PO+UI' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Adequação da Linha Protheus à LGPD', 'TOTVS (TDN)', 'Documentação técnica', 2020, 'https://tdn.totvs.com/x/9JYIHw', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'do-siga-advanced-ao-erp-protheus' AND f.origem = 'texto' AND f.url = 'https://tdn.totvs.com/x/9JYIHw' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Ponto de entrada MT103TPC', 'TOTVS (TDN)', 'Documentação técnica', NULL, 'https://tdn.totvs.com/x/Ndtc', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'do-siga-advanced-ao-erp-protheus' AND f.origem = 'texto' AND f.url = 'https://tdn.totvs.com/x/Ndtc' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('AdvPL – As vantagens de se manter uma linguagem proprietária', 'Ricardo Mansano, TOTVS Developers', 'Apresentação técnica', 2020, 'https://speakerdeck.com/totvsdevelopers/advpl-as-vantagens-de-se-manter-uma-linguagem-proprietaria', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'do-siga-advanced-ao-erp-protheus' AND f.origem = 'texto' AND f.url = 'https://speakerdeck.com/totvsdevelopers/advpl-as-vantagens-de-se-manter-uma-linguagem-proprietaria' GROUP BY e.id;

-- docker
UPDATE evento SET texto = '## "Funciona na minha máquina"

Um dos problemas mais antigos do desenvolvimento de software é o programa que funciona no computador de quem o escreveu e falha no servidor, porque a versão de uma biblioteca é diferente ou falta uma configuração. As **máquinas virtuais** resolviam parte disso, simulando um computador inteiro, com seu próprio sistema operacional, mas eram pesadas e lentas para iniciar.

[[imagem 1]]

O [kernel Linux](/evento/linux) já tinha recursos para isolar processos, como *namespaces* e *cgroups*, mas usá-los diretamente era complicado.

## A palestra de 2013

Em **março de 2013**, na conferência PyCon, nos Estados Unidos, **Solomon Hykes**, da empresa dotCloud, apresentou em uma palestra curta o **Docker**, uma ferramenta que tornava fácil empacotar uma aplicação com tudo de que ela precisa em um **contêiner** e executá-lo em qualquer máquina com Linux. O projeto foi publicado como código aberto pouco depois, e a dotCloud passou a se chamar Docker.

[[interativo container-vm]]

## Como funciona

- Uma **imagem** descreve o ambiente da aplicação, em camadas: o sistema base, as bibliotecas, o código. É gerada a partir de um arquivo de instruções, o Dockerfile.
- Um **contêiner** é uma imagem em execução, isolada das outras, mas **compartilhando o kernel** do sistema hospedeiro. Por isso inicia em segundos e ocupa muito menos recursos que uma máquina virtual.
- Imagens podem ser guardadas e distribuídas em **repositórios**, e a mesma imagem roda no notebook do desenvolvedor, no servidor de testes e na nuvem.

> **Contêiner não é máquina virtual.** A máquina virtual simula o hardware e carrega um sistema operacional completo. O contêiner isola apenas os processos e reaproveita o kernel do hospedeiro.

## Legado

O Docker popularizou os contêineres e mudou a forma de entregar software: ajudou a difundir as arquiteturas de microsserviços e as práticas de DevOps, e deu origem a orquestradores como o Kubernetes, que administram milhares de contêineres. O formato de imagem foi padronizado por uma iniciativa aberta, e hoje existem outras ferramentas compatíveis.

## Linha do tempo

:: 2008 | Recursos de isolamento do kernel Linux, como cgroups, chegam à versão principal.
:: 03/2013 | Solomon Hykes apresenta o Docker na PyCon.
:: 2013 | O Docker é aberto como código livre; a dotCloud vira Docker.
:: 2014 | O Google anuncia o Kubernetes, orquestrador de contêineres.' WHERE slug = 'docker';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('The future of Linux containers (PyCon US 2013)', 'Solomon Hykes, PyVideo', 'Palestra (registro em vídeo)', 2013, 'https://pyvideo.org/pycon-us-2013/the-future-of-linux-containers.html', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'docker' AND f.origem = 'texto' AND f.url = 'https://pyvideo.org/pycon-us-2013/the-future-of-linux-containers.html' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Docker', 'Changelog', 'Notícia', 2013, 'https://changelog.com/news/qjj', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'docker' AND f.origem = 'texto' AND f.url = 'https://changelog.com/news/qjj' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Docker (software)', 'Wikipedia', 'Enciclopédia', NULL, 'https://en.wikipedia.org/wiki/Docker_(software)', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'docker' AND f.origem = 'texto' AND f.url = 'https://en.wikipedia.org/wiki/Docker_(software)' GROUP BY e.id;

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

-- fundacao-da-abes
UPDATE evento SET texto = '## Quem falava pelo software?

Nos anos 1980, o debate público sobre informática no Brasil girava em torno do hardware: a [reserva de mercado](/evento/lei-7-232-politica-nacional-de-informatica) protegia os fabricantes nacionais de computadores, e as discussões tratavam de quem podia fabricar e importar máquinas. As empresas de software, que cresciam com os microcomputadores, não tinham uma representação própria.

## A fundação

Em **setembro de 1986**, **dezesseis empresários** assinaram em São Paulo a ata de fundação da **Associação Brasileira das Empresas de Software (ABES)**. Segundo a própria associação, o objetivo era abrir o mercado de software e serviços técnicos, para que o Brasil pudesse competir internacionalmente e reduzir seu atraso tecnológico.

[[interativo leis-software]]

## As primeiras batalhas

A atuação da ABES nos primeiros anos se concentrou em dois temas:

- **a lei do software**: em 1987 foi aprovada a [Lei nº 7.646](/evento/lei-7-646-lei-do-software-de-1987), a primeira a proteger programas de computador no país;
- **a pirataria**: em 1988 a associação lançou uma campanha educativa contra o uso de software ilegal, e em 1989 começaram ações judiciais contra empresas e uma campanha contra violações de direitos autorais.

Em 1990, a ABES e outros grupos participaram, junto ao CONIN, da revisão da política setorial, para atenuar os efeitos da reserva de mercado. Em 1998, a [Lei nº 9.609](/evento/lei-9-609-lei-do-software) substituiu a lei de 1987.

> **Por que a pirataria importava.** Programas são fáceis de copiar. Sem proteção legal e sem fiscalização, uma empresa de software dificilmente consegue cobrar pelo seu produto, e o mercado deixa de existir.

## Hoje

A ABES continua representando empresas do setor e publica, com a consultoria IDC, estudos periódicos sobre o mercado brasileiro de software e serviços. A [Microsiga](/evento/fundacao-da-microsiga-futura-totvs), fundada em 1983, é um exemplo das empresas de software que cresciam naquela década.

[[imagem 1]]

## Linha do tempo

:: 09/1986 | Dezesseis empresários fundam a ABES, em São Paulo.
:: 1987 | Aprovada a Lei nº 7.646.
:: 1988 | Campanha contra o uso de software ilegal.
:: 1989 | Primeiras ações judiciais contra a pirataria.
:: 1998 | A Lei nº 9.609 substitui a lei de 1987.' WHERE slug = 'fundacao-da-abes';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('História', 'ABES', 'Página institucional', NULL, 'https://abes.org.br/a-abes/historia', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'fundacao-da-abes' AND f.origem = 'texto' AND f.url = 'https://abes.org.br/a-abes/historia' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Pioneirismo, lutas e bastidores', 'ABES', 'Publicação institucional', NULL, 'https://abes.org.br/?p=105911', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'fundacao-da-abes' AND f.origem = 'texto' AND f.url = 'https://abes.org.br/?p=105911' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Folheto institucional da ABES', 'ABES', 'Publicação institucional', 2021, 'https://abes.org.br/wp-content/uploads/2021/03/ABES_FOLDER-INSTITUCIONAL_PORTUGUES_FINAL_MARCO_2021.pdf', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'fundacao-da-abes' AND f.origem = 'texto' AND f.url = 'https://abes.org.br/wp-content/uploads/2021/03/ABES_FOLDER-INSTITUCIONAL_PORTUGUES_FINAL_MARCO_2021.pdf' GROUP BY e.id;

-- fundacao-da-microsiga-futura-totvs
UPDATE evento SET texto = '## Software de gestão para quem não tinha mainframe

No começo dos anos 1980, os grandes sistemas de gestão rodavam em computadores caros, ao alcance de bancos, governos e grandes empresas. Quem não podia ter um computador próprio contratava **empresas de processamento de dados**, que recebiam os papéis do cliente, digitavam, processavam em suas máquinas e devolviam relatórios.

[[imagem 1]]

Com a chegada dos microcomputadores e minicomputadores fabricados no país, durante a [Política Nacional de Informática](/evento/lei-7-232-politica-nacional-de-informatica), pequenas e médias empresas passaram a poder informatizar contas, estoques e folhas de pagamento. Faltava software adequado, em português e preparado para as regras fiscais e trabalhistas brasileiras, que mudavam com frequência.

## SIGA, Microsiga e TOTVS: não confundir

A história da TOTVS costuma ser contada a partir de três nomes, que correspondem a momentos diferentes:

- **SIGA** (Sistemas Integrados de Gerência Automática) era o *bureau* de serviços de processamento de dados de **Ernesto Haberkorn**, a operação precursora da Microsiga. O nome veio de um sistema integrado de gestão que Haberkorn vinha programando na ESC, subsidiária da Siemens; quando a Siemens fechou a ESC no Brasil, em setembro de 1974, ele obteve autorização para usar o sistema e abriu o *bureau*. No relato publicado no blog da ERPFlex, empresa que ele fundou depois, Haberkorn data esse início em **19 de setembro de 1974**.
- **Microsiga Software S.A.** foi fundada em **1983** por **Laércio Cosentino** e Ernesto Haberkorn, segundo a página de relações com investidores da TOTVS, para oferecer software integrado de gestão a pequenas e médias empresas.
- **TOTVS S.A.** é o nome adotado em **2005**, quando, segundo a mesma página, a companhia alterou sua razão social.

> **1969 ou 1974?** O ano de 1969 aparece na Wikipédia, em textos de divulgação e numa reportagem do Startupi de 2013, sempre na voz de quem escreve, sem citar documento nem relato do fundador. O relato do próprio Haberkorn (ERPFlex), reportagens do Terra e do Diário do Comércio e um artigo acadêmico sobre multinacionais brasileiras de software dão 1974. O museu adota 1974 porque a data vem do fundador, com dia e circunstância. Não foi encontrado o registro de abertura da empresa, que resolveria a questão de forma definitiva.

[[interativo totvs-linhagem]]

> **O estagiário que virou sócio.** Cosentino começou como estagiário na SIGA aos 17 anos, segundo a Forbes. Em 1983, aos 23, já era diretor e propôs a Haberkorn criar uma empresa de software; a IstoÉ Dinheiro relata que ele convenceu o patrão a fundar a Microsiga.

## O produto: sistemas integrados de gestão

O tipo de produto que a empresa desenvolveu ficou conhecido como **ERP** (*Enterprise Resource Planning*, planejamento de recursos empresariais): um conjunto de módulos para as várias áreas de uma empresa que compartilham os mesmos dados.

[[interativo erp-modulos]]

> **Por que integrar?** Sem integração, a venda registrada no faturamento precisava ser digitada de novo no estoque e na contabilidade. Num ERP, o mesmo lançamento atualiza todas as áreas, o que reduz erros e retrabalho.

A linha de produtos da Microsiga evoluiu para o [Siga Advanced e depois para o Protheus](/evento/do-siga-advanced-ao-erp-protheus), e a empresa criou uma linguagem de programação própria, o [ADVPL](/evento/advpl-advanced-protheus-language), para manter e personalizar esses sistemas.

## Como a empresa cresceu

- **Franquias (1990).** A TOTVS registra o início de um sistema de franquias exclusivas para vender e implantar os sistemas. Em vez de abrir filiais em todo o país, a empresa formou uma rede de parceiros locais.
- **Exterior (1997).** A primeira filial fora do Brasil foi aberta na Argentina.
- **Investidor estrangeiro (1999).** O fundo Advent entrou no capital, no mesmo ano em que a empresa lançou o ADVPL.
- **México (2003).** A compra da Sipros iniciou a operação mexicana.

## De Microsiga a TOTVS

Em **2005** a companhia passou a se chamar **TOTVS S.A.** e comprou a **Logocenter**, outra empresa brasileira de software de gestão. A reportagem da Baguete daquele ano descreve a operação como uma fusão que formou a holding TOTVS, com as duas empresas seguindo operando de forma independente; a Wikipédia diz que a Microsiga simplesmente mudou de nome. As duas versões descrevem a mesma transição por ângulos diferentes: a mudança de razão social e a incorporação de uma concorrente.

A partir daí vieram a abertura de capital na bolsa de São Paulo e a compra da **RM Sistemas** (2006), a reorganização com a **Datasul** (2008), que reuniu grandes fornecedores nacionais de ERP, e a reorganização com a **Bematech** (2015). Em 2018, Cosentino deixou a presidência executiva para Dennis Herszkowicz e passou a presidir o conselho de administração.

## Por que está no museu

A trajetória da Microsiga mostra o outro lado da história do software brasileiro: além das universidades e das estatais, uma indústria privada de aplicativos de gestão, adaptada à legislação e ao mercado do país. A empresa nasceu durante a reserva de mercado, cresceu com a [Lei do Software de 1998](/evento/lei-9-609-lei-do-software), que deu segurança jurídica à venda de programas, e chegou ao século XXI disputando clientes com fornecedores estrangeiros. A [ABES](/evento/fundacao-da-abes), associação das empresas do setor, foi fundada três anos depois da Microsiga.

## Linha do tempo

:: 19/09/1974 | Ernesto Haberkorn abre o bureau de serviços SIGA, segundo o próprio relato (outras fontes dizem 1969).
:: 1983 | Laércio Cosentino e Ernesto Haberkorn fundam a Microsiga Software S.A.
:: 1986 | Fundação da ABES.
:: 1990 | Início do sistema de franquias exclusivas.
:: 1991 | Lançamento do Siga Advanced.
:: 1997 | Primeira filial no exterior, na Argentina.
:: 1999 | Entrada do fundo Advent e lançamento do ADVPL.
:: 2005 | A razão social muda para TOTVS S.A.; compra da Logocenter.
:: 2006 | Abertura de capital e compra da RM Sistemas.
:: 2008 | Reorganização societária com a Datasul.' WHERE slug = 'fundacao-da-microsiga-futura-totvs';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Histórico e perfil', 'TOTVS Relações com Investidores', 'Página institucional', NULL, 'https://ri.totvs.com/a-companhia/historico-e-perfil/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'fundacao-da-microsiga-futura-totvs' AND f.origem = 'texto' AND f.url = 'https://ri.totvs.com/a-companhia/historico-e-perfil/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Linha do tempo da companhia', 'TOTVS Relações com Investidores', 'Página institucional', NULL, 'https://ri.totvs.com/dev-timeline/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'fundacao-da-microsiga-futura-totvs' AND f.origem = 'texto' AND f.url = 'https://ri.totvs.com/dev-timeline/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('TOTVS', 'Wikipedia', 'Enciclopédia', NULL, 'https://en.wikipedia.org/wiki/TOTVS', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'fundacao-da-microsiga-futura-totvs' AND f.origem = 'texto' AND f.url = 'https://en.wikipedia.org/wiki/TOTVS' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Garoto do programa', 'IstoÉ Dinheiro', 'Reportagem', 2000, 'https://istoedinheiro.com.br/garoto-do-programa/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'fundacao-da-microsiga-futura-totvs' AND f.origem = 'texto' AND f.url = 'https://istoedinheiro.com.br/garoto-do-programa/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Microsiga e Logocenter confirmam fusão de R$ 380 milhões', 'Baguete', 'Reportagem', 2005, 'https://baguete.com.br/noticias/microsiga-e-logocenter-confirmam-fusao-de-r380-milhoes', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'fundacao-da-microsiga-futura-totvs' AND f.origem = 'texto' AND f.url = 'https://baguete.com.br/noticias/microsiga-e-logocenter-confirmam-fusao-de-r380-milhoes' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Como a TOTVS tem transformado o ambiente de trabalho', 'Forbes Brasil', 'Reportagem', 2016, 'https://forbes.com.br/negocios/2016/11/como-a-totvs-tem-transformado-o-ambiente-de-trabalho/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'fundacao-da-microsiga-futura-totvs' AND f.origem = 'texto' AND f.url = 'https://forbes.com.br/negocios/2016/11/como-a-totvs-tem-transformado-o-ambiente-de-trabalho/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Conselho de administração', 'TOTVS Relações com Investidores', 'Página institucional', NULL, 'https://ri.totvs.com/en/corporate-governance/board-of-directors', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'fundacao-da-microsiga-futura-totvs' AND f.origem = 'texto' AND f.url = 'https://ri.totvs.com/en/corporate-governance/board-of-directors' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Entrevista com Ernesto Haberkorn, fundador da SIGA', 'Startupi', 'Reportagem', 2013, 'https://startupi.com.br/?p=208158', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'fundacao-da-microsiga-futura-totvs' AND f.origem = 'texto' AND f.url = 'https://startupi.com.br/?p=208158' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Sistema Integrado: uma ideia que deu certo (relato de Ernesto Haberkorn)', 'ERPFlex', 'Depoimento', NULL, 'https://erpflex.com.br/sistema-integrado/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'fundacao-da-microsiga-futura-totvs' AND f.origem = 'texto' AND f.url = 'https://erpflex.com.br/sistema-integrado/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Empreendedorismo na área de software (palestra de Ernesto Haberkorn no ERP Summit)', 'ERPFlex', 'Reportagem', 2017, 'https://erpflex.com.br/empreendedorismo-na-area-de-software/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'fundacao-da-microsiga-futura-totvs' AND f.origem = 'texto' AND f.url = 'https://erpflex.com.br/empreendedorismo-na-area-de-software/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Do mainframe ao PC: a trajetória de Ernesto Haberkorn', 'Diário do Comércio', 'Reportagem', NULL, 'https://dcomercio.com.br/publicacao/s/do-mainframe-ao-pc-a-trajetoria-de-ernesto-haberkorn-', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'fundacao-da-microsiga-futura-totvs' AND f.origem = 'texto' AND f.url = 'https://dcomercio.com.br/publicacao/s/do-mainframe-ao-pc-a-trajetoria-de-ernesto-haberkorn-' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Pioneiro do software no país diz que segredo é compartilhar', 'Terra', 'Reportagem', NULL, 'https://www.terra.com.br/economia/meu-negocio/pioneiro-do-software-no-pais-diz-que-segredo-e-compartilhar,1e6283320f325410VgnVCM10000098cceb0aRCRD.html', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'fundacao-da-microsiga-futura-totvs' AND f.origem = 'texto' AND f.url = 'https://www.terra.com.br/economia/meu-negocio/pioneiro-do-software-no-pais-diz-que-segredo-e-compartilhar,1e6283320f325410VgnVCM10000098cceb0aRCRD.html' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Brazilian multinationals in information technology: software production and the offshoring of services', 'ProQuest', 'Artigo acadêmico', NULL, 'https://www.proquest.com/docview/921734404', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'fundacao-da-microsiga-futura-totvs' AND f.origem = 'texto' AND f.url = 'https://www.proquest.com/docview/921734404' GROUP BY e.id;

-- fundacao-da-sociedade-brasileira-de-computacao-sbc
UPDATE evento SET texto = '## Uma comunidade que se reunia em seminários

No início dos anos 1970, os professores dos poucos centros de computação do país começaram a se encontrar regularmente em dois eventos: o **SECOMU** (Seminário sobre Computação na Universidade), criado em 1971, de caráter mais político, voltado ao papel da computação nas universidades, e o **SEMISH** (Seminário Integrado de Software e Hardware), de 1974, de caráter técnico-científico. Era a época dos grandes computadores importados, da busca por autonomia tecnológica e das primeiras políticas públicas para a informática.

## 27 de julho de 1978

Desses encontros nasceu a **Sociedade Brasileira de Computação (SBC)**, criada em **27 de julho de 1978**, no Rio de Janeiro, durante o V Seminário Integrado de Software e Hardware, por iniciativa da comunidade acadêmica. A ata de constituição a define como sociedade civil sem fins lucrativos, com sede no Rio de Janeiro e diretoria eleita a cada dois anos.

[[imagem 1]]

A SBC funcionou durante duas décadas em uma casa dos fundos do antigo campus da Universidade do Brasil, na avenida Venceslau Brás, em Botafogo, ao lado da Praia Vermelha. No segundo semestre de 1998, a sede foi transferida para Porto Alegre.

> **Onde surgiu a ideia?** As memórias oficiais da SBC situam a fundação no seminário realizado no Rio de Janeiro. Um texto da PUCRS sobre a pós-graduação em computação afirma que a ideia de criar a sociedade surgiu em um SEMISH e SECOMU realizados em Porto Alegre. As duas versões podem descrever etapas diferentes do mesmo processo.

## O que a SBC faz

Desde a fundação, a SBC reúne professores, pesquisadores, estudantes e profissionais. Organiza congressos, como o próprio SEMISH, publica revistas e anais, mantém comissões especiais por área de pesquisa e participa dos debates sobre os currículos de computação e as políticas de ciência e tecnologia. Em 2022, contava com 27 comissões especiais e 25 secretarias regionais, representando todos os estados e o Distrito Federal.

## Contexto

A fundação coincide com a fase de maior ambição da política de informática brasileira, entre o [Patinho Feio](/evento/patinho-feio), a criação da Cobra e a futura [Lei 7.232](/evento/lei-7-232-politica-nacional-de-informatica). Vários dos pesquisadores citados neste museu, como os do [NCE/UFRJ](/evento/plurix-sistema-operacional-tipo-unix-do-nce-ufrj), participaram da construção da sociedade.

## Linha do tempo

:: 1971 | Primeiro SECOMU.
:: 1974 | Primeiro SEMISH.
:: 27/07/1978 | Fundação da SBC, no Rio de Janeiro.
:: 1998 | A sede é transferida para Porto Alegre.
:: 2008 | Painel "Memória de Presidentes" nos 30 anos da SBC.' WHERE slug = 'fundacao-da-sociedade-brasileira-de-computacao-sbc';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Memórias da Sociedade Brasileira de Computação 1978–2023', 'Roberto da Silva Bigonha et al. (org.), SBC', 'Livro institucional', 2024, 'https://books-sol.sbc.org.br/index.php/sbc/catalog/download/146/642/1124?inline=1', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'fundacao-da-sociedade-brasileira-de-computacao-sbc' AND f.origem = 'texto' AND f.url = 'https://books-sol.sbc.org.br/index.php/sbc/catalog/download/146/642/1124?inline=1' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Ata da Assembleia de constituição da SBC (1978)', 'Sociedade Brasileira de Computação', 'Documento original', 1978, 'https://www.sbc.org.br/wp-content/uploads/2024/07/Assembleia-Constitui-o-SBC_1978.pdf', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'fundacao-da-sociedade-brasileira-de-computacao-sbc' AND f.origem = 'texto' AND f.url = 'https://www.sbc.org.br/wp-content/uploads/2024/07/Assembleia-Constitui-o-SBC_1978.pdf' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Sociedade Brasileira de Computação: Gestão 1989-1991 (SECOMU 2008, SBC 30 anos)', 'Clesio Saraiva dos Santos', 'Artigo-depoimento', 2008, 'https://sol.sbc.org.br/index.php/secomu/article/view/31015', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'fundacao-da-sociedade-brasileira-de-computacao-sbc' AND f.origem = 'texto' AND f.url = 'https://sol.sbc.org.br/index.php/secomu/article/view/31015' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Apresentação da SBC ao CGI.br', 'Raimundo J. de A. Macêdo, SBC', 'Apresentação institucional', 2022, 'https://cgi.br/media/atas/pdf/20220722-apresentacao-SBC-2022.pdf', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'fundacao-da-sociedade-brasileira-de-computacao-sbc' AND f.origem = 'texto' AND f.url = 'https://cgi.br/media/atas/pdf/20220722-apresentacao-SBC-2022.pdf' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('A evolução da formação do profissional em computação na pós-graduação', 'PUCRS', 'Capítulo de livro', NULL, 'https://repositorio.pucrs.br/dspace/bitstream/10923/17596/2/A_evolucao_da_formacao_do_profissional_em_computacao_na_pos_graduacao.pdf', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'fundacao-da-sociedade-brasileira-de-computacao-sbc' AND f.origem = 'texto' AND f.url = 'https://repositorio.pucrs.br/dspace/bitstream/10923/17596/2/A_evolucao_da_formacao_do_profissional_em_computacao_na_pos_graduacao.pdf' GROUP BY e.id;

-- fundacao-do-nubank
UPDATE evento SET texto = '## Um banco sem agências

No início dos anos 2010, abrir uma conta ou conseguir um cartão de crédito no Brasil costumava envolver filas, papelada e tarifas altas. Ao mesmo tempo, o smartphone e as [lojas de aplicativos](/evento/app-store) tinham se espalhado, e a computação em nuvem barateava a infraestrutura de software. Abria-se espaço para instituições financeiras que operassem inteiramente pelo celular.

[[imagem 1]]

## A fundação

O **Nubank** foi fundado em **maio de 2013**, em São Paulo, por **David Vélez**, colombiano que relatava ter enfrentado dificuldades para abrir uma conta ao chegar ao Brasil, **Cristina Junqueira** e **Edward Wible**. O primeiro produto veio em **2014**: um **cartão de crédito sem anuidade**, de cor roxa, administrado por um **aplicativo**. A meta inicial era chegar a 1 milhão de clientes em cinco anos.

[[interativo banco-app]]

> **Uma empresa de software que é banco.** Sem agências, todo o relacionamento com o cliente passa pelo aplicativo: pedido do cartão, limite, faturas, atendimento. O banco depende de software para análise de crédito, prevenção de fraudes e operação, e se apresenta como empresa de tecnologia.

## Crescimento

A empresa ampliou a oferta para conta digital, empréstimos e investimentos e se expandiu para o México e a Colômbia. Em dezembro de 2021, abriu capital na Bolsa de Nova York. Em maio de 2024, chegou a **100 milhões de clientes**, 92 milhões deles no Brasil. Em 2026, ao completar 13 anos, informou ter cerca de **135 milhões de clientes**, 115 milhões no Brasil.

> **Números da empresa.** As quantidades de clientes são divulgadas pelo próprio Nubank e se referem a pessoas com ao menos um produto contratado. Valores de maio de 2024 e de maio de 2026.

## Contexto

O Nubank faz parte de uma onda de bancos digitais e *fintechs* que se beneficiou de mudanças no sistema financeiro brasileiro, como o [Pix](/evento/pix), lançado em 2020, e o [Open Finance](/evento/open-banking-e-open-finance-no-brasil), que permite ao cliente compartilhar seus dados entre instituições. A trajetória vem de longe: a automação bancária começou no país com computadores como o [IBM 1401 do Bradesco](/evento/bradesco-adota-o-ibm-1401), em 1962.

## Linha do tempo

:: 05/2013 | Fundação do Nubank, em São Paulo.
:: 2014 | Lançamento do cartão de crédito sem anuidade, gerido por aplicativo.
:: 12/2021 | Abertura de capital na Bolsa de Nova York.
:: 05/2024 | 100 milhões de clientes no Brasil, México e Colômbia.
:: 05/2026 | 135 milhões de clientes, segundo a empresa.' WHERE slug = 'fundacao-do-nubank';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Nubank', 'Tecnoblog', 'Artigo de referência', NULL, 'https://tecnoblog.net/sobre/nubank/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'fundacao-do-nubank' AND f.origem = 'texto' AND f.url = 'https://tecnoblog.net/sobre/nubank/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Nubank celebra marca de 100 milhões de clientes em 11 anos de operação', 'Tecnoblog', 'Reportagem', 2024, 'https://tecnoblog.net/noticias/nubank-celebra-marca-de-100-milhoes-de-clientes-em-11-anos-de-operacao/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'fundacao-do-nubank' AND f.origem = 'texto' AND f.url = 'https://tecnoblog.net/noticias/nubank-celebra-marca-de-100-milhoes-de-clientes-em-11-anos-de-operacao/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Nubank chega aos 13 anos como uma das instituições financeiras mais influentes do mundo', 'Nubank', 'Comunicado institucional', 2026, 'https://international.nubank.com.br/pt-br/companhia/nubank-chega-aos-13-anos-como-uma-das-instituicoes-financeiras-mais-influentes-do-mundo/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'fundacao-do-nubank' AND f.origem = 'texto' AND f.url = 'https://international.nubank.com.br/pt-br/companhia/nubank-chega-aos-13-anos-como-uma-das-instituicoes-financeiras-mais-influentes-do-mundo/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Nubank', 'Wikipedia', 'Enciclopédia', NULL, 'https://en.wikipedia.org/wiki/Nubank', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'fundacao-do-nubank' AND f.origem = 'texto' AND f.url = 'https://en.wikipedia.org/wiki/Nubank' GROUP BY e.id;

-- fusp-compilador-fortran-de-valdemar-setzer-na-usp
UPDATE evento SET texto = '## Uma tese de computação quando ainda não havia cursos de computação

Nos anos 1960, a computação no Brasil se aprendia na prática, dentro dos centros que abrigavam os poucos computadores das universidades. Na USP, esse lugar era o **Centro de Cálculo Numérico (CCN)**, criado em torno de um IBM 1620 comprado em 1962. Valdemar Setzer foi um dos dirigentes do centro entre 1964 e 1969.

Em 1967, Setzer defendeu na Escola Politécnica da USP a tese **"FUSP: um compilador para FORTRAN com programa-objeto codificado"**. O relato histórico escrito por professores que viveram aquele período afirma que ela foi **provavelmente a primeira tese de doutorado sobre um tema de computação no Brasil**. Os próprios autores usam o "provavelmente": não há levantamento que confirme isso de forma definitiva.

[[imagem 1]]

## O que faz um compilador

O [FORTRAN](/evento/fortran) permitia escrever fórmulas matemáticas quase como no papel. Para o computador executar o programa, um **compilador** precisa traduzir esse texto para as instruções da máquina, o chamado **programa-objeto**.

[[interativo compilacao]]

O título da tese indica a escolha de Setzer: em vez de gerar diretamente as instruções do processador, o FUSP produzia um programa-objeto **codificado**, uma representação intermediária que era então executada. A tese não está digitalizada nas fontes consultadas, por isso não é possível detalhar aqui o funcionamento interno do compilador.

> **O que se sabe com segurança.** O título, o ano (1967), o autor e a instituição. A afirmação de pioneirismo vem de um relato de colegas e é apresentada por eles com cautela.

[[imagem 2]]

## Contexto e legado

O FUSP faz parte de um conjunto de trabalhos que mostram como as universidades brasileiras passaram, em poucos anos, de usuárias de computadores importados a produtoras de software de sistema. Na mesma época, a USP processava por computador o [vestibular do CESCEM](/evento/cescem-vestibular-processado-por-computador-na-usp), e outros grupos criavam compiladores e montadores para suas máquinas, como o [COPPEFOR](/evento/coppefor-compilador-fortran-residente-da-coppe-ufrj), na COPPE/UFRJ, e o trabalho de [recursividade em FORTRAN](/evento/recursividade-em-fortran-na-puc-rio-ibm-7044), na PUC-Rio.

## Linha do tempo

:: 1957 | A IBM entrega o FORTRAN aos primeiros clientes, nos Estados Unidos.
:: 1962 | A USP compra seu primeiro computador, um IBM 1620.
:: 1967 | Setzer defende a tese sobre o compilador FUSP.
:: 1968 | O CCN passa a se chamar Centro de Computação Eletrônica, nome sugerido por Setzer.' WHERE slug = 'fusp-compilador-fortran-de-valdemar-setzer-na-usp';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('História do Centro de Cálculo Numérico (CCN) e suas Contribuições', 'Isu Fang; Paulo Feofiloff; Tomasz Kowaltowski; Cláudio L. Lucchesi; Valdemar W. Setzer; Siang Wun Song; Routo Terada', 'Relato histórico (IME-USP)', 2017, 'https://users.ime.usp.br/~song/ime/ccn-origem-comp.pdf', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'fusp-compilador-fortran-de-valdemar-setzer-na-usp' AND f.origem = 'texto' AND f.url = 'https://users.ime.usp.br/~song/ime/ccn-origem-comp.pdf' GROUP BY e.id;

-- gov-br-portal-unico-do-governo-federal
UPDATE evento SET texto = '## Um site para cada órgão

Até o fim dos anos 2010, o governo federal tinha centenas de sites, cada órgão com seu endereço, seu visual e, muitas vezes, seu próprio cadastro e senha. Para pedir um serviço, o cidadão precisava descobrir qual órgão era responsável e criar mais uma conta.

[[comparar 1 2]]

## O decreto de 2019

O **Decreto nº 9.756**, de **11 de abril de 2019**, instituiu o portal único **gov.br** e determinou a unificação dos canais digitais do governo federal. Serviços antes dispersos passaram a ser reunidos em um só endereço, com padrão visual comum. O [Serpro](/evento/serpro-e-os-primeiros-grandes-sistemas-nacionais-cpf-e-irpf) participou do lançamento e da operação da plataforma.

O elemento central é a **conta gov.br**, um acesso digital único, identificado pelo [CPF](/evento/serpro-e-os-primeiros-grandes-sistemas-nacionais-cpf-e-irpf), que vale para os serviços federais e para muitos serviços de estados e municípios.

[[interativo gov-br-login]]

> **Níveis de confiança.** Nem todo serviço exige a mesma segurança. A conta gov.br tem níveis, conhecidos como bronze, prata e ouro, conforme a forma de validação da identidade: dados cadastrais, banco credenciado ou biometria, por exemplo. Serviços mais sensíveis exigem níveis mais altos.

## Crescimento

Em 2021, o Serpro informou que a plataforma tinha chegado a 100 milhões de usuários. A conta passou a dar acesso a carteiras digitais de documentos, à assinatura eletrônica de documentos, a benefícios sociais e a declarações como a do Imposto de Renda. A Lei nº 14.534, de 2023, consolidou o CPF como número único de identificação do cidadão nos registros públicos.

## Por que importa

O gov.br é o ponto de chegada de uma longa linha de software público brasileiro: do CPF e do IRPF dos anos 1960 ao [Siafi](/evento/siafi-sistema-da-execucao-financeira-do-governo-federal), à [declaração pela internet](/evento/declaracao-do-irpf-pela-internet) e à [certificação digital](/evento/icp-brasil-infraestrutura-de-chaves-publicas). Ao concentrar a identidade digital, ele também aumenta a responsabilidade com a segurança e com a proteção dos dados, regulada pela [LGPD](/evento/lgpd-lei-13-709).

## Linha do tempo

:: 1968 | Criação do CPF.
:: 11/04/2019 | O Decreto nº 9.756 institui o portal único gov.br.
:: 2021 | A plataforma chega a 100 milhões de usuários, segundo o Serpro.
:: 2023 | Lei nº 14.534: CPF como número único de identificação.' WHERE slug = 'gov-br-portal-unico-do-governo-federal';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Decreto nº 9.756, de 11 de abril de 2019 (portal único gov.br)', 'Senado Federal', 'Decreto', 2019, 'https://legis.senado.leg.br/norma/30901792/publicacao/30905430', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'gov-br-portal-unico-do-governo-federal' AND f.origem = 'texto' AND f.url = 'https://legis.senado.leg.br/norma/30901792/publicacao/30905430' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Anuário: do balcão ao digital, gov.br muda serviços públicos', 'Consultor Jurídico', 'Reportagem', 2026, 'https://conjur.com.br/2026-abr-01/anuario-do-balcao-ao-digital-gov-br-muda-servicos-publicos/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'gov-br-portal-unico-do-governo-federal' AND f.origem = 'texto' AND f.url = 'https://conjur.com.br/2026-abr-01/anuario-do-balcao-ao-digital-gov-br-muda-servicos-publicos/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('gov.br chega a 100 milhões de usuários', 'Serpro', 'Notícia institucional', 2021, 'https://serpro.gov.br/menu/noticias/noticias-2021/gov-br-100-milhoes', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'gov-br-portal-unico-do-governo-federal' AND f.origem = 'texto' AND f.url = 'https://serpro.gov.br/menu/noticias/noticias-2021/gov-br-100-milhoes' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Como o CPF virou a chave de acesso aos serviços públicos digitais', 'Serpro', 'Notícia institucional', 2026, 'https://serpro.gov.br/menu/noticias/noticias-2026/cpf-servico-ao-cidadao', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'gov-br-portal-unico-do-governo-federal' AND f.origem = 'texto' AND f.url = 'https://serpro.gov.br/menu/noticias/noticias-2026/cpf-servico-ao-cidadao' GROUP BY e.id;

-- icp-brasil-infraestrutura-de-chaves-publicas
UPDATE evento SET texto = '## Como confiar em um documento digital?

Um documento em papel tem assinatura, carimbo e reconhecimento de firma. Um arquivo digital pode ser copiado e alterado sem deixar marcas. No fim dos anos 1990, com contratos, declarações e transações migrando para a internet, era preciso uma forma de garantir **quem** assinou um documento eletrônico e de que ele **não foi modificado** depois, com valor perante a lei.

## A medida provisória de 2001

A **Medida Provisória nº 2.200**, de **28 de junho de 2001**, instituiu a **Infraestrutura de Chaves Públicas Brasileira (ICP-Brasil)**, para garantir a autenticidade, a integridade e a validade jurídica de documentos eletrônicos e a realização de transações eletrônicas seguras. Ela foi reeditada e consolidada como **MP nº 2.200-2**, de **24 de agosto de 2001**, que continua em vigor.

A MP criou uma estrutura hierárquica de confiança:

- no topo, a **Autoridade Certificadora Raiz**, papel exercido pelo Instituto Nacional de Tecnologia da Informação (ITI);
- abaixo dela, **autoridades certificadoras** credenciadas, que emitem certificados digitais;
- **autoridades de registro**, que conferem presencialmente ou por meios autorizados a identidade de quem pede um certificado.

[[interativo cadeia-certificados]]

> **Chave pública, chave privada.** A assinatura digital usa criptografia assimétrica: o titular assina com uma chave privada, que só ele tem, e qualquer pessoa confere a assinatura com a chave pública correspondente, publicada no certificado. A ICP-Brasil garante que aquela chave pública pertence mesmo àquela pessoa ou empresa.

## Validade jurídica

O ponto central da MP é jurídico: documentos assinados com certificados da ICP-Brasil têm presunção de veracidade em relação aos signatários, como os assinados à mão. Em 2001, o [Serpro](/evento/serpro-e-os-primeiros-grandes-sistemas-nacionais-cpf-e-irpf) foi credenciado pelo ITI como autoridade certificadora.

## Onde está hoje

Certificados da ICP-Brasil são usados na nota fiscal eletrônica, no processo judicial eletrônico, na escrituração contábil e fiscal das empresas e em sistemas como o [Sistema de Pagamentos Brasileiro](/evento/sistema-de-pagamentos-brasileiro-e-o-str). Para os cidadãos, formas mais simples de assinatura passaram a ser oferecidas pelo [gov.br](/evento/gov-br-portal-unico-do-governo-federal).

## Linha do tempo

:: 28/06/2001 | MP nº 2.200 institui a ICP-Brasil.
:: 24/08/2001 | Reedição como MP nº 2.200-2.
:: 2001 | O Serpro é credenciado como autoridade certificadora.' WHERE slug = 'icp-brasil-infraestrutura-de-chaves-publicas';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Medida Provisória nº 2.200, de 28 de junho de 2001', 'Presidência da República', 'Medida provisória', 2001, 'https://www.planalto.gov.br/ccivil_03/mpv/antigas_2001/2200.htm', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'icp-brasil-infraestrutura-de-chaves-publicas' AND f.origem = 'texto' AND f.url = 'https://www.planalto.gov.br/ccivil_03/mpv/antigas_2001/2200.htm' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Medida Provisória nº 2.200-2, de 24 de agosto de 2001', 'Câmara dos Deputados', 'Medida provisória', 2001, 'https://www2.camara.leg.br/legin/fed/medpro/2001/medidaprovisoria-2200-2-24-agosto-2001-391394-normaatualizada-pe.html', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'icp-brasil-infraestrutura-de-chaves-publicas' AND f.origem = 'texto' AND f.url = 'https://www2.camara.leg.br/legin/fed/medpro/2001/medidaprovisoria-2200-2-24-agosto-2001-391394-normaatualizada-pe.html' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Seis décadas de muita inovação e muitas realizações', 'Serpro, Revista Tema 239', 'Publicação institucional', 2025, 'https://serpro.gov.br/menu/noticias/noticias-2025/seis-decadas-de-muita-inovacao-e-muitas-realizacoes', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'icp-brasil-infraestrutura-de-chaves-publicas' AND f.origem = 'texto' AND f.url = 'https://serpro.gov.br/menu/noticias/noticias-2025/seis-decadas-de-muita-inovacao-e-muitas-realizacoes' GROUP BY e.id;

-- inicio-da-internet-comercial-no-brasil
UPDATE evento SET texto = '## Uma rede só para universidades

Até meados dos anos 1990, a internet no Brasil era uma rede acadêmica. A [conexão de 1991](/evento/primeira-conexao-do-brasil-a-internet), pela FAPESP, e a Rede Nacional de Pesquisas (RNP) atendiam universidades e institutos de pesquisa. Empresas e pessoas comuns não tinham como contratar acesso.

[[imagem 1]]

## Quem venderia o acesso?

A dúvida, em 1994 e 1995, era se a internet seria um serviço de telecomunicações, monopólio da estatal **Embratel**, ou um serviço aberto à concorrência. A decisão do governo foi separar as camadas:

- a Embratel e as operadoras ofereciam a **conexão por atacado**, a infraestrutura de longa distância;
- **provedores de acesso** privados compravam essa conexão e a revendiam;
- os **usuários finais** contratavam os provedores e se conectavam, em geral por linha telefônica discada.

[[interativo cadeia-acesso]]

Com isso, a internet acadêmica e a comercial passaram a seguir caminhos separados. Entre 1995 e 1998, a própria RNP transportou tráfego comercial no seu backbone, como alternativa à Embratel.

> **1994 ou 1995?** As fontes divergem sobre a data de início. Algumas citam o serviço oferecido pela Embratel em 1994; a RNP e o Senado situam o começo da era comercial em 1995, ano em que foi criado o [Comitê Gestor da Internet no Brasil](/evento/criacao-do-comite-gestor-da-internet-no-brasil-cgi-br) e em que o acesso discado se abriu ao público em geral.

## O começo de uma indústria

A abertura deu origem a provedores, portais e lojas virtuais. Em 1995 surgiram o buscador [Cadê?](/evento/cade-buscador-brasileiro) e a livraria virtual [Booknet](/evento/booknet-primeira-loja-virtual-brasileira); em 1996 foram lançados o [UOL e o BOL](/evento/lancamento-do-uol-e-do-bol). Em 1998, a privatização do sistema Telebrás encerrou o monopólio da telefonia, e o acesso em banda larga começou a se espalhar no fim da década.

## Linha do tempo

:: 1994 | A Embratel oferece acesso comercial à internet.
:: 1995 | O governo define o modelo de provedores privados e cria o CGI.br.
:: 1995–1998 | A RNP também transporta tráfego comercial.
:: 06/1998 | Privatização do sistema Telebrás.
:: 11/1999 | Lançamento do Speedy, serviço de banda larga ADSL da Telefônica.' WHERE slug = 'inicio-da-internet-comercial-no-brasil';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Ibase e RNP, pai e mãe da rede verde-e-amarela', 'Senado Federal', 'Notícia', NULL, 'https://www2.senado.leg.br/jspui/bitstream/id/390130/1/noticia.htm', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'inicio-da-internet-comercial-no-brasil' AND f.origem = 'texto' AND f.url = 'https://www2.senado.leg.br/jspui/bitstream/id/390130/1/noticia.htm' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('History behind the 20 years of commercial internet in Brazil', 'RNP', 'Notícia institucional', 2015, 'https://rnp.br/en/news/history-behind-20-years-commercial-internet-brazil', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'inicio-da-internet-comercial-no-brasil' AND f.origem = 'texto' AND f.url = 'https://rnp.br/en/news/history-behind-20-years-commercial-internet-brazil' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Os 25 momentos mais marcantes da internet brasileira', 'Fast Company Brasil', 'Reportagem', NULL, 'https://fastcompanybrasil.com/tech/os-25-momentos-mais-marcantes-da-internet-brasileira/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'inicio-da-internet-comercial-no-brasil' AND f.origem = 'texto' AND f.url = 'https://fastcompanybrasil.com/tech/os-25-momentos-mais-marcantes-da-internet-brasileira/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Primórdios da rede', 'Revista Pesquisa FAPESP', 'Reportagem', NULL, 'https://revistapesquisa.fapesp.br/primórdios-da-rede_/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'inicio-da-internet-comercial-no-brasil' AND f.origem = 'texto' AND f.url = 'https://revistapesquisa.fapesp.br/primórdios-da-rede_/' GROUP BY e.id;

-- java
UPDATE evento SET texto = '## Contexto: um projeto que não era para a Web

Em junho de 1991, James Gosling, Mike Sheridan e Patrick Naughton, da Sun Microsystems, começaram o **Green Project**, um esforço para criar software para uma nova geração de aparelhos eletrônicos. A linguagem que nasceu ali se chamou primeiro **Oak**, por causa de um carvalho em frente à sala de Gosling, depois **Green** e, por fim, **Java**, nome do café originário da ilha indonésia de Java.

[[imagem 1]]

## A virada: a Web

Quando a [World Wide Web](/evento/world-wide-web) começou a se espalhar, a Sun percebeu que uma linguagem capaz de rodar em qualquer computador era exatamente o que a internet precisava. O Java foi apresentado em 23 de maio de 1995, e o **JDK 1.0** saiu em janeiro de 1996, com a promessa resumida no lema *"write once, run anywhere"* (escreva uma vez, rode em qualquer lugar). Os principais navegadores logo passaram a executar **applets**, pequenos programas Java embutidos em páginas, e a linguagem ganhou popularidade rapidamente.

## Como o Java cumpre a promessa: a máquina virtual

O segredo é uma camada intermediária. O código Java não é traduzido diretamente para as instruções de um processador específico, mas para **bytecode**, um formato neutro. Quem executa esse bytecode é a **Java Virtual Machine (JVM)**, que existe para cada sistema operacional. O mesmo arquivo compilado roda em Windows, Linux ou macOS, desde que haja uma JVM.

[[interativo jvm]]

## Como é programar em Java

O Java foi pensado para ser familiar a quem já conhecia [C](/evento/linguagem-c) e C++, mas mais seguro. É orientado a objetos, e a memória é liberada automaticamente por um **coletor de lixo** (*garbage collector*): o programador cria objetos, e a JVM recupera a memória quando eles deixam de ser usados. Este é o mesmo problema mostrado nos verbetes de [FORTRAN](/evento/fortran), [COBOL](/evento/cobol-codasyl) e C:

```java Soma de 1 a 100 em Java
public class Soma {
    public static void main(String[] args) {
        int soma = 0;
        for (int i = 1; i <= 100; i++) {
            soma += i;
        }
        System.out.println(soma);
    }
}
```

Repare na herança do C (o `for`, as chaves, o `+=`) e na estrutura típica do Java: até o programa mais simples fica dentro de uma classe.

## Evolução da plataforma

- **1998:** a versão J2SE 1.2, chamada de "Java 2", amplia muito a biblioteca padrão.
- **2004:** o Java 5 traz os *generics*, tipos parametrizados como `List<String>`.
- **2006 e 2007:** a Sun libera a JVM como software livre, sob a GPL, em novembro de 2006, e conclui a abertura do código central em maio de 2007, dando origem ao **OpenJDK**.
- **2010:** a Oracle conclui a compra da Sun em 27 de janeiro; James Gosling deixa a empresa em abril.
- **2014:** o Java 8 introduz as expressões lambda, aproximando a linguagem da programação funcional.
- **2018 em diante:** a partir do Java 10, lançado em março de 2018, sai uma nova versão a cada seis meses. Algumas recebem suporte de longo prazo (LTS), como o Java 11 (2018), 17 (2021), 21 (2023) e 25, lançado em 16 de setembro de 2025.

## Impacto

O Java se tornou uma das principais linguagens de sistemas corporativos: bancos, governos e grandes empresas adotaram a plataforma pela portabilidade, pela biblioteca extensa e pela estabilidade das versões. A ideia de uma máquina virtual que isola o programa do hardware influenciou outras plataformas, e o ecossistema da JVM passou a abrigar outras linguagens. O Java também foi a linguagem base dos aplicativos Android em seus primeiros anos.

> **Curiosidade.** O próprio backend deste museu, que entrega os verbetes que você está lendo, é escrito em Java, com o framework Spring Boot.

## Linha do tempo

:: 06/1991 | Começa o Green Project na Sun.
:: 23/05/1995 | Apresentação do Java.
:: 01/1996 | Lançamento do JDK 1.0.
:: 11/2006 | A JVM é liberada sob a GPL; nasce o caminho para o OpenJDK.
:: 27/01/2010 | A Oracle conclui a compra da Sun.
:: 03/2018 | Java 10 inaugura as versões semestrais.
:: 16/09/2025 | Lançamento do Java 25, versão LTS.' WHERE slug = 'java';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Java (programming language)', 'Wikipédia (en)', 'Enciclopédia', NULL, 'https://en.wikipedia.org/wiki/Java_(programming_language)', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'java' AND f.origem = 'texto' AND f.url = 'https://en.wikipedia.org/wiki/Java_(programming_language)' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('JDK Project: releases', 'OpenJDK', 'Documentação oficial', NULL, 'https://openjdk.org/projects/jdk/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'java' AND f.origem = 'texto' AND f.url = 'https://openjdk.org/projects/jdk/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('James Gosling, Fellow 2019', 'Computer History Museum', 'Página de museu', 2019, 'https://www.computerhistory.org/fellowawards/hall/james-gosling/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'java' AND f.origem = 'texto' AND f.url = 'https://www.computerhistory.org/fellowawards/hall/james-gosling/' GROUP BY e.id;

-- lancamento-do-chatgpt
UPDATE evento SET texto = '## Antes de tudo: o ChatGPT não é "a IA"

A inteligência artificial é um campo de pesquisa com mais de sete décadas, que inclui de programas de xadrez a sistemas de visão computacional. Os **modelos de linguagem** são uma parte desse campo: redes neurais treinadas com grandes volumes de texto para prever palavras. O **ChatGPT** é um **produto de software**, lançado pela empresa OpenAI, que coloca esses modelos numa interface de conversa. Distinguir as três coisas, o campo, a tecnologia e o produto, é essencial para entender esta história.

## Da arquitetura Transformer aos GPTs

A base técnica veio em 2017, com o artigo que apresentou a arquitetura [Transformer](/evento/transformer-attention-is-all-you-need). Ela permitia treinar modelos de linguagem muito maiores, processando o texto em paralelo.

[[imagem 1]]

A OpenAI aplicou a ideia numa série de modelos chamada **GPT** (*Generative Pre-trained Transformer*):

- **GPT-1** (junho de 2018), com 117 milhões de parâmetros;
- **GPT-2** (fevereiro de 2019), com 1,5 bilhão, inicialmente liberado só em versões menores, por receio de uso para gerar desinformação;
- **GPT-3** (junho de 2020), com 175 bilhões de parâmetros.

Cada modelo era mais capaz que o anterior, mas todos eram, em essência, máquinas de continuar textos, e não assistentes.

## Como um modelo de linguagem gera texto

O modelo não consulta um banco de respostas prontas. Ele divide o texto em pedaços chamados **tokens** e, a cada passo, calcula quais tokens têm mais probabilidade de vir em seguida. Escolhe um, acrescenta ao texto e repete o processo até completar a resposta. A demonstração abaixo mostra a ideia com números ilustrativos.

[[interativo fluxo-llm]]

## Do modelo ao assistente

O passo que transformou um gerador de texto num assistente foi o treinamento com **feedback humano**. Em janeiro de 2022, a OpenAI apresentou o **InstructGPT**, treinado para seguir instruções. O ChatGPT seguiu o mesmo caminho, num processo chamado RLHF (aprendizado por reforço com feedback humano):

- pessoas contratadas escreveram conversas de exemplo, fazendo os papéis de usuário e de assistente;
- depois, ordenaram respostas alternativas do modelo da melhor para a pior, o que gerou um **modelo de recompensa**;
- por fim, o modelo foi ajustado para produzir respostas que esse modelo de recompensa avaliasse melhor.

## 30 de novembro de 2022

Nessa data, a OpenAI lançou o ChatGPT como uma **prévia de pesquisa gratuita**. O modelo era ajustado a partir da série GPT-3.5, cujo treinamento havia terminado no início de 2022. O próprio anúncio listava limitações: o sistema às vezes dava "plausible-sounding but incorrect or nonsensical answers" (respostas que parecem plausíveis, mas são incorretas ou sem sentido), mudava a resposta conforme pequenas alterações na pergunta e costumava ser prolixo.

> **Uma limitação que continua importante.** Modelos de linguagem podem produzir informações falsas com aparência de verdade. Por isso, conteúdos gerados por IA precisam ser conferidos em fontes confiáveis, como as que este museu indica em cada verbete.

## De produto a plataforma

A resposta do público superou as expectativas da própria empresa. Em março de 2023, chegou o GPT-4, e o ChatGPT passou a ganhar novas capacidades e versões pagas. Segundo a OpenAI, o serviço tinha 500 milhões de usuários ativos por semana em março de 2025, 800 milhões em outubro de 2025 e 900 milhões no início de 2026. A empresa de pesquisa Sensor Tower estimou que o aplicativo passou de 1 bilhão de usuários ativos mensais em maio de 2026, mas essa é uma **estimativa de terceiros**, com metodologia diferente da usada pela OpenAI.

O ChatGPT também se tornou uma plataforma: empresas o integram aos seus sistemas, desenvolvedores constroem aplicações sobre os modelos, e concorrentes lançaram produtos semelhantes. No Brasil, surgiram modelos treinados para o português, como os da [Maritaca AI](/evento/maritalk-e-sabia-maritaca-ai) e a [Amazônia IA](/evento/amazonia-ia-widelabs).

## Impactos e debates

A chegada do ChatGPT levou a inteligência artificial generativa para escolas, empresas e governos em pouco tempo, e abriu debates que seguem em aberto: o uso em avaliações escolares, os efeitos sobre o trabalho, a autoria de textos, a privacidade de dados e a confiabilidade das respostas. No Brasil, essas discussões se somam às regras já existentes sobre dados pessoais, como a [LGPD](/evento/lgpd-lei-13-709).

## Linha do tempo

:: 2017 | Artigo apresenta a arquitetura Transformer.
:: 06/2018 | GPT-1.
:: 02/2019 | GPT-2, liberado em etapas.
:: 06/2020 | GPT-3, com 175 bilhões de parâmetros.
:: 01/2022 | InstructGPT, treinado com feedback humano.
:: 30/11/2022 | Lançamento do ChatGPT.
:: 03/2023 | GPT-4.' WHERE slug = 'lancamento-do-chatgpt';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Introducing ChatGPT', 'OpenAI', 'Anúncio oficial', 2022, 'https://openai.com/index/chatgpt/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'lancamento-do-chatgpt' AND f.origem = 'texto' AND f.url = 'https://openai.com/index/chatgpt/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('ChatGPT is everywhere. Here''s where it came from', 'MIT Technology Review', 'Reportagem', 2023, 'https://www.technologyreview.com/2023/02/08/1068068/chatgpt-is-everywhere-heres-where-it-came-from/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'lancamento-do-chatgpt' AND f.origem = 'texto' AND f.url = 'https://www.technologyreview.com/2023/02/08/1068068/chatgpt-is-everywhere-heres-where-it-came-from/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('A Scoping Review of ChatGPT Research in Accounting and Finance', 'arXiv', 'Artigo acadêmico', 2024, 'https://arxiv.org/abs/2412.05731', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'lancamento-do-chatgpt' AND f.origem = 'texto' AND f.url = 'https://arxiv.org/abs/2412.05731' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('ChatGPT chega a 800 milhões de usuários semanais', 'Olhar Digital', 'Reportagem', 2025, 'https://olhardigital.com.br/2025/10/06/pro/chatgpt-chega-a-800-milhoes-de-usuarios-semanais/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'lancamento-do-chatgpt' AND f.origem = 'texto' AND f.url = 'https://olhardigital.com.br/2025/10/06/pro/chatgpt-chega-a-800-milhoes-de-usuarios-semanais/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('ChatGPT chega a 900 milhões de usuários e ultrapassa 50 milhões de assinantes pagos', 'Hardware.com.br', 'Reportagem', 2026, 'https://www.hardware.com.br/?p=356600', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'lancamento-do-chatgpt' AND f.origem = 'texto' AND f.url = 'https://www.hardware.com.br/?p=356600' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('ChatGPT chega a um bilhão de usuários mensais em três anos, apontam dados', 'Olhar Digital', 'Reportagem', 2026, 'https://olhardigital.com.br/2026/06/02/inteligencia-artificial/chatgpt-chega-a-1-bilhao-de-usuarios-mensais-em-tres-anos-apontam-dados/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'lancamento-do-chatgpt' AND f.origem = 'texto' AND f.url = 'https://olhardigital.com.br/2026/06/02/inteligencia-artificial/chatgpt-chega-a-1-bilhao-de-usuarios-mensais-em-tres-anos-apontam-dados/' GROUP BY e.id;

-- lancamento-do-uol-e-do-bol
UPDATE evento SET texto = '## A era dos portais

Em meados dos anos 1990, entrar na internet era, para muita gente, entrar em um **portal**: uma página de abertura que reunia notícias, bate-papo, e-mail, busca e, muitas vezes, o próprio serviço de acesso discado. Para os grandes grupos de comunicação, a internet era ao mesmo tempo uma ameaça e uma oportunidade de levar seu conteúdo para um novo meio.

[[imagem 1]]

## Três dias em abril de 1996

No fim de **abril de 1996**, com apenas três dias de diferença, foram lançados dois portais brasileiros:

- o **BOL** (Brasil Online), braço da internet do **Grupo Abril**, editor de revistas;
- o **UOL** (Universo Online), criado pelos donos do jornal **Folha de S.Paulo**.

Os dois ofereciam notícias diárias, conteúdo de revistas, salas de bate-papo, e-mail e recursos multimídia.

[[interativo portal-1996]]

## Fusão

Em **setembro de 1996**, os dois projetos se uniram sob a marca **UOL**, que se tornou líder em serviços de acesso, enfrentando concorrentes como AOL, El Sitio e Terra. O BOL continuou existindo como serviço de e-mail. O UOL abriu capital, depois saiu da bolsa e diversificou seus negócios, como a compra da empresa de infraestrutura Diveo.

> **Conteúdo e acesso juntos.** Naquela época, o mesmo provedor muitas vezes vendia a conexão discada e oferecia o conteúdo. Com a banda larga e a busca na web, essa combinação perdeu força, e os portais passaram a disputar audiência com sites especializados e, depois, com as redes sociais.

## Por que importa

O lançamento do UOL e do BOL marca a entrada dos grandes grupos de mídia brasileiros na internet, um ano depois da abertura da [internet comercial](/evento/inicio-da-internet-comercial-no-brasil). As salas de bate-papo e o e-mail desses portais foram, para milhões de brasileiros, a primeira experiência com a rede.

## Linha do tempo

:: 1995 | Abertura da internet comercial no Brasil.
:: 04/1996 | Lançamentos do BOL e do UOL, com três dias de diferença.
:: 09/1996 | Fusão sob a marca UOL.
:: 1999 | Compras de portais, como Zip.Net e ZAZ, movimentam o mercado.' WHERE slug = 'lancamento-do-uol-e-do-bol';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Os 25 momentos mais marcantes da internet brasileira', 'Fast Company Brasil', 'Reportagem', NULL, 'https://fastcompanybrasil.com/tech/os-25-momentos-mais-marcantes-da-internet-brasileira/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'lancamento-do-uol-e-do-bol' AND f.origem = 'texto' AND f.url = 'https://fastcompanybrasil.com/tech/os-25-momentos-mais-marcantes-da-internet-brasileira/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Ibase e RNP, pai e mãe da rede verde-e-amarela', 'Senado Federal', 'Notícia', NULL, 'https://www2.senado.leg.br/jspui/bitstream/id/390130/1/noticia.htm', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'lancamento-do-uol-e-do-bol' AND f.origem = 'texto' AND f.url = 'https://www2.senado.leg.br/jspui/bitstream/id/390130/1/noticia.htm' GROUP BY e.id;

-- lei-7-232-politica-nacional-de-informatica
UPDATE evento SET texto = '## A informática como questão de Estado

Nos anos 1970, o governo brasileiro passou a tratar a informática como setor estratégico. Órgãos como a CAPRE e, depois, a Secretaria Especial de Informática (SEI) controlavam a importação de equipamentos para estimular a fabricação nacional de minicomputadores e microcomputadores, em um regime conhecido como **reserva de mercado**. Foi nesse ambiente que surgiram a Cobra e o [Cobra 530](/evento/sod-sistema-operacional-da-cobra-para-o-cobra-530). Em 1984, essas regras foram transformadas em lei.

[[imagem 1]]

## A lei

A **Lei nº 7.232**, de **29 de outubro de 1984**, assinada pelo presidente João Figueiredo, instituiu a **Política Nacional de Informática**. Seu objetivo, segundo o artigo 2º, era desenvolver a capacidade nacional em informática para o desenvolvimento social, cultural, político, tecnológico e econômico do país. Entre os princípios estavam a orientação e o estímulo do Estado ao setor, a proteção à produção nacional e a proteção da privacidade dos dados.

O artigo 3º definiu o que contava como atividade de informática, e o software aparecia ali, ao lado do hardware:

[[interativo atividades-informatica]]

A lei também criou o **Conselho Nacional de Informática e Automação (CONIN)**, deu base legal à SEI, previu um **Plano Nacional de Informática e Automação**, proposto a cada três anos e aprovado pelo Congresso, e um **Fundo Especial de Informática e Automação**. O controle de importações tinha prazo: oito anos a partir da publicação.

> **Proteção de dados em 1984.** Entre os princípios da lei já aparecia a proteção do sigilo dos dados armazenados e da privacidade. O tema voltaria, com outra escala, no [Marco Civil da Internet](/evento/marco-civil-da-internet-lei-12-965) e na [LGPD](/evento/lgpd-lei-13-709).

## Efeitos e controvérsias

A reserva de mercado formou empresas e equipes técnicas no país e motivou projetos de software de sistema como o [PLURIX](/evento/plurix-sistema-operacional-tipo-unix-do-nce-ufrj) e o [SOX](/evento/sox-sistema-operacional-da-cobra-compativel-com-unix). Ao mesmo tempo, encareceu equipamentos e atrasou o acesso a tecnologias estrangeiras, e as empresas de software reclamavam de que o debate se concentrava no hardware, um dos motivos da criação da [ABES](/evento/fundacao-da-abes). Parte dos artigos da lei foi revogada pela Lei nº 8.248, de 1991, que encerrou a reserva.

## Linha do tempo

:: 1984 | Lei nº 7.232 institui a Política Nacional de Informática.
:: 1986 | Fundação da ABES.
:: 1987 | Lei nº 7.646, a primeira Lei do Software.
:: 1991 | Lei nº 8.248 revoga as restrições da reserva de mercado.' WHERE slug = 'lei-7-232-politica-nacional-de-informatica';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Lei nº 7.232, de 29 de outubro de 1984 (Política Nacional de Informática)', 'Presidência da República', 'Lei', 1984, 'https://www.planalto.gov.br/ccivil_03/leis/l7232.htm', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'lei-7-232-politica-nacional-de-informatica' AND f.origem = 'texto' AND f.url = 'https://www.planalto.gov.br/ccivil_03/leis/l7232.htm' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Autonomia e Soberania Digital: a trajetória dos sistemas operacionais brasileiros no NCE/UFRJ e na Cobra Computadores', 'Gabriel P. Silva; Valéria M. Bastos; José Antonio S. Borges', 'Artigo acadêmico (WICS/CSBC 2026)', 2026, 'https://sol.sbc.org.br/index.php/wics/article/view/43201', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'lei-7-232-politica-nacional-de-informatica' AND f.origem = 'texto' AND f.url = 'https://sol.sbc.org.br/index.php/wics/article/view/43201' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Pioneirismo, lutas e bastidores', 'ABES', 'Publicação institucional', NULL, 'https://abes.org.br/?p=105911', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'lei-7-232-politica-nacional-de-informatica' AND f.origem = 'texto' AND f.url = 'https://abes.org.br/?p=105911' GROUP BY e.id;

-- lei-7-646-lei-do-software-de-1987
UPDATE evento SET texto = '## Como proteger algo que não se toca?

Nos anos 1980, discutia-se no mundo todo como proteger juridicamente os programas de computador. Seriam invenções, protegidas por patente, ou obras, protegidas por direito autoral? No Brasil, a questão se misturava com a [reserva de mercado](/evento/lei-7-232-politica-nacional-de-informatica): além de proteger os autores, o governo queria favorecer as empresas nacionais.

[[imagem 1]]

## A lei de 1987

A **Lei nº 7.646**, de **18 de dezembro de 1987**, assinada pelo presidente José Sarney, foi a primeira lei brasileira específica sobre software. Ela combinava duas lógicas.

A primeira era a do **direito autoral**:

- o software era protegido pela lei geral de direitos autorais, com adaptações (art. 2º);
- a proteção durava **25 anos** a partir do lançamento e não dependia de registro (art. 3º);
- cópias de segurança e citações para fins didáticos eram permitidas (art. 7º);
- copiar ilegalmente era crime, com pena de detenção de seis meses a dois anos (art. 35).

A segunda era a da **política industrial**:

- para ser vendido no país, todo programa precisava de **cadastramento** prévio na Secretaria Especial de Informática (arts. 8º e 9º);
- programas de empresas estrangeiras só podiam ser cadastrados se não houvesse um **"similar nacional"**, um programa brasileiro funcionalmente equivalente (art. 8º);
- só empresas nacionais podiam comercializar software estrangeiro, com contratos aprovados pelo governo e remuneração fixa por cópia (arts. 27 a 29).

[[interativo leis-software]]

> **O "similar nacional".** A regra tentava garantir espaço para os desenvolvedores brasileiros, mas era difícil de aplicar a software: decidir se dois programas eram "funcionalmente equivalentes" abria espaço para disputas e atrasos.

## Revogação

As regras de cadastramento e similaridade perderam sentido com o fim da reserva de mercado, no início dos anos 1990. A lei foi **revogada pela [Lei nº 9.609](/evento/lei-9-609-lei-do-software)**, de 1998, que manteve a lógica do direito autoral e abandonou a de política industrial. A [ABES](/evento/fundacao-da-abes), fundada no ano anterior, acompanhou a aprovação da lei e passou a combater a pirataria com base nela.

## Linha do tempo

:: 1984 | Lei nº 7.232, Política Nacional de Informática.
:: 1986 | Fundação da ABES.
:: 18/12/1987 | Lei nº 7.646, primeira Lei do Software.
:: 1991 | Lei nº 8.248 encerra a reserva de mercado.
:: 19/02/1998 | Lei nº 9.609 revoga a lei de 1987.' WHERE slug = 'lei-7-646-lei-do-software-de-1987';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Lei nº 7.646, de 18 de dezembro de 1987 (revogada)', 'Presidência da República', 'Lei', 1987, 'https://www.planalto.gov.br/ccivil_03/leis/l7646.htm', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'lei-7-646-lei-do-software-de-1987' AND f.origem = 'texto' AND f.url = 'https://www.planalto.gov.br/ccivil_03/leis/l7646.htm' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Pioneirismo, lutas e bastidores', 'ABES', 'Publicação institucional', NULL, 'https://abes.org.br/?p=105911', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'lei-7-646-lei-do-software-de-1987' AND f.origem = 'texto' AND f.url = 'https://abes.org.br/?p=105911' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('História', 'ABES', 'Página institucional', NULL, 'https://abes.org.br/a-abes/historia', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'lei-7-646-lei-do-software-de-1987' AND f.origem = 'texto' AND f.url = 'https://abes.org.br/a-abes/historia' GROUP BY e.id;

-- lei-9-609-lei-do-software
UPDATE evento SET texto = '## Uma lei para o mercado aberto

Nos anos 1990, o Brasil abriu o mercado de informática: a Lei nº 8.248, de 1991, encerrou a reserva de mercado. As regras da [Lei do Software de 1987](/evento/lei-7-646-lei-do-software-de-1987), com cadastramento obrigatório e exigência de "similar nacional", não faziam mais sentido. Ao mesmo tempo, acordos internacionais de propriedade intelectual pediam que os países protegessem os programas de computador como obras literárias.

[[imagem 1]]

## A lei de 1998

A **Lei nº 9.609**, de **19 de fevereiro de 1998**, sancionada no mesmo dia que a nova Lei de Direitos Autorais (Lei nº 9.610), trata da proteção da propriedade intelectual de programas de computador e de sua comercialização. Seus pontos centrais:

- o software é protegido pelo **regime de direito autoral**, o mesmo das obras literárias;
- a proteção dura **50 anos**, contados a partir de 1º de janeiro do ano seguinte à publicação ou à criação;
- o **registro é facultativo**, e hoje é feito no INPI, mas ajuda a provar a autoria;
- o programa criado por um empregado, no exercício das funções para que foi contratado, pertence ao **empregador**, salvo acordo em contrário;
- copiar ou vender cópias sem autorização é crime, com penas maiores quando há finalidade de lucro.

[[interativo leis-software]]

> **O que mudou em relação a 1987.** Saíram o cadastramento obrigatório e o "similar nacional". O prazo de proteção dobrou de 25 para 50 anos. Ficou a ideia central: programa de computador é obra protegida por direito autoral.

## Efeitos

A lei deu segurança jurídica para empresas venderem e licenciarem programas no país e serviu de base para as ações contra a pirataria, bandeira da [ABES](/evento/fundacao-da-abes) desde os anos 1980. É também a lei que permite, por meio de licenças, a distribuição de software livre, como o [Linux](/evento/linux) e as ferramentas do [Projeto GNU](/evento/projeto-gnu): a licença é justamente o instrumento pelo qual o autor define o que outros podem fazer com o programa.

## Linha do tempo

:: 1987 | Lei nº 7.646, a primeira Lei do Software.
:: 1991 | Lei nº 8.248 encerra a reserva de mercado.
:: 19/02/1998 | Leis nº 9.609 (software) e nº 9.610 (direitos autorais).' WHERE slug = 'lei-9-609-lei-do-software';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Lei nº 9.609, de 19 de fevereiro de 1998 (Lei do Software)', 'Presidência da República', 'Lei', 1998, 'https://www.planalto.gov.br/ccivil_03/leis/l9609.htm', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'lei-9-609-lei-do-software' AND f.origem = 'texto' AND f.url = 'https://www.planalto.gov.br/ccivil_03/leis/l9609.htm' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Lei nº 9.610, de 19 de fevereiro de 1998 (Lei de Direitos Autorais)', 'Presidência da República', 'Lei', 1998, 'https://www.planalto.gov.br/ccivil_03/leis/l9610.htm', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'lei-9-609-lei-do-software' AND f.origem = 'texto' AND f.url = 'https://www.planalto.gov.br/ccivil_03/leis/l9610.htm' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Programa de computador (registro)', 'Instituto Nacional da Propriedade Industrial (INPI)', 'Página oficial', NULL, 'https://www.gov.br/inpi/pt-br/servicos/programas-de-computador', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'lei-9-609-lei-do-software' AND f.origem = 'texto' AND f.url = 'https://www.gov.br/inpi/pt-br/servicos/programas-de-computador' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('História', 'ABES', 'Página institucional', NULL, 'https://abes.org.br/a-abes/historia', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'lei-9-609-lei-do-software' AND f.origem = 'texto' AND f.url = 'https://abes.org.br/a-abes/historia' GROUP BY e.id;

-- lgpd-lei-13-709
UPDATE evento SET texto = '## Dados como matéria-prima

Nos anos 2010, empresas e governos passaram a coletar e cruzar dados pessoais em escala inédita: cadastros, compras, localização, histórico de navegação. Esses dados movem serviços úteis, mas também podem ser vazados, vendidos ou usados para discriminar. A Europa aprovou em 2016 o seu regulamento geral de proteção de dados, o GDPR, e o Brasil, que já tinha regras dispersas e o [Marco Civil da Internet](/evento/marco-civil-da-internet-lei-12-965), discutia uma lei geral.

[[imagem 1]]

## A lei

A **Lei Geral de Proteção de Dados Pessoais (LGPD)**, Lei nº 13.709, foi sancionada em **14 de agosto de 2018**. Depois de adiamentos, entrou em vigor em **18 de setembro de 2020**, data fixada pela Lei nº 14.058, de 2020, e as sanções administrativas passaram a valer em **1º de agosto de 2021**. Ela se aplica a empresas e órgãos públicos que tratam dados de pessoas no Brasil, na internet ou fora dela.

Para tratar dados pessoais, é preciso ter uma **base legal**, como o consentimento do titular, o cumprimento de uma obrigação legal ou a execução de um contrato:

[[interativo lgpd-bases]]

A lei também garante **direitos ao titular**, como saber quais dados uma organização tem sobre ele, corrigi-los, pedir sua eliminação em certos casos e a portabilidade para outro fornecedor. Dados **sensíveis**, como os de saúde, origem racial ou religião, têm proteção reforçada. As multas podem chegar a 2% do faturamento da empresa no Brasil, limitadas a 50 milhões de reais por infração.

> **Software que respeita a lei.** A LGPD mudou a forma de projetar sistemas: registrar a base legal de cada tratamento, coletar só o necessário, proteger os dados por padrão e permitir que o titular exerça seus direitos passaram a ser requisitos de software.

## A autoridade nacional

A fiscalização cabe à **Autoridade Nacional de Proteção de Dados (ANPD)**, criada depois da sanção da lei e transformada em autarquia em 2022. Também em 2022, a proteção de dados pessoais foi incluída na Constituição como direito fundamental.

## Linha do tempo

:: 1984 | A Política Nacional de Informática já cita a proteção do sigilo dos dados.
:: 2014 | O Marco Civil da Internet traz regras sobre privacidade.
:: 14/08/2018 | Sanção da LGPD.
:: 18/09/2020 | A LGPD entra em vigor.
:: 01/08/2021 | Começam a valer as sanções administrativas.
:: 2022 | A proteção de dados entra na Constituição; a ANPD vira autarquia.' WHERE slug = 'lgpd-lei-13-709';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Lei nº 13.709, de 14 de agosto de 2018 (Lei Geral de Proteção de Dados Pessoais)', 'Presidência da República', 'Lei', 2018, 'https://www.planalto.gov.br/ccivil_03/_ato2015-2018/2018/lei/l13709.htm', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'lgpd-lei-13-709' AND f.origem = 'texto' AND f.url = 'https://www.planalto.gov.br/ccivil_03/_ato2015-2018/2018/lei/l13709.htm' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Lei Geral de Proteção de Dados entra em vigor', 'Agência Senado', 'Notícia', 2020, 'https://www12.senado.leg.br/noticias/materias/2020/09/18/lei-geral-de-protecao-de-dados-entra-em-vigor', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'lgpd-lei-13-709' AND f.origem = 'texto' AND f.url = 'https://www12.senado.leg.br/noticias/materias/2020/09/18/lei-geral-de-protecao-de-dados-entra-em-vigor' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Punições pelo uso indevido de dados pessoais começam a valer no domingo', 'Agência Senado', 'Notícia', 2021, 'https://www12.senado.leg.br/noticias/materias/2021/07/29/punicoes-pelo-uso-indevido-de-dados-pessoais-comecam-a-valer-no-domingo', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'lgpd-lei-13-709' AND f.origem = 'texto' AND f.url = 'https://www12.senado.leg.br/noticias/materias/2021/07/29/punicoes-pelo-uso-indevido-de-dados-pessoais-comecam-a-valer-no-domingo' GROUP BY e.id;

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

O C e a família de linguagens que ele inspirou, como C++ e [Java](/evento/java), estão entre as mais usadas da história. Sistemas operacionais, compiladores, bancos de dados e boa parte da infraestrutura de software foram escritos em C, e sua sintaxe, com chaves, ponto e vírgula e `for`, tornou-se familiar para várias gerações de programadores.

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

-- linux
UPDATE evento SET texto = '## Um estudante, um 386 e o MINIX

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
:: 2007 | Criação da Linux Foundation.' WHERE slug = 'linux';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('History of Linux', 'Wikipédia (en)', 'Enciclopédia', NULL, 'https://en.wikipedia.org/wiki/History_of_Linux', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'linux' AND f.origem = 'texto' AND f.url = 'https://en.wikipedia.org/wiki/History_of_Linux' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Linus Torvalds Gives GPL Credit for Linux''s Success (eWeek, 2016)', 'eWeek', 'Reportagem', 2016, 'https://www.eweek.com/enterprise-apps/linus-torvalds-gives-gpl-credit-for-linux-s-success/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'linux' AND f.origem = 'texto' AND f.url = 'https://www.eweek.com/enterprise-apps/linus-torvalds-gives-gpl-credit-for-linux-s-success/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('The GNU Project (Richard Stallman)', 'GNU Project', 'Texto do autor', NULL, 'https://www.gnu.org/gnu/thegnuproject.html', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'linux' AND f.origem = 'texto' AND f.url = 'https://www.gnu.org/gnu/thegnuproject.html' GROUP BY e.id;

-- manifesto-agil
UPDATE evento SET texto = '## Processos pesados, software atrasado

Desde a [conferência da OTAN de 1968](/evento/conferencia-da-otan-sobre-engenharia-de-software), a engenharia de software buscava formas de controlar projetos grandes. Nos anos 1980 e 1990, muitas empresas adotaram processos detalhados, com longas fases de especificação e documentação antes de qualquer programação. Para vários desenvolvedores, esses métodos tinham se tornado lentos demais para um mundo em que os requisitos mudavam durante o projeto.

[[imagem 1]]

Ao longo dos anos 1990 surgiram alternativas mais leves, como o Scrum, a Programação Extrema (XP), o DSDM, o Crystal e o desenvolvimento orientado a funcionalidades.

## Snowbird, fevereiro de 2001

De **11 a 13 de fevereiro de 2001**, dezessete desenvolvedores e consultores ligados a esses métodos se reuniram em uma estação de esqui em **Snowbird**, Utah, nos Estados Unidos. Entre eles estavam Kent Beck, Martin Fowler, Ken Schwaber, Jeff Sutherland, Ward Cunningham e Jim Highsmith. Eles não chegaram a um método único, mas concordaram em um conjunto de valores, publicado como **Manifesto para o Desenvolvimento Ágil de Software**, e depois em doze princípios.

Os valores comparam pares de coisas. O manifesto afirma que os itens à esquerda são mais valorizados, mas reconhece que os da direita também têm valor:

[[interativo valores-ageis]]

> **"Mais que", não "em vez de".** Uma leitura comum do manifesto é que ele rejeita documentação e planejamento. O texto diz outra coisa: que pessoas, software funcionando, colaboração e resposta a mudanças valem mais, sem dizer que o resto não vale.

## Depois do manifesto

O termo "ágil" se espalhou rapidamente. Scrum e XP se tornaram práticas comuns, com iterações curtas, entregas frequentes e equipes multidisciplinares, e influenciaram práticas posteriores como a integração e a entrega contínuas. O próprio sucesso trouxe críticas: certificações, pacotes de ferramentas e processos rígidos vendidos com o rótulo "ágil", que alguns signatários consideram contrários ao espírito original.

O manifesto é um ponto de chegada de uma discussão iniciada décadas antes: como produzir software com qualidade quando o problema muda enquanto ele está sendo resolvido.

## Linha do tempo

:: 1968 | Conferência da OTAN sobre engenharia de software.
:: Anos 1990 | Surgem Scrum, XP, DSDM e outros métodos leves.
:: 11–13/02/2001 | Reunião em Snowbird e redação do manifesto.
:: 2001 | Publicação dos doze princípios e criação da Agile Alliance.' WHERE slug = 'manifesto-agil';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('History: The Agile Manifesto', 'Jim Highsmith, agilemanifesto.org', 'Relato histórico', 2001, 'https://agilemanifesto.org/history.html', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'manifesto-agil' AND f.origem = 'texto' AND f.url = 'https://agilemanifesto.org/history.html' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Manifesto para o Desenvolvimento Ágil de Software', 'agilemanifesto.org', 'Documento original', 2001, 'https://agilemanifesto.org/iso/ptbr/manifesto.html', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'manifesto-agil' AND f.origem = 'texto' AND f.url = 'https://agilemanifesto.org/iso/ptbr/manifesto.html' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Writing The Agile Manifesto', 'Martin Fowler', 'Artigo', 2006, 'https://martinfowler.com/articles/agileStory.html', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'manifesto-agil' AND f.origem = 'texto' AND f.url = 'https://martinfowler.com/articles/agileStory.html' GROUP BY e.id;

-- marco-civil-da-internet-lei-12-965
UPDATE evento SET texto = '## Uma constituição para a internet

No fim dos anos 2000, o Brasil discutia projetos de lei que tratavam a internet principalmente pelo ângulo criminal. Em reação, governo, pesquisadores e organizações da sociedade civil propuseram começar pelo outro lado: definir primeiro os **direitos** de quem usa a rede. A principal inspiração foram os [princípios aprovados pelo CGI.br em 2009](/evento/criacao-do-comite-gestor-da-internet-no-brasil-cgi-br).

## Uma lei escrita em público

O texto foi construído em um processo aberto, com consultas públicas pela internet, nas quais qualquer pessoa podia comentar cada artigo. Depois, tramitou no Congresso entre 2011 e 2014. A **Lei nº 12.965** foi sancionada em **23 de abril de 2014**, durante o NETmundial, encontro internacional sobre governança da internet realizado em São Paulo, e entrou em vigor 60 dias depois de publicada.

[[imagem 1]]

## O que a lei garante

[[interativo marco-civil]]

Entre seus pontos centrais:

- **neutralidade da rede**: quem transmite os dados deve tratar de forma igual todos os pacotes, sem distinção por conteúdo, origem, destino ou aplicação (art. 9º);
- **privacidade**: inviolabilidade da intimidade e do sigilo das comunicações, e regras para a guarda de registros de conexão e de acesso a aplicações, que só podem ser entregues mediante ordem judicial;
- **liberdade de expressão**: em regra, um provedor de aplicações só pode ser responsabilizado por conteúdo de terceiros se descumprir uma ordem judicial para removê-lo (art. 19).

> **O artigo 19 no Supremo.** Em 26 de junho de 2025, o Supremo Tribunal Federal declarou o artigo 19 parcialmente inconstitucional, por 8 votos a 3. Para crimes e atos ilícitos em geral, as plataformas passaram a poder ser responsabilizadas a partir de notificação, sem ordem judicial prévia; para crimes contra a honra e serviços como mensagens privadas e e-mail, continua valendo a regra original. Em junho de 2026, a Corte concluiu o julgamento dos recursos e definiu que a nova interpretação vale para fatos posteriores à decisão de 2025, até que o Congresso atualize a lei.

[[imagem 2]]

## Legado

O Marco Civil se tornou referência internacional de legislação sobre direitos na internet. Ele já previa a proteção de dados pessoais, tema que ganhou lei própria quatro anos depois, com a [LGPD](/evento/lgpd-lei-13-709). A preocupação com a privacidade dos dados aparecia, em outra escala, até na [Política Nacional de Informática de 1984](/evento/lei-7-232-politica-nacional-de-informatica).

## Linha do tempo

:: 2009 | O CGI.br aprova os princípios para a governança e uso da internet.
:: 2009–2010 | Consultas públicas on-line sobre o texto.
:: 2011–2014 | Tramitação no Congresso.
:: 23/04/2014 | Sanção da Lei nº 12.965, durante o NETmundial.
:: 2018 | Aprovação da LGPD.
:: 26/06/2025 | O STF declara o artigo 19 parcialmente inconstitucional.
:: 06/2026 | O STF conclui o julgamento dos recursos sobre o tema.' WHERE slug = 'marco-civil-da-internet-lei-12-965';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Lei nº 12.965, de 23 de abril de 2014 (Marco Civil da Internet)', 'Presidência da República', 'Lei', 2014, 'https://www.planalto.gov.br/ccivil_03/_ato2011-2014/2014/lei/l12965.htm', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'marco-civil-da-internet-lei-12-965' AND f.origem = 'texto' AND f.url = 'https://www.planalto.gov.br/ccivil_03/_ato2011-2014/2014/lei/l12965.htm' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('O CGI.br e o Marco Civil da Internet', 'CGI.br', 'Publicação institucional', NULL, 'https://cg.org.br/media/docs/publicacoes/4/CGI-e-o-Marco-Civil.pdf', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'marco-civil-da-internet-lei-12-965' AND f.origem = 'texto' AND f.url = 'https://cg.org.br/media/docs/publicacoes/4/CGI-e-o-Marco-Civil.pdf' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Princípios para a governança e uso da internet (Resolução CGI.br/RES/2009/003/P)', 'CGI.br', 'Resolução', 2009, 'https://www.cgi.br/resolucoes/documento/2009/003', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'marco-civil-da-internet-lei-12-965' AND f.origem = 'texto' AND f.url = 'https://www.cgi.br/resolucoes/documento/2009/003' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('STF define parâmetros para responsabilização de plataformas por conteúdos de terceiros', 'Supremo Tribunal Federal', 'Notícia oficial', 2025, 'https://noticias.stf.jus.br/postsnoticias/stf-define-parametros-para-responsabilizacao-de-plataformas-por-conteudos-de-terceiros', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'marco-civil-da-internet-lei-12-965' AND f.origem = 'texto' AND f.url = 'https://noticias.stf.jus.br/postsnoticias/stf-define-parametros-para-responsabilizacao-de-plataformas-por-conteudos-de-terceiros' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('STF decide que redes devem ser responsabilizadas por conteúdos ilegais', 'Agência Brasil', 'Reportagem', 2025, 'https://agenciabrasil.ebc.com.br/justica/noticia/2025-06/stf-decide-que-redes-devem-ser-responsabilizadas-por-conteudos-ilegais', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'marco-civil-da-internet-lei-12-965' AND f.origem = 'texto' AND f.url = 'https://agenciabrasil.ebc.com.br/justica/noticia/2025-06/stf-decide-que-redes-devem-ser-responsabilizadas-por-conteudos-ilegais' GROUP BY e.id;

-- maritalk-e-sabia-maritaca-ai
UPDATE evento SET texto = '## Modelos que pensam em inglês

Os grandes modelos de linguagem que se popularizaram depois do [ChatGPT](/evento/lancamento-do-chatgpt) foram treinados com textos majoritariamente em inglês. Eles respondem em português, mas conhecem menos a cultura, as leis e o jeito de escrever do Brasil. Pesquisadores brasileiros passaram a defender modelos treinados com mais dados do país, mais úteis para tarefas locais, como reclamações de consumidores, declarações de imposto ou produtos bancários.

## A Maritaca AI

A **Maritaca AI** foi fundada em **2022** pelo engenheiro e cientista da computação **Rodrigo Nogueira**, com colegas do grupo de estudos em inteligência artificial da **Unicamp**, em Campinas. A empresa desenvolveu a família de modelos de linguagem **Sabiá**, voltados ao português brasileiro, e lançou em 2023 o **MariTalk**, um assistente de conversa apresentado na imprensa como um "ChatGPT brasileiro".

[[interativo llm-treinamento]]

> **"100% brasileiro"?** Segundo o Brazil Journal, os modelos Sabiá são proprietários e treinados em português, mas foram desenvolvidos a partir de um modelo-base de código aberto. Por isso, a própria reportagem evita chamá-los de inteiramente brasileiros: o que é nacional é o treinamento adicional e o foco no português.

## O gargalo da computação

Treinar modelos de linguagem exige enorme capacidade de processamento, concentrada em poucas empresas e países. Em 2024, Nogueira apontou dois obstáculos ao desenvolvimento de IA no Brasil: a falta de especialistas e, principalmente, a capacidade de computação, que chamou de "o grande gargalo". A empresa seguiu lançando novas versões, como o Sabiá-4 Thinking, voltado a tarefas de raciocínio.

[[imagem 1]]

## Contexto

A Maritaca faz parte de um movimento de modelos de linguagem brasileiros, ao lado da [Amazônia IA](/evento/amazonia-ia-widelabs). Todos se apoiam na arquitetura [Transformer](/evento/transformer-attention-is-all-you-need), de 2017. A discussão sobre soberania tecnológica que eles levantam lembra, em outro contexto, os debates da época da [Política Nacional de Informática](/evento/lei-7-232-politica-nacional-de-informatica).

## Linha do tempo

:: 2017 | Publicação da arquitetura Transformer.
:: 2022 | Fundação da Maritaca AI.
:: 11/2022 | Lançamento do ChatGPT.
:: 2023 | Lançamento do MariTalk.
:: 2024 | Debate sobre capacidade de computação para IA no Brasil.' WHERE slug = 'maritalk-e-sabia-maritaca-ai';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('IAs brasileiras começam a nascer; capacidade de computação é o grande gargalo', 'Brazil Journal', 'Reportagem', 2024, 'https://braziljournal.com/ias-brasileiras-comecam-a-nascer-capacidade-de-computacao-e-o-grande-gargalo', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'maritalk-e-sabia-maritaca-ai' AND f.origem = 'texto' AND f.url = 'https://braziljournal.com/ias-brasileiras-comecam-a-nascer-capacidade-de-computacao-e-o-grande-gargalo' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Mirando a OpenAI, pesquisadores da Unicamp desenvolvem ChatGPT e DALL-E brasileiros', 'SBT News', 'Reportagem', 2023, 'https://sbtnews.sbt.com.br/noticia/tecnologia/mirando-a-open-ai-pesquisadores-da-unicamp-desenvolvem-chat-gpt-e-dall-e-brasileiros', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'maritalk-e-sabia-maritaca-ai' AND f.origem = 'texto' AND f.url = 'https://sbtnews.sbt.com.br/noticia/tecnologia/mirando-a-open-ai-pesquisadores-da-unicamp-desenvolvem-chat-gpt-e-dall-e-brasileiros' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Maritaca AI lança Sabiá-4 Thinking, modelo de raciocínio brasileiro', 'Alura', 'Notícia', NULL, 'https://alura.com.br/noticias/maritaca-ai-lanca-sabia-4-thinking-modelo-raciocinio-brasileiro', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'maritalk-e-sabia-maritaca-ai' AND f.origem = 'texto' AND f.url = 'https://alura.com.br/noticias/maritaca-ai-lanca-sabia-4-thinking-modelo-raciocinio-brasileiro' GROUP BY e.id;

-- ms-dos-e-ibm-pc
UPDATE evento SET texto = '## A IBM entra no computador pessoal

No fim dos anos 1970, o computador pessoal já existia, com máquinas como o Apple II, mas a IBM, maior fabricante de computadores do mundo, ainda não estava nesse mercado. Para lançar um produto rapidamente, a empresa montou o **IBM PC** com peças disponíveis no mercado, como o processador Intel 8088, e comprou de terceiros o software básico. O modelo 5150 foi apresentado em **12 de agosto de 1981**.

[[imagem 1]]

## Um sistema comprado e licenciado

O sistema operacional veio da **Microsoft**. A empresa não tinha um sistema pronto: comprou da Seattle Computer Products o **86-DOS**, escrito por Tim Paterson, e o adaptou para o IBM PC. A IBM o vendeu como **PC DOS 1.0**, uma das três opções de sistema para a máquina. O ponto decisivo foi contratual: a Microsoft manteve o direito de licenciar o mesmo sistema, com o nome **MS-DOS**, para outros fabricantes.

## Como era usar o DOS

O DOS era um sistema de **linha de comando**: o usuário digitava comandos como `DIR`, para listar arquivos, ou `COPY`, para copiá-los, e o interpretador `COMMAND.COM` os executava. Era **monotarefa**, rodava um programa por vez e dava aos aplicativos acesso quase direto ao hardware. A primeira versão gravava disquetes de 160 KB; a versão 1.1 passou a usar os dois lados do disquete.

[[interativo camadas-so]]

## O padrão PC

Como o projeto do IBM PC usava peças comuns, outras empresas começaram a fabricar computadores compatíveis. Todos precisavam do mesmo sistema operacional, e a Microsoft o licenciava a todos. Com isso, o MS-DOS se tornou o padrão dos computadores pessoais nos anos 1980, e um enorme mercado de programas para PC se formou em torno dele: planilhas, editores de texto, jogos, bancos de dados. As primeiras versões do Windows funcionavam por cima do DOS.

> **Hardware aberto, software licenciado.** A lição do IBM PC marcou a indústria: quem controlou o padrão de software, e não o fabricante da máquina, ficou com a maior parte do valor.

## E no Brasil?

Na década de 1980, a reserva de mercado da [Política Nacional de Informática](/evento/lei-7-232-politica-nacional-de-informatica) restringia a importação de computadores. Fabricantes brasileiros produziram máquinas compatíveis com o IBM PC, e o DOS e seus programas circularam amplamente no país. A proteção desses programas foi um dos temas da [Lei do Software de 1987](/evento/lei-7-646-lei-do-software-de-1987).

## Linha do tempo

:: 1980 | Tim Paterson escreve o 86-DOS, na Seattle Computer Products.
:: 12/08/1981 | Lançamento do IBM PC 5150, com o PC DOS 1.0.
:: 1982 | DOS 1.1, com suporte a disquetes de dupla face.
:: Anos 1980 | Fabricantes de compatíveis licenciam o MS-DOS.
:: 2014 | A Microsoft publica o código-fonte de versões antigas do MS-DOS.' WHERE slug = 'ms-dos-e-ibm-pc';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('MS-DOS turns 30', 'The Register', 'Reportagem', 2011, 'https://theregister.com/2011/07/27/ms_dos_turns_30', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'ms-dos-e-ibm-pc' AND f.origem = 'texto' AND f.url = 'https://theregister.com/2011/07/27/ms_dos_turns_30' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('DOS 1.0 and 1.1', 'OS/2 Museum', 'Artigo de referência', NULL, 'https://www.os2museum.com/wp/dos/dos-1-0-and-1-1/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'ms-dos-e-ibm-pc' AND f.origem = 'texto' AND f.url = 'https://www.os2museum.com/wp/dos/dos-1-0-and-1-1/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('MS-DOS', 'Wikipedia', 'Enciclopédia', NULL, 'https://en.wikipedia.org/wiki/MS-DOS', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'ms-dos-e-ibm-pc' AND f.origem = 'texto' AND f.url = 'https://en.wikipedia.org/wiki/MS-DOS' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('IBM Personal Computer', 'Wikipedia', 'Enciclopédia', NULL, 'https://en.wikipedia.org/wiki/IBM_Personal_Computer', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'ms-dos-e-ibm-pc' AND f.origem = 'texto' AND f.url = 'https://en.wikipedia.org/wiki/IBM_Personal_Computer' GROUP BY e.id;

-- nap-montador-assembler-para-o-ibm-1130-puc-rio
UPDATE evento SET texto = '## O computador das universidades

Lançado pela IBM em fevereiro de 1965, o **IBM 1130** era o computador mais barato da empresa naquele momento. Cabia em uma mesa, tinha disco removível e vinha com um sistema operacional simples e um compilador FORTRAN. Por isso se espalhou por universidades do mundo todo, inclusive do Brasil: a PUC-Rio, a COPPE/UFRJ, o ITA e a USP de São Carlos, entre outras, tiveram o seu.

[[imagem 1]]

## O que faz um montador

Um **montador** (*assembler*) traduz a linguagem de montagem, em que cada linha corresponde a uma instrução da máquina escrita com abreviações, para os códigos numéricos que o processador executa. É a ferramenta mais próxima do hardware em um sistema de programação.

[[interativo compilacao]]

## A dissertação

Em dezembro de 1970, Frederico Guilherme de Carvalho apresentou na PUC-Rio a dissertação **"NAP: um montador de linguagem Assembler para o computador IBM 1130"**, orientada por Mario Aloysio Telles Ribeiro. Segundo o resumo do Departamento de Informática, o NAP tinha quatro objetivos:

- montar programas **mais rapidamente** que o montador original da IBM;
- oferecer recursos que **reduzissem o esforço de programação**, como literais e algumas macros predefinidas;
- ser **fácil de ampliar**, graças a um projeto modular em fases;
- servir de **linguagem intermediária** para novos compiladores do IBM 1130.

O resumo informa que o NAP montava os programas **cerca de 15% mais rápido** que o montador da IBM e que o código-fonte estava disponível para ser ligado a novos compiladores.

> **Competindo com o fabricante.** Escrever uma ferramenta mais rápida do que a fornecida pela própria IBM, para a mesma máquina, era uma demonstração do domínio técnico que os mestrados brasileiros já tinham no início dos anos 1970.

## No mesmo computador

O IBM 1130 foi o ponto de partida de vários outros trabalhos brasileiros de software de sistema, como o [COPPEFOR](/evento/coppefor-compilador-fortran-residente-da-coppe-ufrj) e o [compilador SNOBOL](/evento/compilador-snobol-para-o-ibm-1130-coppe-ufrj), na COPPE/UFRJ, e o [BASIC do ITA](/evento/basic-para-o-ibm-1130-ita).

## Linha do tempo

:: 02/1965 | A IBM lança o 1130.
:: 03/1968 | Começa o mestrado em Informática da PUC-Rio.
:: 12/1970 | Apresentação da dissertação sobre o montador NAP.' WHERE slug = 'nap-montador-assembler-para-o-ibm-1130-puc-rio';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Resumos de dissertações 1969–1973', 'Departamento de Informática da PUC-Rio', 'Documento institucional', NULL, 'https://bib-di.inf.puc-rio.br/ftp/pub/docs/theses/ABSTRACTS69-73', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'nap-montador-assembler-para-o-ibm-1130-puc-rio' AND f.origem = 'texto' AND f.url = 'https://bib-di.inf.puc-rio.br/ftp/pub/docs/theses/ABSTRACTS69-73' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('História do Departamento de Informática', 'Departamento de Informática da PUC-Rio', 'Página institucional', NULL, 'https://www.inf.puc-rio.br/en/?p=130', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'nap-montador-assembler-para-o-ibm-1130-puc-rio' AND f.origem = 'texto' AND f.url = 'https://www.inf.puc-rio.br/en/?p=130' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('IBM 1130', 'Wikipedia', 'Enciclopédia', NULL, 'https://en.wikipedia.org/wiki/IBM_1130', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'nap-montador-assembler-para-o-ibm-1130-puc-rio' AND f.origem = 'texto' AND f.url = 'https://en.wikipedia.org/wiki/IBM_1130' GROUP BY e.id;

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

-- open-banking-e-open-finance-no-brasil
UPDATE evento SET texto = '## De quem são os dados bancários?

Tradicionalmente, o histórico de um cliente, como movimentações, salário, pagamentos em dia, ficava preso ao banco onde ele tinha conta. Para conseguir uma oferta melhor em outra instituição, era preciso começar do zero. A ideia do **open banking** é inverter essa lógica: os dados pertencem ao cliente, que pode autorizar seu compartilhamento com outras instituições.

[[imagem 1]]

## As fases

O **Banco Central** iniciou a implementação do **Open Banking** em **1º de fevereiro de 2021**, em quatro fases:

- na primeira, as instituições publicaram, de forma padronizada, informações sobre si mesmas, como canais de atendimento, produtos e tarifas, ainda sem dados de clientes;
- nas fases seguintes, passou a ser possível compartilhar dados cadastrais e de transações dos clientes, com autorização, e iniciar pagamentos a partir de outras instituições;
- a quarta fase, em **15 de dezembro de 2021**, ampliou o escopo para outros serviços financeiros, como investimentos, seguros e previdência, marcando a migração para o **Open Finance**.

[[interativo open-finance]]

> **Consentimento é a chave.** Nenhum dado é compartilhado sem autorização do cliente, dada pelo aplicativo da instituição, com finalidade e prazo definidos, e que pode ser revogada a qualquer momento.

## Como funciona

Por trás do Open Finance há **APIs** padronizadas: interfaces de programação pelas quais os sistemas de uma instituição pedem e recebem dados de outra, de forma segura, depois do consentimento do cliente. É um exemplo de infraestrutura definida por regras e padrões técnicos comuns, como o [Pix](/evento/pix), também coordenado pelo Banco Central.

## Por que importa

O Open Finance faz parte de uma agenda do Banco Central para aumentar a concorrência no sistema financeiro e reduzir custos, que inclui o Pix e favoreceu o crescimento de bancos digitais como o [Nubank](/evento/fundacao-do-nubank). Ele também mostra a importância da proteção de dados prevista na [LGPD](/evento/lgpd-lei-13-709).

## Linha do tempo

:: 11/2020 | Lançamento do Pix.
:: 01/02/2021 | Começa a primeira fase do Open Banking.
:: 2021 | Fases de compartilhamento de dados de clientes e de iniciação de pagamentos.
:: 15/12/2021 | Quarta fase: início da migração para o Open Finance.' WHERE slug = 'open-banking-e-open-finance-no-brasil';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('BC lança 1ª fase do Open Banking e projeta funcionamento pleno até o fim do ano', 'IstoÉ', 'Reportagem', 2021, 'https://istoe.com.br/bc-lanca-1a-fase-do-open-banking-e-projeta-funcionamento-pleno-ate-o-fim-do-ano/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'open-banking-e-open-finance-no-brasil' AND f.origem = 'texto' AND f.url = 'https://istoe.com.br/bc-lanca-1a-fase-do-open-banking-e-projeta-funcionamento-pleno-ate-o-fim-do-ano/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Open banking: 1ª fase começa nesta segunda, sem compartilhamento de dados', 'Olhar Digital', 'Reportagem', 2021, 'https://olhardigital.com.br/2021/02/01/noticias/open-banking-1a-fase-comeca-nesta-segunda-sem-compartilhamento-de-dados/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'open-banking-e-open-finance-no-brasil' AND f.origem = 'texto' AND f.url = 'https://olhardigital.com.br/2021/02/01/noticias/open-banking-1a-fase-comeca-nesta-segunda-sem-compartilhamento-de-dados/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Começa hoje quarta fase do open banking', 'Agência Brasil', 'Reportagem', 2021, 'https://agenciabrasil.ebc.com.br/economia/noticia/2021-12/comeca-hoje-quarta-fase-do-open-banking', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'open-banking-e-open-finance-no-brasil' AND f.origem = 'texto' AND f.url = 'https://agenciabrasil.ebc.com.br/economia/noticia/2021-12/comeca-hoje-quarta-fase-do-open-banking' GROUP BY e.id;

-- patinho-feio
UPDATE evento SET texto = '## Uma turma de pós-graduação e um desafio

Em 1971, o norte-americano **Glen Langdon Jr.**, que havia trabalhado na IBM Brasil, propôs um desafio à primeira turma da disciplina **Arquitetura de Computadores** da pós-graduação em Engenharia Elétrica da Escola Politécnica da USP: projetar e construir um computador. Eram 18 alunos. Como quase nada era fabricado no país, eles tiveram de projetar o hardware, o software e as interfaces com os periféricos, e até montar uma oficina de circuitos impressos.

O trabalho aproveitava a experiência do **Laboratório de Sistemas Digitais (LSD)**, criado em 1968 para abrigar um IBM 1620 cedido pela própria USP, que os pesquisadores desmontaram e remontaram para entender seu funcionamento.

## O nome

A Unicamp tinha anunciado um convênio com a Marinha para construir um computador chamado **Cisne Branco**. O mestrando Paulo Wanderlei Patullo brincou que, na USP, estavam fazendo o **Patinho Feio**, que um dia viraria cisne. O apelido ficou.

[[imagem 1]]

## 24 de julho de 1972

O computador foi inaugurado em 24 de julho de 1972, com a presença do governador Laudo Natel, do reitor Miguel Reale e de um bispo, que abençoou a máquina. A demonstração não aconteceu como planejado: um fotógrafo pisou num cabo, desligou o computador, e foi preciso um bom tempo para religá-lo.

O Patinho Feio era um **minicomputador de 8 bits**, com cerca de 100 kg e 1 metro de altura, cerca de 450 circuitos integrados distribuídos em 45 placas e **memória de núcleos de ferrite** de 4.096 palavras de 8 bits. Era programado em linguagem de montagem.

[[interativo programa-armazenado]]

> **"Primeiro computador brasileiro".** O título se refere ao primeiro computador projetado e construído no país. Máquinas importadas, como o [Univac 120](/evento/univac-120-em-sao-paulo-1957) e o [B-205](/evento/b-205-na-puc-rio), funcionavam aqui desde os anos 1950. Sobre a Marinha, as fontes divergem: o governo federal associa o projeto à vontade da Marinha de substituir os computadores ingleses Ferranti de suas fragatas; a revista da FAPESP liga a encomenda da Marinha ao projeto seguinte, o G-10.

## O que veio depois

O Patinho Feio serviu de base para o **G-10**, construído pela Poli-USP com a PUC-Rio sob encomenda da Marinha, que por sua vez foi o protótipo do **MC 500**, o primeiro computador comercial lançado pela estatal Cobra, criada em 1974. Dessa linhagem saiu o [Cobra 530](/evento/sod-sistema-operacional-da-cobra-para-o-cobra-530). Ex-alunos fundaram a Scopus Tecnologia, em 1975, e outros foram trabalhar na Itautec.

O maior legado, segundo os próprios participantes, foi formar uma geração de professores que ensinava o que tinha construído, e não apenas o que tinha lido.

## Linha do tempo

:: 1968 | Criação do Laboratório de Sistemas Digitais da Poli-USP.
:: 1971 | Glen Langdon propõe o projeto à turma de Arquitetura de Computadores.
:: 24/07/1972 | Inauguração do Patinho Feio.
:: Anos 1970 | G-10, em parceria com a PUC-Rio e sob encomenda da Marinha.
:: 1974 | Criação da Cobra.
:: 2022 | A Poli-USP comemora os 50 anos do computador.' WHERE slug = 'patinho-feio';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('O legado do Patinho Feio', 'Domingos Zaparolli, Revista Pesquisa FAPESP, ed. 322', 'Reportagem', 2022, 'https://revistapesquisa.fapesp.br/o-legado-do-patinho-feio', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'patinho-feio' AND f.origem = 'texto' AND f.url = 'https://revistapesquisa.fapesp.br/o-legado-do-patinho-feio' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Patinho Feio completa 30 anos', 'Revista Pesquisa FAPESP', 'Reportagem', 2002, 'https://revistapesquisa.fapesp.br/patinho-feio-completa-30-anos', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'patinho-feio' AND f.origem = 'texto' AND f.url = 'https://revistapesquisa.fapesp.br/patinho-feio-completa-30-anos' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Poli-USP comemora os 50 anos do Patinho Feio, primeiro computador brasileiro', 'PCS, Escola Politécnica da USP', 'Notícia institucional', 2022, 'https://pcs.usp.br/blog/2022/09/26/poli-usp-comemora-os-50-anos-do-patinho-feio-primeiro-computador-brasileiro', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'patinho-feio' AND f.origem = 'texto' AND f.url = 'https://pcs.usp.br/blog/2022/09/26/poli-usp-comemora-os-50-anos-do-patinho-feio-primeiro-computador-brasileiro' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Fifty years ago, the first computer designed and built in Brazil was presented', 'Governo do Brasil (gov.br)', 'Notícia oficial', 2022, 'https://www.gov.br/en/government-of-brazil/latest-news/2022/fifty-years-ago-the-first-computer-designed-and-built-in-brazil-was-presented', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'patinho-feio' AND f.origem = 'texto' AND f.url = 'https://www.gov.br/en/government-of-brazil/latest-news/2022/fifty-years-ago-the-first-computer-designed-and-built-in-brazil-was-presented' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('O Patinho Feio como construção sociotécnica', 'Marcia de Oliveira Cardoso, ANPUH', 'Artigo acadêmico', 2003, 'https://anpuh.org.br/uploads/anais-simposios/pdf/2019-01/1548177543_5d2764576adba02b844ecacc36596a39.pdf', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'patinho-feio' AND f.origem = 'texto' AND f.url = 'https://anpuh.org.br/uploads/anais-simposios/pdf/2019-01/1548177543_5d2764576adba02b844ecacc36596a39.pdf' GROUP BY e.id;

-- pix
UPDATE evento SET texto = '## Antes do Pix

Até 2020, transferir dinheiro entre bancos no Brasil dependia de instrumentos como a TED e o DOC, com horários de funcionamento e tarifas, ou do boleto, que podia levar dias para ser compensado. A base técnica para movimentar dinheiro em tempo real entre instituições já existia desde 2002, quando o Banco Central pôs em funcionamento o [Sistema de Transferência de Reservas](/evento/sistema-de-pagamentos-brasileiro-e-o-str), mas ela atendia aos bancos, não diretamente às pessoas. Em 2018, o Banco Central já apresentava, no Relatório de Economia Bancária, o desenho de um sistema de pagamentos instantâneos para o país.

[[imagem 1]]

## Uma infraestrutura pública, não um aplicativo

O Pix não é um aplicativo nem um banco: é uma **infraestrutura** criada e operada pelo **Banco Central do Brasil**. As pessoas usam o Pix pelo aplicativo da sua própria instituição (banco, cooperativa ou instituição de pagamento), e todas essas instituições se conectam a dois sistemas centrais do Banco Central:

- o **DICT** (Diretório de Identificadores de Contas Transacionais), que guarda as **chaves Pix** e as associa às contas;
- o **SPI** (Sistema de Pagamentos Instantâneos), que **liquida** cada pagamento, transferindo o dinheiro entre as instituições.

Em junho de 2020, o Banco Central instituiu oficialmente o SPI e a **Conta Pagamentos Instantâneos (Conta PI)**, uma conta que cada participante direto mantém no próprio BC. O cadastro das chaves começou em 5 de outubro, o sistema entrou em operação restrita em 3 de novembro, e o **funcionamento pleno começou em 16 de novembro de 2020**.

## Como uma transação acontece

Para quem usa, o Pix leva poucos segundos. Por trás, várias etapas de software trocam mensagens entre a instituição de quem paga, o Banco Central e a instituição de quem recebe. Siga o caminho de um pagamento:

[[interativo fluxo-pix]]

Dois detalhes técnicos explicam a confiança no sistema. A liquidação é **bruta e em tempo real** (LBTR): cada pagamento é processado e liquidado individualmente, assim que chega, e não pode ser desfeito pelo sistema. E o SPI funciona **24 horas por dia, 7 dias por semana**, sem janelas de fechamento, numa arquitetura de alta disponibilidade com redundância completa, conectada às instituições pela Rede do Sistema Financeiro Nacional (RSFN).

> **Chave não é conta.** A chave Pix (CPF, CNPJ, e-mail, celular ou uma chave aleatória) é só um apelido. O DICT a traduz nos dados da conta, e por isso o pagador vê o nome do recebedor antes de confirmar.

## Os números de uma adoção rápida

Em 2025, o Pix registrou 79,8 bilhões de transações, que movimentaram R$ 35,36 trilhões. Em 2026, até outubro, já eram 76 bilhões de transações, 17,6% a mais que no mesmo período do ano anterior. Em 6 de novembro de 2026, o sistema bateu o recorde de **319,7 milhões de transações em um único dia**.

Segundo o governo federal, em outubro de 2026 o Pix tinha 154 milhões de usuários pessoas físicas, o equivalente a 89% da população adulta, e 14 milhões de pessoas jurídicas ativas. O Banco Central atribui ao Pix um papel central na inclusão financeira: a parcela de adultos com conta bancária chegou a 96,4%.

> **Atenção às fontes.** Os números do Pix mudam todos os meses e variam conforme o critério (usuários cadastrados ou ativos, por exemplo). Os valores acima são os divulgados em novembro de 2026; o Banco Central publica as estatísticas atualizadas mensalmente.

## Por que o Pix está num museu do software

O Pix mostra como o software se tornou infraestrutura de um país. Não há nele uma grande invenção de hardware: o que existe são sistemas, protocolos e regras que permitem a centenas de instituições diferentes trocar mensagens padronizadas com segurança, a qualquer hora. É também um caso brasileiro que chamou atenção internacional, e que se conecta a outras iniciativas do sistema financeiro, como o [Open Finance](/evento/open-banking-e-open-finance-no-brasil).

## Linha do tempo

:: 2002 | Entra em funcionamento o STR, liquidação em tempo real entre bancos.
:: 2018 | O Banco Central apresenta o desenho do sistema de pagamentos instantâneos.
:: 06/2020 | Instituídos o SPI e a Conta PI.
:: 05/10/2020 | Começa o cadastro das chaves Pix.
:: 16/11/2020 | Funcionamento pleno do Pix.
:: 06/11/2026 | Recorde de 319,7 milhões de transações em um dia.' WHERE slug = 'pix';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Princípios para Infraestruturas do Mercado Financeiro: SPI', 'Banco Central do Brasil', 'Documento oficial', NULL, 'https://www.bcb.gov.br/content/estabilidadefinanceira/sistemapagamentosinstantaneos_docs/principios_infraestruturas_mercado_financeiro.pdf', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'pix' AND f.origem = 'texto' AND f.url = 'https://www.bcb.gov.br/content/estabilidadefinanceira/sistemapagamentosinstantaneos_docs/principios_infraestruturas_mercado_financeiro.pdf' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Circular nº 3.985 (DICT, conta transacional e Conta PI)', 'Banco Central do Brasil', 'Norma', 2020, 'https://normativos.bcb.gov.br/Lists/Normativos/Attachments/50921/Circ_3985_v3_L.pdf', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'pix' AND f.origem = 'texto' AND f.url = 'https://normativos.bcb.gov.br/Lists/Normativos/Attachments/50921/Circ_3985_v3_L.pdf' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Banco Central publica regras e avança na implementação do Pix', 'Teletime', 'Reportagem', 2020, 'https://teletime.com.br/16/06/2020/banco-central-publica-regras-e-avanca-na-implementacao-do-pix/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'pix' AND f.origem = 'texto' AND f.url = 'https://teletime.com.br/16/06/2020/banco-central-publica-regras-e-avanca-na-implementacao-do-pix/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Pix celebra 6 anos como motor de inclusão e eficiência financeira', 'Agência Gov', 'Notícia oficial', 2026, 'https://agenciagov.ebc.com.br/noticias/202611/pix-celebra-6-anos-como-motor-de-inclusao-e-eficiencia-financeira-em-todo-o-brasil', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'pix' AND f.origem = 'texto' AND f.url = 'https://agenciagov.ebc.com.br/noticias/202611/pix-celebra-6-anos-como-motor-de-inclusao-e-eficiencia-financeira-em-todo-o-brasil' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Pix bate recorde em 2025 e movimenta R$ 35,4 trilhões', 'Metrópoles', 'Reportagem', 2026, 'https://metropoles.com/brasil/pix-bate-recorde-em-2025-e-movimenta-r-354-trilhoes', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'pix' AND f.origem = 'texto' AND f.url = 'https://metropoles.com/brasil/pix-bate-recorde-em-2025-e-movimenta-r-354-trilhoes' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Pix completa 6 anos e supera 1 bilhão de chaves cadastradas', 'SBT News', 'Reportagem', 2026, 'https://sbtnews.sbt.com.br/noticia/economia/pix-completa-6-anos-e-supera-1-bilhao-de-chaves-cadastradas', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'pix' AND f.origem = 'texto' AND f.url = 'https://sbtnews.sbt.com.br/noticia/economia/pix-completa-6-anos-e-supera-1-bilhao-de-chaves-cadastradas' GROUP BY e.id;

-- plankalkul-konrad-zuse
UPDATE evento SET texto = '## Um engenheiro isolado em Berlim

Konrad Zuse era engenheiro civil e trabalhava fazendo cálculos de estruturas, uma tarefa longa e repetitiva. Para se livrar dela, passou a construir máquinas de calcular no apartamento dos pais, em Berlim. Em 12 de maio de 1941 ficou pronta a **Z3**, uma máquina eletromecânica com cerca de 2.400 relés, controlada por programa. Entre 1936 e 1945, Zuse trabalhou quase sem contato com os pesquisadores de outros países, em plena guerra.

[[imagem 1]]

As máquinas de Zuse liam as instruções em fita perfurada, uma depois da outra. Faltava uma forma de escrever programas em um nível mais próximo do problema do que das operações da máquina. É dessa necessidade que nasce o Plankalkül.

## O "cálculo de planos"

Entre 1942 e 1945, Zuse projetou o **Plankalkül** (algo como "cálculo de planos"), considerado a primeira linguagem de programação de alto nível concebida para um computador. Em 1945, descreveu a linguagem em um manuscrito que não chegou a ser publicado; com o fim da guerra e a destruição da maior parte de suas máquinas, o trabalho ficou sem continuidade. Um artigo curto saiu em 1948, sem grande repercussão.

Em Plankalkül, um programa é formado por **planos**: blocos que recebem valores de entrada, fazem operações e devolvem resultados, como as funções das linguagens atuais. A linguagem já tinha:

- **atribuição** de valores a variáveis;
- **condições** e **laços de repetição**;
- **tipos de dados compostos**, montados a partir de um único tipo primitivo, o bit (o "valor sim ou não");
- **vetores e estruturas**, além de números em ponto flutuante.

Como exemplo de uso, Zuse começou em 1942 a escrever em Plankalkül um programa para jogar xadrez.

> **Uma notação no papel.** Zuse nunca implementou o Plankalkül em nenhuma de suas máquinas da série Z. A linguagem existiu por décadas apenas como notação escrita, com uma grafia bidimensional, em que índices e tipos ficavam em linhas abaixo das variáveis.

## Redescoberta

O texto completo foi publicado com comentários em 1972. No mesmo ano, Friedrich L. Bauer e Hans Wössner analisaram a linguagem na revista *Communications of the ACM* e se disseram surpresos com o quanto ela já continha recursos comuns às linguagens de programação da época. O primeiro compilador foi feito por Joachim Hohmann, em sua tese de 1975. Outras implementações independentes vieram em 1998 e em 2000, esta na Universidade Livre de Berlim.

## Lugar na história

O Plankalkül não influenciou diretamente as linguagens que se espalharam nos anos 1950: quando foi conhecido de forma ampla, o [FORTRAN](/evento/fortran) e o [COBOL](/evento/cobol-codasyl) já eram usados no mundo todo. Seu valor histórico está em mostrar que, ainda nos anos 1940, a ideia de uma linguagem independente das instruções da máquina já tinha sido formulada. Ele divide esse período de fundamentos com a [Nota G de Ada Lovelace](/evento/note-g-de-ada-lovelace), com o artigo de [Turing sobre computabilidade](/evento/turing-on-computable-numbers) e com o [relatório do EDVAC](/evento/first-draft-of-a-report-on-the-edvac), trabalhos feitos de forma independente uns dos outros.

## Linha do tempo

:: 1941 | Zuse conclui a Z3, em Berlim.
:: 1942–1945 | Projeto do Plankalkül; começa um programa de xadrez na linguagem.
:: 1945 | Descrição completa em manuscrito não publicado.
:: 1948 | Artigo curto sobre a linguagem.
:: 1972 | Publicação comentada e análise de Bauer e Wössner.
:: 1975 | Primeiro compilador, na tese de Joachim Hohmann.
:: 2000 | Implementação na Universidade Livre de Berlim.' WHERE slug = 'plankalkul-konrad-zuse';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('The "Plankalkül" of Konrad Zuse: A Forerunner of Today''s Programming Languages', 'F. L. Bauer; H. Wössner', 'Artigo acadêmico (Communications of the ACM)', 1972, 'https://web.njit.edu/~evank/download/plankalkul.pdf', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'plankalkul-konrad-zuse' AND f.origem = 'texto' AND f.url = 'https://web.njit.edu/~evank/download/plankalkul.pdf' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Plankalkül', 'Wikipedia', 'Enciclopédia', NULL, 'https://en.wikipedia.org/wiki/Plankalk%C3%BCl', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'plankalkul-konrad-zuse' AND f.origem = 'texto' AND f.url = 'https://en.wikipedia.org/wiki/Plankalk%C3%BCl' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Plankalkül (trabalho de conclusão sobre a linguagem e sua implementação de 2000)', 'Bram Bruines, Radboud Universiteit', 'Trabalho acadêmico', 2010, 'https://www.cs.ru.nl/bachelors-theses/2010/Bram_Bruines___0213837___Plankalkul.pdf', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'plankalkul-konrad-zuse' AND f.origem = 'texto' AND f.url = 'https://www.cs.ru.nl/bachelors-theses/2010/Bram_Bruines___0213837___Plankalkul.pdf' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Key Contributions of Konrad Zuse to the History of Computer Design and Software', 'HistoryofInformation.com', 'Artigo de referência', NULL, 'https://www.historyofinformation.com/detail.php?id=613', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'plankalkul-konrad-zuse' AND f.origem = 'texto' AND f.url = 'https://www.historyofinformation.com/detail.php?id=613' GROUP BY e.id;

-- plataforma-lattes-curriculo-lattes
UPDATE evento SET texto = '## Um currículo para cada agência

Até o fim dos anos 1990, pesquisadores brasileiros preenchiam currículos diferentes para cada agência de fomento, universidade ou programa de pós-graduação. Os dados não conversavam entre si, e avaliar a produção científica do país exigia reunir informações espalhadas.

[[imagem 1]]

## O Currículo Lattes

Em **agosto de 1999**, o **CNPq** lançou o **Currículo Lattes**, um formulário padronizado de currículo que integrava os modelos existentes. O sistema foi desenvolvido por grupos da UFSC (Stela) e da UFPE (C.E.S.A.R.), com a empresa Multisoft e técnicos do CNPq. Ele deu origem à **Plataforma Lattes**, que reúne também diretórios de grupos de pesquisa e de instituições.

O nome homenageia o físico brasileiro **César Lattes**, um dos descobridores do méson pi.

[[interativo lattes-base]]

> **Um banco de dados nacional.** Ao concentrar os currículos em um só sistema, a plataforma passou a ser usada em seleções, concessão de bolsas, avaliação de programas de pós-graduação e estudos sobre a ciência brasileira.

## Crescimento e exportação

Em 2007, a plataforma já tinha superado **1 milhão de currículos**, com cerca de 4 mil instituições cadastradas. O CNPq passou a licenciar o software gratuitamente para países da América Latina, com consultoria técnica; Colômbia, Equador, Chile, Peru, Argentina, Portugal e Moçambique tiveram integrações com o sistema.

## Fragilidade e importância

Em 2021, uma pane nos servidores do CNPq deixou a plataforma fora do ar por vários dias e acendeu um debate sobre a manutenção de infraestruturas digitais públicas. O episódio, noticiado pela imprensa como um "apagão de dados", mostrou quanto a pesquisa brasileira passou a depender desse sistema.

## Linha do tempo

:: 08/1999 | O CNPq lança o Currículo Lattes.
:: 2007 | A plataforma passa de 1 milhão de currículos.
:: 2021 | Pane deixa a plataforma fora do ar por vários dias.' WHERE slug = 'plataforma-lattes-curriculo-lattes';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Lattes ultrapassa 1 milhão de currículos', 'Agência FAPESP', 'Notícia', 2007, 'https://agencia.fapesp.br/lattes-ultrapassa-1-milhao-de-curriculos/7650', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'plataforma-lattes-curriculo-lattes' AND f.origem = 'texto' AND f.url = 'https://agencia.fapesp.br/lattes-ultrapassa-1-milhao-de-curriculos/7650' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Mudanças na Plataforma Lattes (com base em Santos, 2018)', 'UECE', 'Documento acadêmico', 2019, 'https://uece.br/ppsacwp/wp-content/uploads/sites/37/2019/05/UECE_Mudanças-na-Plataforma-Lattes.pdf', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'plataforma-lattes-curriculo-lattes' AND f.origem = 'texto' AND f.url = 'https://uece.br/ppsacwp/wp-content/uploads/sites/37/2019/05/UECE_Mudanças-na-Plataforma-Lattes.pdf' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Em meio a apagão de dados, entenda o que é o Currículo Lattes', 'Exame', 'Reportagem', NULL, 'https://exame.com/bussola/em-meio-a-apagao-de-dados-entenda-o-que-e-o-curriculo-lattes', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'plataforma-lattes-curriculo-lattes' AND f.origem = 'texto' AND f.url = 'https://exame.com/bussola/em-meio-a-apagao-de-dados-entenda-o-que-e-o-curriculo-lattes' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Plataforma Lattes (LAWCC 2015)', 'CLEI', 'Artigo acadêmico', 2015, 'https://clei.org/LAWCC/lawcc2015/145849.pdf', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'plataforma-lattes-curriculo-lattes' AND f.origem = 'texto' AND f.url = 'https://clei.org/LAWCC/lawcc2015/145849.pdf' GROUP BY e.id;

-- plurix-sistema-operacional-tipo-unix-do-nce-ufrj
UPDATE evento SET texto = '## O UNIX que não se podia licenciar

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
:: 11/1991 | Primeira versão do MULPLIX.' WHERE slug = 'plurix-sistema-operacional-tipo-unix-do-nce-ufrj';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Autonomia e Soberania Digital: a trajetória dos sistemas operacionais brasileiros no NCE/UFRJ e na Cobra Computadores', 'Gabriel P. Silva; Valéria M. Bastos; José Antonio S. Borges', 'Artigo acadêmico (WICS/CSBC 2026)', 2026, 'https://sol.sbc.org.br/index.php/wics/article/view/43201', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'plurix-sistema-operacional-tipo-unix-do-nce-ufrj' AND f.origem = 'texto' AND f.url = 'https://sol.sbc.org.br/index.php/wics/article/view/43201' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Projeto Memória NCE/UFRJ: década de 1980', 'NCE/UFRJ', 'Página institucional', NULL, 'https://memoria.nce.ufrj.br/decadas/1980-2/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'plurix-sistema-operacional-tipo-unix-do-nce-ufrj' AND f.origem = 'texto' AND f.url = 'https://memoria.nce.ufrj.br/decadas/1980-2/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Ícones da Computação', 'NCE/UFRJ', 'Página institucional', NULL, 'https://memoria.nce.ufrj.br/icones-da-computacao/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'plurix-sistema-operacional-tipo-unix-do-nce-ufrj' AND f.origem = 'texto' AND f.url = 'https://memoria.nce.ufrj.br/icones-da-computacao/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('PLURIX: a multiprocessing Unix-like operating system', 'N. Faller; P. Salenbauch', 'Artigo acadêmico', 1989, 'https://semanticscholar.org/topic/Plurix/536060', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'plurix-sistema-operacional-tipo-unix-do-nce-ufrj' AND f.origem = 'texto' AND f.url = 'https://semanticscholar.org/topic/Plurix/536060' GROUP BY e.id;

-- primeira-conexao-do-brasil-a-internet
UPDATE evento SET texto = '## Antes da internet, a Bitnet

No fim dos anos 1980, cientistas brasileiros precisavam trocar mensagens e arquivos com colegas do exterior. Em agosto de 1988, a **FAPESP** estabeleceu sua primeira ligação internacional, com o **Fermilab**, laboratório de física de altas energias em Illinois, nos Estados Unidos. Em outubro do mesmo ano, a rede acadêmica paulista **ANSP** se tornou a primeira da América do Sul a entrar na **Bitnet**, uma rede de universidades que já permitia correio eletrônico, mas ainda não usava os protocolos da internet. O Laboratório Nacional de Computação Científica (LNCC), no Rio, também se conectou à Bitnet em 1988.

[[imagem 1]]

Em 1989, o CNPq criou a **Rede Nacional de Pesquisas (RNP)** para interligar as redes acadêmicas dos estados.

## Os primeiros pacotes

Em **janeiro de 1991**, os primeiros sinais da internet, com o protocolo **TCP/IP**, chegaram a um computador da FAPESP, durante o recesso de fim de ano da fundação. A ligação usava a mesma linha dedicada até o Fermilab, a uma velocidade de **9.600 bits por segundo**. Em fevereiro, a ANSP foi registrada como a primeira rede brasileira conectada à internet.

[[interativo rede-1991]]

O software que tornou isso possível foi o **Multinet**, comprado da empresa norte-americana TGV e instalado em um computador VAX, da Digital. Ele fazia o papel de um roteador. Quem o instalou e testou os primeiros pacotes foi **Joseph Moussa**, especialista em software da rede ANSP. **Demi Getschko**, então superintendente de processamento de dados da FAPESP, que já tinha cuidado do [registro do domínio .br](/evento/registro-do-dominio-br), comandava a área.

> **Toda a internet do país em uma linha.** Até 1994, a linha da FAPESP com o Fermilab levou todo o tráfego da internet brasileira com o exterior. A 9.600 bits por segundo, uma foto de celular atual levaria vários minutos para passar.

## Da rede acadêmica à rede de todos

Durante a Rio-92, a conferência das Nações Unidas sobre meio ambiente, foram montadas duas ligações internacionais de 64 kbps, na UFRJ e na FAPESP, e o Ibase operou um serviço de mensagens para as organizações da sociedade civil. Em 1995 começou a [internet comercial no Brasil](/evento/inicio-da-internet-comercial-no-brasil), e a rede deixou de ser exclusiva das universidades. A [World Wide Web](/evento/world-wide-web), anunciada no CERN no mesmo ano da conexão da FAPESP, foi a aplicação que levou essa rede ao grande público.

## Linha do tempo

:: 08/1988 | Primeira ligação internacional da FAPESP, com o Fermilab.
:: 10/1988 | A ANSP entra na Bitnet.
:: 1989 | O CNPq cria a RNP.
:: 01/1991 | Os primeiros pacotes da internet chegam à FAPESP.
:: 1992 | Ligações especiais para a Rio-92.
:: 1994 | Fim da exclusividade da linha com o Fermilab no tráfego internacional.
:: 1995 | Início da internet comercial.' WHERE slug = 'primeira-conexao-do-brasil-a-internet';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Primórdios da rede', 'Revista Pesquisa FAPESP', 'Reportagem', NULL, 'https://revistapesquisa.fapesp.br/primórdios-da-rede_/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'primeira-conexao-do-brasil-a-internet' AND f.origem = 'texto' AND f.url = 'https://revistapesquisa.fapesp.br/primórdios-da-rede_/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Um caminho para o mundo', 'Revista Pesquisa FAPESP', 'Reportagem', NULL, 'https://revistapesquisa.fapesp.br/um-caminho-para-o-mundo/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'primeira-conexao-do-brasil-a-internet' AND f.origem = 'texto' AND f.url = 'https://revistapesquisa.fapesp.br/um-caminho-para-o-mundo/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Um brasileiro no Hall da Fama da Internet', 'Agência FAPESP', 'Notícia', 2014, 'https://agencia.fapesp.br/um-brasileiro-no-hall-da-fama-da-internet/18915', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'primeira-conexao-do-brasil-a-internet' AND f.origem = 'texto' AND f.url = 'https://agencia.fapesp.br/um-brasileiro-no-hall-da-fama-da-internet/18915' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Internet: conceitos, histórico, impactos', 'Demi Getschko, CGI.br', 'Apresentação institucional', 2021, 'https://cgi.br/media/atas/pdf/2021-03-19-Historico-NIC-Demi.pdf', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'primeira-conexao-do-brasil-a-internet' AND f.origem = 'texto' AND f.url = 'https://cgi.br/media/atas/pdf/2021-03-19-Historico-NIC-Demi.pdf' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('History behind the 20 years of commercial internet in Brazil', 'RNP', 'Notícia institucional', 2015, 'https://rnp.br/en/news/history-behind-20-years-commercial-internet-brazil', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'primeira-conexao-do-brasil-a-internet' AND f.origem = 'texto' AND f.url = 'https://rnp.br/en/news/history-behind-20-years-commercial-internet-brazil' GROUP BY e.id;

-- programa-em-fortran-publicado-como-apendice-de-artigo-cientifico
UPDATE evento SET texto = '## O computador entra no laboratório

No começo dos anos 1960, poucos cientistas brasileiros tinham acesso a um computador. Em São Paulo, a principal máquina para uso científico era o **IBM 1620** da USP, instalado em 1962 no Centro de Cálculo Numérico da Escola Politécnica. Pesquisadores de outras cidades viajavam até lá para sessões de cerca de duas horas, e a procura cresceu rapidamente.

## Um programa como parte do artigo

Em 1965, a revista ***Ciência e Cultura***, da Sociedade Brasileira para o Progresso da Ciência (SBPC), publicou no volume 17, número 4, o artigo **"Estimativa do efeito genético dos casamentos consanguíneos"**. O estudo era de Ademar Freire-Maia e Newton Freire-Maia, da Faculdade de Ciências Médicas e Biológicas de Botucatu e do Laboratório de Genética Humana da Universidade do Paraná.

O artigo trazia um **apêndice** assinado por **Ivan Jelinek Kantor**: um **programa em FORTRAN**, executado em um computador IBM 1620, que estimava a **carga genética** revelada pelos casamentos entre parentes. Ao publicar o código, os autores permitiam que outros pesquisadores o reutilizassem em seus próprios trabalhos.

[[imagem 1]]

> **Código como resultado científico.** Hoje, publicar o código junto com o artigo é uma prática recomendada para que outros possam conferir e repetir os resultados. Em 1965, ver um programa impresso como parte de um artigo em revista brasileira era raro, e por isso o episódio é lembrado.

## Qual computador?

O artigo de 2024 que resgatou o caso não informa qual IBM 1620 foi usado. O da USP é o único descrito nas fontes consultadas, mas não há confirmação de que tenha sido ele.

## O FORTRAN fora da computação

O episódio mostra o [FORTRAN](/evento/fortran) cumprindo o papel para o qual foi criado: permitir que cientistas de outras áreas, como a genética, escrevessem seus próprios cálculos sem programar em linguagem de máquina. Na mesma época, a USP usava o mesmo modelo de computador para processar o [vestibular do CESCEM](/evento/cescem-vestibular-processado-por-computador-na-usp).

## Linha do tempo

:: 1956 | Primeira menção a um "computador eletrônico" na Ciência e Cultura, por físicos da USP.
:: 1962 | A USP instala o IBM 1620.
:: 1965 | Ciência e Cultura publica o programa em FORTRAN como apêndice do artigo dos Freire-Maia.
:: 1968 | Inauguração do "Computador Científico da USP", no Departamento de Física.' WHERE slug = 'programa-em-fortran-publicado-como-apendice-de-artigo-cientifico';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Os primeiros computadores nos laboratórios brasileiros', 'Heitor Shimizu, Ciência e Cultura (SBPC), v. 76, n. 2', 'Artigo de divulgação científica', 2024, 'https://revistacienciaecultura.org.br/?p=6077', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'programa-em-fortran-publicado-como-apendice-de-artigo-cientifico' AND f.origem = 'texto' AND f.url = 'https://revistacienciaecultura.org.br/?p=6077' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Estimativa do efeito genético dos casamentos consanguíneos (referência citada em Acta Geneticae Medicae et Gemellologiae)', 'A. Freire-Maia; N. Freire-Maia', 'Artigo científico', 1965, 'https://doi.org/10.1017/S1120962300014542', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'programa-em-fortran-publicado-como-apendice-de-artigo-cientifico' AND f.origem = 'texto' AND f.url = 'https://doi.org/10.1017/S1120962300014542' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('História do Centro de Cálculo Numérico (CCN) e suas Contribuições', 'Isu Fang et al.', 'Relato histórico (IME-USP)', 2017, 'https://users.ime.usp.br/~song/ime/ccn-origem-comp.pdf', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'programa-em-fortran-publicado-como-apendice-de-artigo-cientifico' AND f.origem = 'texto' AND f.url = 'https://users.ime.usp.br/~song/ime/ccn-origem-comp.pdf' GROUP BY e.id;

-- projeto-gnu
UPDATE evento SET texto = '## Contexto: o fim de uma comunidade

Em 1971, Richard Stallman começou a trabalhar no Laboratório de Inteligência Artificial do MIT, onde havia uma longa tradição de compartilhar programas: quem melhorava um software repassava as mudanças aos colegas. No início dos anos 1980, essa cultura se desfez. Em 1981, a empresa Symbolics contratou a maior parte dos programadores do laboratório, e em 1982 o MIT trocou seu sistema operacional próprio por um sistema comercial, cujo código não podia ser estudado nem compartilhado.

[[imagem 1]]

Stallman costuma contar um episódio que resume a mudança: ao tentar corrigir um problema de uma impressora do laboratório, teve negado o acesso ao código-fonte do programa que a controlava. Para ele, a questão deixava de ser técnica e passava a ser ética: quem usa um programa deveria poder entendê-lo e adaptá-lo.

## O anúncio de 27 de setembro de 1983

Nessa data, Stallman anunciou o **GNU**, nome recursivo que significa "GNU''s Not Unix" ("GNU não é Unix"). A proposta era construir um sistema operacional completo e compatível com o [Unix](/evento/unix), a ser distribuído livremente a qualquer pessoa. O anúncio listava as primeiras peças: um núcleo (kernel), um editor de texto, um interpretador de comandos (shell), um compilador de C, um ligador e um montador.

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
:: 1992 | Com o kernel Linux livre, surge um sistema GNU/Linux completo.' WHERE slug = 'projeto-gnu';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('The GNU Project (Richard Stallman)', 'GNU Project', 'Texto do autor', NULL, 'https://www.gnu.org/gnu/thegnuproject.html', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'projeto-gnu' AND f.origem = 'texto' AND f.url = 'https://www.gnu.org/gnu/thegnuproject.html' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Initial Announcement (27/09/1983)', 'GNU Project', 'Documento original', 1983, 'https://www.gnu.org/gnu/initial-announcement.html', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'projeto-gnu' AND f.origem = 'texto' AND f.url = 'https://www.gnu.org/gnu/initial-announcement.html' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('What is Free Software?', 'GNU Project / Free Software Foundation', 'Documento oficial', NULL, 'https://www.gnu.org/philosophy/free-sw.html', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'projeto-gnu' AND f.origem = 'texto' AND f.url = 'https://www.gnu.org/philosophy/free-sw.html' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('GNU General Public License, version 1', 'Free Software Foundation', 'Documento original', 1989, 'https://www.gnu.org/licenses/gpl-1.0', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'projeto-gnu' AND f.origem = 'texto' AND f.url = 'https://www.gnu.org/licenses/gpl-1.0' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Free software', 'Encyclopaedia Britannica', 'Enciclopédia', NULL, 'https://www.britannica.com/science/free-software', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'projeto-gnu' AND f.origem = 'texto' AND f.url = 'https://www.britannica.com/science/free-software' GROUP BY e.id;

-- puc-rio-prototipo-de-compilador-algol-e-simulador-do-b-205
UPDATE evento SET texto = '## Uma máquina que só lia números

O [B-205 da PUC-Rio](/evento/b-205-na-puc-rio), instalado em 1960, tinha uma limitação séria para quem queria programar em uma linguagem de alto nível: sua leitora **não lia cartões alfanuméricos**, só números. Programar significava escrever diretamente os códigos numéricos das instruções da máquina.

[[imagem 1]]

Naquela época, a comunidade internacional discutia o **ALGOL**, uma linguagem criada por um comitê de cientistas europeus e norte-americanos e publicada como ALGOL 60. Ela introduziu ideias que se tornaram padrão, como a descrição formal da sintaxe e os blocos de código com variáveis locais, e influenciou muitas linguagens posteriores.

## O protótipo de compilador

No Departamento de Pesquisa Operacional da PUC-Rio, um grupo do qual faziam parte Carlos José Lucena, Carlos Valdesuso e Raphael Chrisóstomo Barbosa da Silva criou um **protótipo de compilador Algol** para o B-205. Para contornar a leitora numérica, a equipe lia **cada cartão duas vezes**, uma a partir de cima e outra a partir de baixo, e reconstruía os caracteres combinando as duas leituras. As fontes institucionais registram a solução, mas não detalham como o compilador traduzia o programa.

[[interativo compilacao]]

## O simulador PUC-007

O mesmo grupo criou um **simulador do B-205**, chamado PUC-007. Com ele, os alunos escreviam programas em **linguagem absoluta**, isto é, nos códigos numéricos da própria máquina, e os testavam num B-205 simulado, sem disputar o horário do computador real. O simulador foi usado por alguns anos nas aulas de introdução à computação, e os alunos escreviam nele rotinas de conversão.

> **Por que simular uma máquina que já existe?** Porque havia um só B-205 para toda a universidade, executando um trabalho de cada vez. Um simulador multiplica as oportunidades de praticar, ideia que continua viva hoje nos emuladores usados no ensino de arquitetura de computadores.

## Legado

Os dois trabalhos mostram uma marca da computação brasileira dos anos 1960: adaptar e criar software para extrair o máximo de máquinas raras e limitadas. Vários integrantes do grupo seguiram carreira na área; Carlos José Lucena foi um dos primeiros diretores do Departamento de Informática da PUC-Rio, criado no fim de 1967.

## Linha do tempo

:: 1960 | Publicação do ALGOL 60; o B-205 chega à PUC-Rio.
:: Anos 1960 | Protótipo de compilador Algol e simulador PUC-007.
:: 1967–1968 | Criação do Departamento de Informática da PUC-Rio.' WHERE slug = 'puc-rio-prototipo-de-compilador-algol-e-simulador-do-b-205';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('História do Departamento de Informática', 'Departamento de Informática da PUC-Rio', 'Página institucional', NULL, 'https://www.inf.puc-rio.br/en/?p=130', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'puc-rio-prototipo-de-compilador-algol-e-simulador-do-b-205' AND f.origem = 'texto' AND f.url = 'https://www.inf.puc-rio.br/en/?p=130' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('The B-205 at PUC-Rio. History of the first computer to operate in a Brazilian university', 'M. Neves; S. Byington; A. von Staa', 'Artigo acadêmico (CLEI 2012)', 2012, 'https://dblp.org/rec/conf/clei/NevesBS12', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'puc-rio-prototipo-de-compilador-algol-e-simulador-do-b-205' AND f.origem = 'texto' AND f.url = 'https://dblp.org/rec/conf/clei/NevesBS12' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('ALGOL 60', 'Wikipedia', 'Enciclopédia', NULL, 'https://en.wikipedia.org/wiki/ALGOL_60', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'puc-rio-prototipo-de-compilador-algol-e-simulador-do-b-205' AND f.origem = 'texto' AND f.url = 'https://en.wikipedia.org/wiki/ALGOL_60' GROUP BY e.id;

-- recursividade-em-fortran-na-puc-rio-ibm-7044
UPDATE evento SET texto = '## Um FORTRAN que não podia chamar a si mesmo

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
:: 1991 | A norma Fortran 90 passa a admitir recursão.' WHERE slug = 'recursividade-em-fortran-na-puc-rio-ibm-7044';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Resumos de dissertações 1969–1973', 'Departamento de Informática da PUC-Rio', 'Documento institucional', NULL, 'https://bib-di.inf.puc-rio.br/ftp/pub/docs/theses/ABSTRACTS69-73', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'recursividade-em-fortran-na-puc-rio-ibm-7044' AND f.origem = 'texto' AND f.url = 'https://bib-di.inf.puc-rio.br/ftp/pub/docs/theses/ABSTRACTS69-73' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('História do Departamento de Informática', 'Departamento de Informática da PUC-Rio', 'Página institucional', NULL, 'https://www.inf.puc-rio.br/en/?p=130', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'recursividade-em-fortran-na-puc-rio-ibm-7044' AND f.origem = 'texto' AND f.url = 'https://www.inf.puc-rio.br/en/?p=130' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Recursion (computer science)', 'Wikipedia', 'Enciclopédia', NULL, 'https://en.wikipedia.org/wiki/Recursion_(computer_science)', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'recursividade-em-fortran-na-puc-rio-ibm-7044' AND f.origem = 'texto' AND f.url = 'https://en.wikipedia.org/wiki/Recursion_(computer_science)' GROUP BY e.id;

-- registro-do-dominio-br
UPDATE evento SET texto = '## Nomes em vez de números

Na internet, cada computador é identificado por um número, o endereço IP. Para facilitar a vida das pessoas, o **DNS** (*Domain Name System*) traduz nomes em números, organizando-os em uma hierarquia: no topo ficam os domínios de primeiro nível, como `.com`, `.org` e os códigos de país, como `.br`, `.pt` e `.ar`. Cada país tem um domínio próprio, administrado por uma entidade local.

[[imagem 1]]

[[interativo dns-br]]

## 18 de abril de 1989

No fim dos anos 1980, o Brasil ainda não estava ligado à internet, mas instituições acadêmicas já trocavam mensagens com redes do exterior. A equipe de **Demi Getschko**, no centro de processamento de dados da **FAPESP**, em São Paulo, negociava com as redes acadêmicas norte-americanas. Fruto desses acordos, o domínio **.br** foi registrado na IANA, a entidade que coordena os nomes e números da internet, em **18 de abril de 1989**.

Por alguns anos, a própria FAPESP administrou o registro dos nomes terminados em .br. A [primeira conexão do país à internet](/evento/primeira-conexao-do-brasil-a-internet), também pela FAPESP, viria em 1991.

> **Antes da conexão, o nome.** O .br foi reservado antes de o Brasil ter uma conexão plena à internet. Ter o domínio garantia que, quando a rede chegasse, os endereços brasileiros já teriam seu espaço na hierarquia mundial.

## Do registro da FAPESP ao Registro.br

Com a [criação do Comitê Gestor da Internet no Brasil](/evento/criacao-do-comite-gestor-da-internet-no-brasil-cgi-br), em 1995, a coordenação do .br passou a ser responsabilidade do CGI.br, e o serviço de registro ganhou o nome de Registro.br, hoje operado pelo NIC.br. Demi Getschko, que esteve no início dessa história, entrou para o Hall da Fama da Internet em 2014.

## Linha do tempo

:: 18/04/1989 | O domínio .br é registrado na IANA.
:: 1991 | Primeira conexão do Brasil à internet, pela FAPESP.
:: 1995 | Criação do CGI.br, que passa a coordenar o .br.
:: 2014 | Demi Getschko entra para o Hall da Fama da Internet.' WHERE slug = 'registro-do-dominio-br';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Internet: conceitos, histórico, impactos', 'Demi Getschko, CGI.br', 'Apresentação institucional', 2021, 'https://cgi.br/media/atas/pdf/2021-03-19-Historico-NIC-Demi.pdf', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'registro-do-dominio-br' AND f.origem = 'texto' AND f.url = 'https://cgi.br/media/atas/pdf/2021-03-19-Historico-NIC-Demi.pdf' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Demi Getschko: um construtor da internet', 'Revista Pesquisa FAPESP', 'Entrevista', NULL, 'https://revistapesquisa.fapesp.br/demi-getschko-um-construtor-da-internet/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'registro-do-dominio-br' AND f.origem = 'texto' AND f.url = 'https://revistapesquisa.fapesp.br/demi-getschko-um-construtor-da-internet/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Um brasileiro no Hall da Fama da Internet', 'Agência FAPESP', 'Notícia', 2014, 'https://agencia.fapesp.br/um-brasileiro-no-hall-da-fama-da-internet/18915', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'registro-do-dominio-br' AND f.origem = 'texto' AND f.url = 'https://agencia.fapesp.br/um-brasileiro-no-hall-da-fama-da-internet/18915' GROUP BY e.id;

-- serpro-e-os-primeiros-grandes-sistemas-nacionais-cpf-e-irpf
UPDATE evento SET texto = '## Uma empresa pública para processar dados

Em **1º de dezembro de 1964**, a Lei nº 4.516 criou o **Serviço Federal de Processamento de Dados (Serpro)**, ligado ao Ministério da Fazenda, para modernizar o processamento de informações do governo federal. Entre 1966 e 1967, o Serpro instalou unidades regionais nas dez regiões fiscais da Receita Federal. O desafio era nacional: cadastrar e processar dados de milhões de contribuintes em um país grande, com comunicações precárias.

[[imagem 1]]

## O CPF

A Lei nº 4.862, de 29 de novembro de 1965, previu um **Registro de Pessoas Físicas** para o imposto de renda. O Decreto-Lei nº 401, de 30 de dezembro de 1968, o transformou no **Cadastro de Pessoas Físicas (CPF)**. Entre 1968 e 1969, o Serpro implantou o CPF e o sistema do **Imposto de Renda Pessoa Física**, que a própria empresa descreve como os primeiros grandes sistemas nacionais.

Um cadastro desse tamanho precisava se proteger contra erros de digitação. Por isso, os dois últimos algarismos do CPF são **dígitos verificadores**, calculados a partir dos nove primeiros. Se alguém troca um número, a conta não fecha e o erro é detectado na hora. Experimente:

[[interativo cpf-digitos]]

> **Matemática a serviço do cadastro.** O cálculo usa pesos e o resto da divisão por 11, uma técnica de aritmética modular. Ela não impede fraudes, mas pega a maioria dos erros de digitação, o que era essencial quando os dados eram perfurados à mão em cartões.

## Pioneirismo no setor público

Nas décadas seguintes, o Serpro registrou uma série de primeiros passos no setor público brasileiro: o sistema de veículos Polvo (1970), a primeira experiência de teleprocessamento (1971–1972), a primeira rede de computação do país (1975) e o primeiro microcomputador em um órgão público (1982). Também desenvolveu o [Siafi](/evento/siafi-sistema-da-execucao-financeira-do-governo-federal), em 1987, e o ReceitaNet, que permitiu a [declaração do IRPF pela internet](/evento/declaracao-do-irpf-pela-internet), em 1997.

## De número fiscal a identidade digital

Criado para o imposto de renda, o CPF se tornou o principal identificador do cidadão brasileiro. Em 2023, a Lei nº 14.534 estabeleceu o CPF como número único de identificação nos registros públicos, e ele é hoje a chave de acesso ao [gov.br](/evento/gov-br-portal-unico-do-governo-federal), que o próprio Serpro lançou em 2019.

## Linha do tempo

:: 01/12/1964 | A Lei nº 4.516 cria o Serpro.
:: 29/11/1965 | A Lei nº 4.862 prevê o Registro de Pessoas Físicas.
:: 30/12/1968 | O Decreto-Lei nº 401 cria o CPF.
:: 1968–1969 | Implantação do CPF e do IRPF pelo Serpro.
:: 1987 | Entra no ar o Siafi.
:: 1997 | ReceitaNet: declaração do IRPF pela internet.
:: 2023 | Lei nº 14.534: CPF como número único de identificação.' WHERE slug = 'serpro-e-os-primeiros-grandes-sistemas-nacionais-cpf-e-irpf';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Lei nº 4.516, de 1º de dezembro de 1964 (cria o Serpro)', 'Presidência da República', 'Lei', 1964, 'https://www.planalto.gov.br/ccivil_03/leis/l4516.htm', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'serpro-e-os-primeiros-grandes-sistemas-nacionais-cpf-e-irpf' AND f.origem = 'texto' AND f.url = 'https://www.planalto.gov.br/ccivil_03/leis/l4516.htm' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Seis décadas de muita inovação e muitas realizações', 'Serpro, Revista Tema 239', 'Publicação institucional', 2025, 'https://serpro.gov.br/menu/noticias/noticias-2025/seis-decadas-de-muita-inovacao-e-muitas-realizacoes', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'serpro-e-os-primeiros-grandes-sistemas-nacionais-cpf-e-irpf' AND f.origem = 'texto' AND f.url = 'https://serpro.gov.br/menu/noticias/noticias-2025/seis-decadas-de-muita-inovacao-e-muitas-realizacoes' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Decreto-Lei nº 401, de 30 de dezembro de 1968 (cria o Cadastro de Pessoas Físicas)', 'Câmara dos Deputados', 'Norma', 1968, 'https://www2.camara.leg.br/legin/fed/declei/1960-1969/decreto-lei-401-30-dezembro-1968-376454-normaatualizada-pe.pdf', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'serpro-e-os-primeiros-grandes-sistemas-nacionais-cpf-e-irpf' AND f.origem = 'texto' AND f.url = 'https://www2.camara.leg.br/legin/fed/declei/1960-1969/decreto-lei-401-30-dezembro-1968-376454-normaatualizada-pe.pdf' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Breve histórico do Cadastro de Pessoa Física e sua relação com a teoria dos números', 'Bruno Alves Reis Nascimento', 'Artigo acadêmico (Caderno de Graduação, v. 2, n. 3)', 2015, 'https://periodicos.set.edu.br/cadernoexatas/article/download/2027/1200/6679', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'serpro-e-os-primeiros-grandes-sistemas-nacionais-cpf-e-irpf' AND f.origem = 'texto' AND f.url = 'https://periodicos.set.edu.br/cadernoexatas/article/download/2027/1200/6679' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Como o CPF virou a chave de acesso aos serviços públicos digitais', 'Serpro', 'Notícia institucional', 2026, 'https://serpro.gov.br/menu/noticias/noticias-2026/cpf-servico-ao-cidadao', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'serpro-e-os-primeiros-grandes-sistemas-nacionais-cpf-e-irpf' AND f.origem = 'texto' AND f.url = 'https://serpro.gov.br/menu/noticias/noticias-2026/cpf-servico-ao-cidadao' GROUP BY e.id;

-- siafi-sistema-da-execucao-financeira-do-governo-federal
UPDATE evento SET texto = '## O dinheiro público em papel

Até meados dos anos 1980, a contabilidade do governo federal era feita de forma dispersa: cada órgão mantinha seus registros, muitos em papel, e consolidar as contas da União levava meses. Era difícil saber, em um dado dia, quanto o governo tinha gasto e quanto ainda podia gastar.

[[imagem 1]]

## 2 de janeiro de 1987

O **Sistema Integrado de Administração Financeira do Governo Federal (Siafi)** entrou oficialmente no ar em **2 de janeiro de 1987**. Foi desenvolvido pelo [Serpro](/evento/serpro-e-os-primeiros-grandes-sistemas-nacionais-cpf-e-irpf) para a **Secretaria do Tesouro Nacional** e funcionava, como sistema contábil, em computadores de grande porte (*mainframes*), acessados por terminais nos órgãos de todo o país.

Com o Siafi, os gastos de todos os órgãos passaram a ser registrados em um único sistema, em tempo real. Cada despesa percorre as etapas definidas pela Lei nº 4.320, de 1964:

[[interativo despesa-publica]]

> **Transparência e controle.** Por concentrar o registro da execução orçamentária, o Siafi se tornou fonte de dados para os órgãos de controle, como o Tribunal de Contas da União, e para os portais de transparência que permitem a qualquer cidadão consultar os gastos públicos.

## Do terminal à web

O sistema foi modernizado ao longo das décadas e ganhou uma versão acessível pelo navegador, o Siafi Web. Por movimentar o dinheiro da União, também é alvo de ataques: em 2024, a Agência Brasil noticiou invasões em que criminosos usaram credenciais de servidores para tentar desviar pagamentos.

## Por que importa

O Siafi é um dos maiores sistemas de informação do Estado brasileiro e um exemplo de software que mudou a forma de governar: tornou possível acompanhar o orçamento federal dia a dia. Ele integra a mesma linhagem de grandes sistemas públicos do Serpro que inclui o CPF, o Imposto de Renda e, mais tarde, a [declaração pela internet](/evento/declaracao-do-irpf-pela-internet).

## Linha do tempo

:: 1964 | Lei nº 4.320 define as normas de execução da despesa pública; criação do Serpro.
:: 02/01/1987 | O Siafi entra oficialmente no ar.
:: 2021 | Atualização do Siafi Web.
:: 2024 | Invasões com credenciais de servidores são noticiadas.' WHERE slug = 'siafi-sistema-da-execucao-financeira-do-governo-federal';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Seis décadas de muita inovação e muitas realizações', 'Serpro, Revista Tema 239', 'Publicação institucional', 2025, 'https://serpro.gov.br/menu/noticias/Tema-edicao-239/seis-decadas-de-muita-inovacao-e-muitas-realizacoes', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'siafi-sistema-da-execucao-financeira-do-governo-federal' AND f.origem = 'texto' AND f.url = 'https://serpro.gov.br/menu/noticias/Tema-edicao-239/seis-decadas-de-muita-inovacao-e-muitas-realizacoes' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Siafi Web recebe atualização', 'Serpro', 'Notícia institucional', 2021, 'https://serpro.gov.br/menu/noticias/noticias-2021/siafi-web-recebe-atualizacao', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'siafi-sistema-da-execucao-financeira-do-governo-federal' AND f.origem = 'texto' AND f.url = 'https://serpro.gov.br/menu/noticias/noticias-2021/siafi-web-recebe-atualizacao' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Entenda o que é o Siafi, sistema do governo alvo de invasões', 'Agência Brasil', 'Reportagem', 2024, 'https://agenciabrasil.ebc.com.br/geral/noticia/2024-04/entenda-o-que-e-o-siafi-sistema-do-governo-alvo-de-invasoes', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'siafi-sistema-da-execucao-financeira-do-governo-federal' AND f.origem = 'texto' AND f.url = 'https://agenciabrasil.ebc.com.br/geral/noticia/2024-04/entenda-o-que-e-o-siafi-sistema-do-governo-alvo-de-invasoes' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Lei nº 4.320, de 17 de março de 1964 (normas de direito financeiro)', 'Presidência da República', 'Lei', 1964, 'https://www.planalto.gov.br/ccivil_03/leis/l4320.htm', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'siafi-sistema-da-execucao-financeira-do-governo-federal' AND f.origem = 'texto' AND f.url = 'https://www.planalto.gov.br/ccivil_03/leis/l4320.htm' GROUP BY e.id;

-- sistema-de-pagamentos-brasileiro-e-o-str
UPDATE evento SET texto = '## O risco escondido nas transferências

Todos os dias, os bancos transferem entre si valores enormes, resultado de pagamentos, aplicações e operações com títulos. Até o início dos anos 2000, no Brasil, boa parte dessas transferências era compensada em lote, no fim do dia, e o Banco Central muitas vezes acabava garantindo operações que só seriam liquidadas depois. Se um banco quebrasse no meio do caminho, o problema podia se espalhar para os outros: é o chamado **risco sistêmico**.

[[imagem 1]]

## A reestruturação do SPB

O Banco Central conduziu então a reestruturação do **Sistema de Pagamentos Brasileiro (SPB)**, o conjunto de regras, sistemas e instituições que movimentam o dinheiro no país. O marco foi a entrada em funcionamento, em **22 de abril de 2002**, do **Sistema de Transferência de Reservas (STR)**.

O STR liquida as transferências entre os bancos **em tempo real**, uma a uma, de forma **irrevogável e incondicional**, debitando e creditando as contas que as instituições mantêm no Banco Central, as chamadas contas de reservas. Um pagamento só é feito se houver saldo, e, uma vez feito, não pode ser desfeito.

[[interativo str-liquidacao]]

> **LBTR.** O modelo do STR é chamado de liquidação bruta em tempo real (LBTR): bruta porque cada operação é liquidada pelo valor integral, sem compensar umas com as outras; em tempo real porque acontece no momento em que a ordem chega.

## Infraestrutura de software

Por trás do STR há uma rede de comunicação dedicada entre o Banco Central e as instituições, a Rede do Sistema Financeiro Nacional (RSFN), e mensagens padronizadas, trocadas automaticamente entre os sistemas. Foi essa base, construída ao longo dos anos 2000, que permitiu ao Brasil criar, em 2020, o [Pix](/evento/pix), um sistema de pagamentos instantâneos para todas as pessoas, operado pelo mesmo Banco Central e conectado pela mesma RSFN.

## Linha do tempo

:: 2001–2002 | Reestruturação do Sistema de Pagamentos Brasileiro.
:: 22/04/2002 | Entra em funcionamento o STR.
:: 2003 | O Relatório de Estabilidade Financeira avalia o novo SPB.
:: 2020 | Lançamento do Pix.' WHERE slug = 'sistema-de-pagamentos-brasileiro-e-o-str';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Relatório de Estabilidade Financeira, maio de 2003 (capítulo sobre o SPB)', 'Banco Central do Brasil', 'Relatório oficial', 2003, 'https://bcb.gov.br/content/publicacoes/ref/200305/RELESTAB2003-PortuguesCapitulo3.pdf', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'sistema-de-pagamentos-brasileiro-e-o-str' AND f.origem = 'texto' AND f.url = 'https://bcb.gov.br/content/publicacoes/ref/200305/RELESTAB2003-PortuguesCapitulo3.pdf' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Overview of the Brazilian Payments System', 'Banco Central do Brasil', 'Página oficial', NULL, 'https://bcb.gov.br/Pom/Spb/Ing/Introduction.asp?frame=1', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'sistema-de-pagamentos-brasileiro-e-o-str' AND f.origem = 'texto' AND f.url = 'https://bcb.gov.br/Pom/Spb/Ing/Introduction.asp?frame=1' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Relatório de Inflação, junho de 2002 (box sobre o novo SPB)', 'Banco Central do Brasil', 'Relatório oficial', 2002, 'https://bcb.gov.br/htms/relinf/port/2002/06/ri200206b4p.pdf', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'sistema-de-pagamentos-brasileiro-e-o-str' AND f.origem = 'texto' AND f.url = 'https://bcb.gov.br/htms/relinf/port/2002/06/ri200206b4p.pdf' GROUP BY e.id;

-- sistemas-dre-e-pape-no-nce-ufrj
UPDATE evento SET texto = '## O computador também era da administração

No início dos anos 1970, os computadores das universidades brasileiras serviam a três públicos ao mesmo tempo: a pesquisa, o ensino e a administração. No Departamento de Cálculo Científico (DCC) da UFRJ, que em 1972 deu origem ao **Núcleo de Computação Eletrônica (NCE)**, as máquinas passaram a funcionar quase 24 horas por dia, porque além dos programas de estudantes e pesquisadores processavam serviços da própria universidade, como a **folha de pagamento** e as **matrículas**.

## DRE e PAPE

Segundo as memórias do NCE escritas por Paulo Bianchi, logo após a criação do núcleo, Amauri Marques da Cunha e a equipe de desenvolvimento coordenada por Jayme criaram dois sistemas administrativos, apresentados como os primeiros sistemas feitos para a universidade:

- o **DRE**, de **registro acadêmico**, que guardava os dados dos alunos, suas inscrições em disciplinas e resultados;
- o **PAPE**, de **pagamento**, que calculava a folha do pessoal da universidade.

[[imagem 1]]

> **O que as fontes permitem dizer.** As memórias registram os nomes dos sistemas, seus responsáveis e sua finalidade, mas não descrevem os programas em detalhe, a linguagem usada nem a data exata de entrada em operação. Este verbete se limita ao que está documentado.

## Sistemas de lote

Sistemas como esses funcionavam **em lote**: os dados chegavam em formulários, eram perfurados em cartões, processados de uma vez e devolvidos como listagens impressas, como boletins e contracheques. Experiências parecidas aconteciam em outras universidades no mesmo período; na Universidade de Brasília, por exemplo, os sistemas acadêmicos rodaram primeiro em um IBM 1130 e, a partir de 1973, em um Burroughs 6700.

## Por que importa

Registro acadêmico e folha de pagamento estão entre os sistemas de informação mais antigos e mais duradouros de qualquer organização. Feitos dentro da própria universidade, DRE e PAPE mostram que o NCE já nasceu desenvolvendo software para uso real, antes de projetos maiores como o [PLURIX](/evento/plurix-sistema-operacional-tipo-unix-do-nce-ufrj). No mesmo ambiente surgiram ferramentas para o ensino, como o [COPPEFOR](/evento/coppefor-compilador-fortran-residente-da-coppe-ufrj).

## Linha do tempo

:: 1966 | A COPPE/UFRJ recebe um IBM 1130.
:: 1970–1971 | DRE e PAPE, primeiros sistemas administrativos da UFRJ, segundo as memórias do NCE.
:: 1972 | O DCC passa a se chamar Núcleo de Computação Eletrônica.' WHERE slug = 'sistemas-dre-e-pape-no-nce-ufrj';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('E assim se passaram vinte anos (memórias do NCE/UFRJ)', 'Paulo Bianchi, NCE/UFRJ', 'Livro de memórias', NULL, 'https://nce.ufrj.br/downloads/AssimSePassaram20Anos.pdf', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'sistemas-dre-e-pape-no-nce-ufrj' AND f.origem = 'texto' AND f.url = 'https://nce.ufrj.br/downloads/AssimSePassaram20Anos.pdf' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Políticas de informática nas universidades brasileiras (artigo citando as memórias de Bianchi sobre o DCC/UFRJ)', 'JAIIO, Universidad Nacional de La Plata', 'Artigo acadêmico', NULL, 'https://revistas.unlp.edu.ar/JAIIO/article/download/17797/17375/80220', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'sistemas-dre-e-pape-no-nce-ufrj' AND f.origem = 'texto' AND f.url = 'https://revistas.unlp.edu.ar/JAIIO/article/download/17797/17375/80220' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Aplicação de sistemas de informação na área acadêmica', 'Luiz Mário Marques Couto, Revista Brasileira de Biblioteconomia e Documentação', 'Artigo acadêmico', NULL, 'https://periodicos.unb.br/index.php/rbbsb/article/download/30242/26643/78001', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'sistemas-dre-e-pape-no-nce-ufrj' AND f.origem = 'texto' AND f.url = 'https://periodicos.unb.br/index.php/rbbsb/article/download/30242/26643/78001' GROUP BY e.id;

-- soco-primeiro-sistema-operacional-do-nce-ufrj
UPDATE evento SET texto = '## Do terminal ao microcomputador

Nos anos 1970, o NCE/UFRJ desenvolveu o **Terminal Inteligente (TI)**, um equipamento baseado no microprocessador Intel 8008, hoje guardado no Museu da Computação da UFRJ. Do TI derivaram microcomputadores como o **POTI**, protótipo de 1977 com processador Intel 8080 ou Z80, que ganhou uma versão industrial, o SDE-40, fabricado pela Embracomp. Um microcomputador precisava de um sistema operacional, e importar um não era simples.

[[imagem 1]]

## O SOCO

Entre 1976 e 1979, o NCE criou o **SOCO**, seu primeiro sistema operacional, para os microcomputadores derivados do TI, com processadores compatíveis com o Intel 8080. Era **monoprogramado**: executava um programa de cada vez.

Os programas de sistema, como compiladores, utilitários e rotinas de entrada e saída, foram escritos em **PLTI**, uma linguagem de programação criada no próprio NCE. Como os microcomputadores ainda não tinham ferramentas próprias, a construção inicial do SOCO e de seu compilador foi feita por **desenvolvimento cruzado** em um mainframe Burroughs B-6700: os programas eram escritos e traduzidos no computador grande e depois levados para o pequeno.

O sistema vinha com editor de texto, programa de ordenação e intercalação (*sort-merge*), emulador de terminal e transferência de arquivos. Um complemento, o **Sistema Multi-Terminal (SMT)**, permitia o uso por vários usuários ao mesmo tempo.

> **Desenvolvimento cruzado.** Usar um computador para produzir programas que vão rodar em outro é prática comum até hoje: aplicativos de celular, por exemplo, são escritos e compilados em computadores de mesa.

## Legado

O SOCO abriu o caminho para os sistemas operacionais seguintes do NCE: o [PLURIX](/evento/plurix-sistema-operacional-tipo-unix-do-nce-ufrj), a partir de 1982, e o [TROPIX](/evento/tropix-sistema-operacional-do-nce-ufrj-para-pcs), nos anos 1990. Junto com o [SOD](/evento/sod-sistema-operacional-da-cobra-para-o-cobra-530), da Cobra, ele forma o primeiro capítulo dos sistemas operacionais feitos no Brasil.

## Linha do tempo

:: Anos 1970 | O NCE desenvolve o Terminal Inteligente, com Intel 8008.
:: 1976–1979 | Desenvolvimento do SOCO, em PLTI, com apoio de um Burroughs B-6700.
:: 1977 | Protótipo do microcomputador POTI, com Intel 8080/Z80.
:: 1982 | O NCE começa o PLURIX.' WHERE slug = 'soco-primeiro-sistema-operacional-do-nce-ufrj';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Autonomia e Soberania Digital: a trajetória dos sistemas operacionais brasileiros no NCE/UFRJ e na Cobra Computadores', 'Gabriel P. Silva; Valéria M. Bastos; José Antonio S. Borges', 'Artigo acadêmico (WICS/CSBC 2026)', 2026, 'https://sol.sbc.org.br/index.php/wics/article/view/43201', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'soco-primeiro-sistema-operacional-do-nce-ufrj' AND f.origem = 'texto' AND f.url = 'https://sol.sbc.org.br/index.php/wics/article/view/43201' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('História dos Sistemas Operacionais', 'José Antonio S. Borges', 'Texto acadêmico (ResearchGate)', NULL, 'https://researchgate.net/publication/390836794_Historia_dos_Sistemas_Operacionais', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'soco-primeiro-sistema-operacional-do-nce-ufrj' AND f.origem = 'texto' AND f.url = 'https://researchgate.net/publication/390836794_Historia_dos_Sistemas_Operacionais' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Intel 8080', 'Wikipedia', 'Enciclopédia', NULL, 'https://en.wikipedia.org/wiki/Intel_8080', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'soco-primeiro-sistema-operacional-do-nce-ufrj' AND f.origem = 'texto' AND f.url = 'https://en.wikipedia.org/wiki/Intel_8080' GROUP BY e.id;

-- sod-sistema-operacional-da-cobra-para-o-cobra-530
UPDATE evento SET texto = '## Um minicomputador projetado no Brasil

A **Cobra Computadores e Sistemas Brasileiros** foi criada nos anos 1970, com participação do Estado, para desenvolver computadores no país. Em 1980, lançou o **Cobra 530**, um minicomputador de 16 bits construído com o processador *bit-slice* AMD 2901 e derivado de pesquisas da USP, que começaram com o [Patinho Feio](/evento/patinho-feio). A Cobra instalou entre 5 e 6 mil unidades da linha, e no início dos anos 1980 os sistemas nacionais chegaram a atender mais da metade do mercado brasileiro, segundo o artigo de Silva, Bastos e Borges.

## O SOD

O Cobra 530 precisava de um sistema operacional próprio. A empresa desenvolveu o **SOD**, baseado no protótipo G-11, da USP:

- **proprietário**, **multiusuário** e **multitarefa**;
- escrito em **linguagem de montagem**, com cerca de **12 mil linhas** de código;
- com suporte às linguagens LPS, LTD, COBOL e FORTRAN;
- com **Firmo Freire** como analista responsável.

[[interativo camadas-so]]

> **Multiusuário em 1980.** Num minicomputador, vários terminais eram ligados à mesma máquina, e o sistema operacional precisava repartir o processador e a memória entre todos, protegendo os dados de cada um. O SOD fazia isso em um equipamento inteiramente projetado no país.

## Uma família de sistemas da Cobra

O SOD não foi o único sistema operacional da empresa. O mesmo artigo de Silva, Bastos e Borges cita dois irmãos, voltados a máquinas menores:

- o **SOM**, sistema em disquete para o **Cobra 300**, lançado em 1979;
- o **SPM**, compatível com o **CP/M 2.2**, o sistema mais popular dos microcomputadores de 8 bits, usado nos anos 1980.

Juntos, mostram uma estratégia comum na reserva de mercado: sistemas próprios para os computadores de maior porte e compatibilidade com padrões internacionais nos micros, para aproveitar os programas já existentes.

> **Sobre a data.** O artigo associa o Cobra 530 a 1980, mas não informa o ano em que o SOD ficou pronto. Por isso o museu apresenta a data como aproximada, sem mês nem dia.

## Contexto

O Cobra 530 e o SOD foram resultado da reserva de mercado para minicomputadores, que depois seria consolidada pela [Lei 7.232](/evento/lei-7-232-politica-nacional-de-informatica). A linha 500 foi muito usada por bancos. A experiência da Cobra com software de sistema levaria, poucos anos depois, ao [SOX](/evento/sox-sistema-operacional-da-cobra-compativel-com-unix), seu sistema compatível com o UNIX.

## Linha do tempo

:: 1972 | O Patinho Feio é apresentado na USP.
:: Anos 1970 | Protótipos G-10 e G-11 na USP.
:: 1979 | O SOM, em disquete, é lançado para o Cobra 300.
:: 1980 | A Cobra lança o Cobra 530, com o sistema SOD (ano aproximado para o sistema).
:: Anos 1980 | O SPM, compatível com o CP/M 2.2, atende os microcomputadores.
:: Anos 1980 | Linha 500 se espalha, sobretudo em bancos.' WHERE slug = 'sod-sistema-operacional-da-cobra-para-o-cobra-530';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Autonomia e Soberania Digital: a trajetória dos sistemas operacionais brasileiros no NCE/UFRJ e na Cobra Computadores', 'Gabriel P. Silva; Valéria M. Bastos; José Antonio S. Borges', 'Artigo acadêmico (WICS/CSBC 2026)', 2026, 'https://sol.sbc.org.br/index.php/wics/article/view/43201', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'sod-sistema-operacional-da-cobra-para-o-cobra-530' AND f.origem = 'texto' AND f.url = 'https://sol.sbc.org.br/index.php/wics/article/view/43201' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('"Yes, o Brasil tem Cobra": uma narrativa não linear da tecnociência em um computador brasileiro', 'Silvia Vaisburd, PESC/COPPE-UFRJ', 'Dissertação de mestrado', NULL, 'https://www.pesc.coppe.ufrj.br/uploadfile/publicacao/750.pdf', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'sod-sistema-operacional-da-cobra-para-o-cobra-530' AND f.origem = 'texto' AND f.url = 'https://www.pesc.coppe.ufrj.br/uploadfile/publicacao/750.pdf' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('O legado do Patinho Feio', 'Revista Pesquisa FAPESP', 'Reportagem', 2022, 'https://revistapesquisa.fapesp.br/o-legado-do-patinho-feio/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'sod-sistema-operacional-da-cobra-para-o-cobra-530' AND f.origem = 'texto' AND f.url = 'https://revistapesquisa.fapesp.br/o-legado-do-patinho-feio/' GROUP BY e.id;

-- sox-sistema-operacional-da-cobra-compativel-com-unix
UPDATE evento SET texto = '## Uma nova linha de computadores

Em meados dos anos 1980, a Cobra projetava uma nova linha de computadores, a **linha X**, e precisava de um sistema operacional para ela. O mercado mundial convergia para o [Unix](/evento/unix), mas licenciar o sistema da AT&T esbarrava nas regras da [Política Nacional de Informática](/evento/lei-7-232-politica-nacional-de-informatica) e no discurso de autonomia tecnológica da época. A empresa decidiu criar um sistema próprio, compatível com o UNIX: o **SOX**.

[[imagem 1]]

## Como foi feito

O SOX foi desenvolvido sob a liderança de **Ivan da Costa Marques**, que assumiu a presidência da Cobra em 1986. Em vez de partir do código da AT&T, a equipe usou como referência a **SVID** (*System V Interface Definition*), a especificação pública de como o UNIX System V deveria se comportar. Segundo o artigo de 2026 sobre os sistemas brasileiros:

- o projeto envolveu cerca de **80 profissionais** e um investimento estimado em **20 milhões de dólares**;
- o sistema tinha cerca de **49 mil linhas** de código, 80% em C e 20% em linguagem de montagem dos processadores Motorola 68000;
- foi lançado como SOX 1 em **1988**.

[[interativo linhagem-unix]]

## A certificação

Em **março de 1989**, o SOX obteve a certificação **X/Open**, por meio da empresa Unisoft. Os autores do artigo o apresentam como o único sistema certificado como UNIX desenvolvido fora dos Estados Unidos naquele momento. O sistema foi licenciado para outras empresas brasileiras, como Itautec, Scopus e Labo.

> **Uma vitória que não durou.** Pouco depois da certificação, ainda em 1989, o governo autorizou a importação do UNIX System V versão 4 da AT&T, e o desenvolvimento do SOX parou. Newton Faller, coordenador do [PLURIX](/evento/plurix-sistema-operacional-tipo-unix-do-nce-ufrj), considerou a decisão um erro. As pesquisas de Marcia Cardoso mostram como o SOX também serviu de argumento no debate político sobre autonomia tecnológica.

## Legado

O SOX mostrou que uma equipe brasileira era capaz de escrever, a partir de especificações, um sistema operacional aceito por um certificador internacional. Seu fim ilustra os dilemas da reserva de mercado: capacidade técnica real, mas dependência de decisões políticas e de escala comercial.

## Linha do tempo

:: 1984 | Começa o projeto de um sistema compatível com UNIX na Cobra.
:: 1986 | Ivan da Costa Marques assume a presidência da Cobra.
:: 1988 | Lançamento do SOX 1.
:: 03/1989 | Certificação X/Open.
:: 1989 | Governo autoriza a importação do UNIX System V R4; o SOX é descontinuado.' WHERE slug = 'sox-sistema-operacional-da-cobra-compativel-com-unix';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Autonomia e Soberania Digital: a trajetória dos sistemas operacionais brasileiros no NCE/UFRJ e na Cobra Computadores', 'Gabriel P. Silva; Valéria M. Bastos; José Antonio S. Borges', 'Artigo acadêmico (WICS/CSBC 2026)', 2026, 'https://sol.sbc.org.br/index.php/wics/article/view/43201', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'sox-sistema-operacional-da-cobra-compativel-com-unix' AND f.origem = 'texto' AND f.url = 'https://sol.sbc.org.br/index.php/wics/article/view/43201' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Uma batalha de Unix-compatíveis brasileiros', 'Marcia de Oliveira Cardoso, Interdisciplinaridade em Revista', 'Artigo acadêmico', NULL, 'https://revistas.hcte.ufrj.br/index.php/interdisciplinaridadeemrevista/article/download/4/11', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'sox-sistema-operacional-da-cobra-compativel-com-unix' AND f.origem = 'texto' AND f.url = 'https://revistas.hcte.ufrj.br/index.php/interdisciplinaridadeemrevista/article/download/4/11' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('A construção de um sistema UNIX-compatível no Brasil: o SOX (1984-1991)', 'Marcia de Oliveira Cardoso, ESOCITE 2008', 'Artigo acadêmico', 2008, 'https://necso.ufrj.br/esocite2008/trabalhos/36033.doc', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'sox-sistema-operacional-da-cobra-compativel-com-unix' AND f.origem = 'texto' AND f.url = 'https://necso.ufrj.br/esocite2008/trabalhos/36033.doc' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('SOX (sistema operacional)', 'Wikipédia', 'Enciclopédia', NULL, 'https://pt.wikipedia.org/wiki/SOX_(sistema_operacional)', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'sox-sistema-operacional-da-cobra-compativel-com-unix' AND f.origem = 'texto' AND f.url = 'https://pt.wikipedia.org/wiki/SOX_(sistema_operacional)' GROUP BY e.id;

-- tl-plus-plus-tlpp-a-evolucao-do-advpl
UPDATE evento SET texto = '## Uma linguagem nova sem abandonar a antiga

Duas décadas depois do lançamento do [ADVPL](/evento/advpl-advanced-protheus-language), a TOTVS enfrentava um problema conhecido de quem mantém sistemas grandes: atrair desenvolvedores acostumados a linguagens modernas sem jogar fora o código que sustentava os sistemas dos clientes.

A resposta, apresentada em **2019**, foi o **TL++** (também escrito **TLPP**, de *TOTVS Language Plus Plus*). Segundo a documentação técnica da TOTVS, é uma linguagem projetada **a partir do ADVPL**: os recursos tradicionais continuam disponíveis, e recursos de outras linguagens vão sendo acrescentados.

> **Quando, exatamente?** Em fevereiro de 2019, o fórum técnico da TOTVS já discutia regras de análise de código para fontes `.tlpp`, e em agosto do mesmo ano parceiros divulgavam o anúncio da nova linguagem. O mês do lançamento oficial não foi confirmado em fonte da própria TOTVS, por isso o museu exibe apenas o ano.

[[imagem 1]]

## ADVPL e TL++ não são a mesma coisa

É comum ver as duas tratadas como nomes diferentes da mesma linguagem. Não são. O TL++ aceita o estilo do ADVPL, mas acrescenta regras e recursos que o ADVPL não tem, e cada fonte declara a que linguagem pertence pela extensão do arquivo:

[[interativo advpl-tlpp]]

As mudanças mais visíveis:

- **Tipagem.** Variáveis, parâmetros e retornos podem ter o tipo declarado, e o compilador passa a apontar incompatibilidades de tipo antes da execução, erros que no ADVPL só apareciam com o programa rodando.
- **Nomes longos.** Até 255 caracteres para variáveis, funções e classes, contra o limite de 10 caracteres dos fontes ADVPL, segundo o TDN.
- **Namespaces.** Rotinas de equipes ou produtos diferentes podem ter o mesmo nome sem conflito.
- **Encapsulamento e orientação a objetos** mais completos, com controle de visibilidade de propriedades e métodos estáticos.
- **Anotações**, usadas por exemplo para publicar uma função como serviço REST, e suporte nativo a **JSON**.
- **Testes automatizados.** O PROBAT, ferramenta nativa do núcleo do TL++, cria e executa testes; para testar um fonte ADVPL, o teste precisa ser escrito em TL++.

```tlpp Exemplo do TDN: nomes longos (trecho)
#include ''tlpp-core.th''

Function u_teste_de_nome_longo()
  local variavel_com_nome_longo_1
  local variavel_com_nome_longo_2
  variavel_com_nome_longo_1 := ''var1''
  // ...
Return
```

```tlpp Exemplo didático: namespace e tipos declarados
#include ''tlpp-core.th''

namespace museu.exemplos

Function u_saudacao(cNome as character) as character
  Local cTexto as character
  cTexto := "Olá, " + cNome
Return cTexto
```

O segundo exemplo foi escrito para o museu, com a sintaxe de tipos e namespaces descrita na documentação; o primeiro é reproduzido da página do TDN sobre nomes longos.

## Convivência com o código existente

A regra definida pela TOTVS é de convivência: produtos já feitos em ADVPL **não precisam ser migrados**, e fontes novos são orientados a ser escritos em TL++. As duas linguagens rodam no mesmo servidor de aplicação e no mesmo repositório. Um fonte ADVPL pode chamar uma função TL++ de nome longo pela função `tlpp.call()`.

Com o servidor de aplicação de codinome **Harpia** (versão 20.3, associado ao release 12.1.33 do Protheus), a camada **REST 2.0**, escrita em TL++, passou a substituir o REST anterior em ADVPL, segundo consultorias do ecossistema.

## O TL++ hoje

O TL++ é a base das partes mais novas do ecossistema TOTVS. A nova interface do [Protheus](/evento/do-siga-advanced-ao-erp-protheus), anunciada em 2020, tem *front-end* em Angular com a biblioteca PO UI e *back-end* REST que aceita tanto as APIs tradicionais em ADVPL quanto as novas em TL++.

[[imagem 2]]

## Por que está no museu

A passagem do ADVPL para o TL++ mostra como uma linguagem envelhece e se renova dentro de um produto vivo: em vez de uma ruptura, uma evolução gradual que preserva o investimento dos clientes. O mesmo dilema apareceu, em outra escala, na passagem do C para o C++ e na evolução do [Java](/evento/java), que também acrescentaram recursos sem quebrar o código antigo.

## Linha do tempo

:: 1999 | Lançamento do ADVPL.
:: 2019 | O TL++ é apresentado como evolução do ADVPL.
:: 2020 | Nova interface do Protheus em Angular com back-end REST em ADVPL e TL++.
:: 2021 | Servidor de aplicação Harpia e REST 2.0 em TL++.' WHERE slug = 'tl-plus-plus-tlpp-a-evolucao-do-advpl';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('TLPP x AdvPL', 'TOTVS Development Network (TDN)', 'Documentação técnica', NULL, 'https://tdn.totvs.com/display/tec/TLPP+x+AdvPL', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'tl-plus-plus-tlpp-a-evolucao-do-advpl' AND f.origem = 'texto' AND f.url = 'https://tdn.totvs.com/display/tec/TLPP+x+AdvPL' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Nomes longos (TLPP)', 'TOTVS Development Network (TDN)', 'Documentação técnica', NULL, 'https://tdn.totvs.com/display/tec/Nomes+longos', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'tl-plus-plus-tlpp-a-evolucao-do-advpl' AND f.origem = 'texto' AND f.url = 'https://tdn.totvs.com/display/tec/Nomes+longos' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('PROBAT: testes em TLPP', 'TOTVS Development Network (TDN)', 'Documentação técnica', NULL, 'https://tdn.totvs.com/display/tec/PROBAT', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'tl-plus-plus-tlpp-a-evolucao-do-advpl' AND f.origem = 'texto' AND f.url = 'https://tdn.totvs.com/display/tec/PROBAT' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Nova interface do Protheus com PO UI', 'TOTVS (TDN)', 'Documentação técnica', 2020, 'https://tdn.totvs.com/display/framework/Nova+interface+do+Protheus+com+PO+UI', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'tl-plus-plus-tlpp-a-evolucao-do-advpl' AND f.origem = 'texto' AND f.url = 'https://tdn.totvs.com/display/framework/Nova+interface+do+Protheus+com+PO+UI' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Nova linguagem TL++', 'Ethosx', 'Notícia de parceiro', 2019, 'https://ethosx.com/nova-linguagem-tl/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'tl-plus-plus-tlpp-a-evolucao-do-advpl' AND f.origem = 'texto' AND f.url = 'https://ethosx.com/nova-linguagem-tl/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('TOTVS CodeAnalysis – Regra do TL++', 'Fórum TOTVS Developers', 'Fórum técnico', 2019, 'https://devforum.totvs.com.br/465-totvs-codeanalysis---regra-do-tl', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'tl-plus-plus-tlpp-a-evolucao-do-advpl' AND f.origem = 'texto' AND f.url = 'https://devforum.totvs.com.br/465-totvs-codeanalysis---regra-do-tl' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Binário Harpia – ERP Protheus', '2F Consultoria', 'Artigo técnico', 2021, 'https://www.2fconsultoria.com.br/2021/10/binario-harpia-erp-protheus-totvs/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'tl-plus-plus-tlpp-a-evolucao-do-advpl' AND f.origem = 'texto' AND f.url = 'https://www.2fconsultoria.com.br/2021/10/binario-harpia-erp-protheus-totvs/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('AdvPL – As vantagens de se manter uma linguagem proprietária', 'Ricardo Mansano, TOTVS Developers', 'Apresentação técnica', 2020, 'https://speakerdeck.com/totvsdevelopers/advpl-as-vantagens-de-se-manter-uma-linguagem-proprietaria', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'tl-plus-plus-tlpp-a-evolucao-do-advpl' AND f.origem = 'texto' AND f.url = 'https://speakerdeck.com/totvsdevelopers/advpl-as-vantagens-de-se-manter-uma-linguagem-proprietaria' GROUP BY e.id;

-- transformer-attention-is-all-you-need
UPDATE evento SET texto = '## Ler uma frase palavra por palavra

Até meados dos anos 2010, as redes neurais que processavam linguagem, como as usadas em tradução automática, liam o texto **em sequência**, uma palavra depois da outra, com arquiteturas chamadas recorrentes. Isso tinha dois problemas: era difícil relacionar palavras distantes na frase, e o processamento não podia ser dividido entre muitos processadores ao mesmo tempo, o que tornava o treinamento lento.

## O artigo de 2017

Em **12 de junho de 2017**, oito pesquisadores, a maioria do Google, publicaram o artigo **"Attention Is All You Need"** ("atenção é tudo de que você precisa"), apresentado no mesmo ano na conferência NeurIPS. Ele propôs uma arquitetura chamada **Transformer**, que dispensava a leitura sequencial e se baseava inteiramente em um mecanismo de **atenção**.

[[imagem 1]]

## O que é atenção

No mecanismo de **autoatenção**, cada palavra da frase "olha" para todas as outras ao mesmo tempo e calcula o quanto cada uma é relevante para entendê-la. Na frase "o robô pegou a caixa porque ela era leve", é a atenção que ajuda o modelo a relacionar "ela" a "caixa". Como todas as palavras são processadas em paralelo, o treinamento aproveita melhor as placas gráficas.

[[interativo atencao]]

O artigo testou o Transformer em tradução do inglês para o alemão e para o francês e obteve resultados melhores que os de sistemas anteriores, com um custo de treinamento menor.

> **Uma ideia de tradução que foi muito além.** O artigo tratava de tradução automática. Os próprios autores sugeriam aplicar a arquitetura a outros problemas, mas dificilmente previam que ela se tornaria a base de quase todos os grandes modelos de linguagem.

## Legado

O Transformer foi adotado rapidamente. Em 2018 surgiram o BERT, do Google, e o primeiro GPT, da OpenAI, ambos baseados nele. A arquitetura passou a ser usada também para imagens, áudio e código. Os grandes modelos de linguagem atuais, como os do [ChatGPT](/evento/lancamento-do-chatgpt), e os modelos brasileiros [Sabiá, da Maritaca AI](/evento/maritalk-e-sabia-maritaca-ai), e [Amazônia IA](/evento/amazonia-ia-widelabs), descendem dessa proposta.

## Linha do tempo

:: 12/06/2017 | Publicação de "Attention Is All You Need" no arXiv.
:: 12/2017 | Apresentação na conferência NeurIPS.
:: 2018 | BERT e GPT, primeiros modelos de grande impacto baseados no Transformer.
:: 30/11/2022 | Lançamento do ChatGPT.' WHERE slug = 'transformer-attention-is-all-you-need';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Attention Is All You Need', 'Ashish Vaswani; Noam Shazeer; Niki Parmar; Jakob Uszkoreit; Llion Jones; Aidan N. Gomez; Łukasz Kaiser; Illia Polosukhin', 'Artigo científico (arXiv; NeurIPS 2017)', 2017, 'https://arxiv.org/abs/1706.03762', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'transformer-attention-is-all-you-need' AND f.origem = 'texto' AND f.url = 'https://arxiv.org/abs/1706.03762' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Transformer (deep learning architecture)', 'Wikipedia', 'Enciclopédia', NULL, 'https://en.wikipedia.org/wiki/Transformer_(deep_learning_architecture)', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'transformer-attention-is-all-you-need' AND f.origem = 'texto' AND f.url = 'https://en.wikipedia.org/wiki/Transformer_(deep_learning_architecture)' GROUP BY e.id;

-- tropix-sistema-operacional-do-nce-ufrj-para-pcs
UPDATE evento SET texto = '## Do supermicro ao PC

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
:: Anos 1990 | Distribuição sob a licença GNU GPL.' WHERE slug = 'tropix-sistema-operacional-do-nce-ufrj-para-pcs';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Autonomia e Soberania Digital: a trajetória dos sistemas operacionais brasileiros no NCE/UFRJ e na Cobra Computadores', 'Gabriel P. Silva; Valéria M. Bastos; José Antonio S. Borges', 'Artigo acadêmico (WICS/CSBC 2026)', 2026, 'https://sol.sbc.org.br/index.php/wics/article/view/43201', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'tropix-sistema-operacional-do-nce-ufrj-para-pcs' AND f.origem = 'texto' AND f.url = 'https://sol.sbc.org.br/index.php/wics/article/view/43201' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Ícones da Computação', 'NCE/UFRJ', 'Página institucional', NULL, 'https://memoria.nce.ufrj.br/icones-da-computacao/', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'tropix-sistema-operacional-do-nce-ufrj-para-pcs' AND f.origem = 'texto' AND f.url = 'https://memoria.nce.ufrj.br/icones-da-computacao/' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('tropix-kernel (código-fonte)', 'Unix History, GitHub', 'Repositório de código', NULL, 'https://github.com/unix-history/tropix-kernel', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'tropix-sistema-operacional-do-nce-ufrj-para-pcs' AND f.origem = 'texto' AND f.url = 'https://github.com/unix-history/tropix-kernel' GROUP BY e.id;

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

-- univac-120-em-sao-paulo-1957
UPDATE evento SET texto = '## Contas de água em cartões perfurados

Nos anos 1950, a cidade de São Paulo crescia rapidamente, e com ela o número de contas de água a calcular e emitir todo mês. Em 1957, o **Departamento de Águas e Esgotos (DAE)** colocou em operação um **Univac 120**, da Remington Rand, para modernizar esse serviço de cobrança. Uma reportagem de *O Estado de S. Paulo* de 27 de julho de 1957 registrou o início do funcionamento da máquina.

[[imagem 1]]

## Calculadora ou computador?

O Univac 120 pertencia à família **Remington Rand 409**, projetada em 1949 e vendida em dois modelos, o Univac 60 (1952) e o Univac 120 (1953). Era uma máquina eletrônica, com válvulas, mas o "programa" não ficava guardado na memória: era montado fisicamente, ligando fios em um **painel de conexões** (*plugboard*), como nas máquinas de cartões perfurados que os clientes da Remington já conheciam. Os dados entravam e saíam em cartões.

Por isso, embora as fontes brasileiras costumem chamá-lo de "primeiro computador do Brasil", tecnicamente ele está mais perto de uma **calculadora eletrônica de cartões perfurados** do que de um computador de programa armazenado, como o descrito no [relatório do EDVAC](/evento/first-draft-of-a-report-on-the-edvac).

> **Divergências nas fontes.** A revista da USP diz que a máquina foi comprada pelo governo do estado de São Paulo; o artigo de Pereira e Marinho fala em prefeitura. O mesmo artigo informa que o exemplar importado tinha apenas 40 das 120 posições de memória do modelo completo e que o preço subiu de 100 mil para 240 mil dólares.

## O começo de uma lista

O Univac 120 abre a lista das primeiras máquinas eletrônicas de processamento de dados no país. Em 1959, a Anderson Clayton instalou um IBM RAMAC 305 no setor privado; em 1960, a PUC-Rio recebeu o [B-205](/evento/b-205-na-puc-rio), o primeiro computador em uma universidade brasileira; no mesmo ano, o IBGE trouxe um Univac 1105 para o Censo de 1960. Poucos anos depois, bancos como o [Bradesco](/evento/bradesco-adota-o-ibm-1401) também passaram a automatizar suas operações.

## Por que importa

O caso mostra que a informática chegou ao Brasil primeiro pela administração pública e pelos serviços de massa, como a cobrança de água, antes de chegar às universidades. Mostra também como o título de "primeiro computador" depende da definição usada, uma discussão que vale para a história da computação no mundo todo.

## Linha do tempo

:: 1949 | A Remington Rand projeta a família 409.
:: 1953 | Lançamento do modelo Univac 120.
:: 27/07/1957 | Reportagem registra o início da operação no DAE, em São Paulo.
:: 1960 | Chega o B-205 à PUC-Rio, primeiro computador em uma universidade brasileira.' WHERE slug = 'univac-120-em-sao-paulo-1957';
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Sessenta anos de Tecnologia da Informação na USP', 'Universidade de São Paulo', 'Revista institucional', 2025, 'https://www.eesc.usp.br/informatica-admin/wp-content/uploads/2026/02/Revista_60_Anos_TI_USP.pdf', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'univac-120-em-sao-paulo-1957' AND f.origem = 'texto' AND f.url = 'https://www.eesc.usp.br/informatica-admin/wp-content/uploads/2026/02/Revista_60_Anos_TI_USP.pdf' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('O Cérebro eletrônico do IBGE: análise sobre os impactos da importação de um computador eletrônico para a realização do Censo de 1960', 'Lucas de Almeida Pereira; Maria Gabriela S. M. C. Marinho', 'Artigo acadêmico (CLEI/SHIALC 2014)', 2014, 'https://clei.org/site/wp-content/uploads/2022/11/proceedingsSHIALC2014.pdf', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'univac-120-em-sao-paulo-1957' AND f.origem = 'texto' AND f.url = 'https://clei.org/site/wp-content/uploads/2022/11/proceedingsSHIALC2014.pdf' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('How to Harness the Profit-Power of Electronics: The Remington Rand Univac 120 Punched Card Computer', 'Sperry Rand Corporation', 'Folheto comercial (acervo do Computer History Museum)', 1956, 'https://archive.computerhistory.org/resources/text/Remington_Rand/UNIVAC.120.1956.102646210.pdf', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'univac-120-em-sao-paulo-1957' AND f.origem = 'texto' AND f.url = 'https://archive.computerhistory.org/resources/text/Remington_Rand/UNIVAC.120.1956.102646210.pdf' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Remington Rand UNIVAC 120 advertisement', 'Computer History Museum', 'Acervo de museu', NULL, 'https://www.computerhistory.org/revolution/early-computer-companies/5/107/459', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'univac-120-em-sao-paulo-1957' AND f.origem = 'texto' AND f.url = 'https://www.computerhistory.org/revolution/early-computer-companies/5/107/459' GROUP BY e.id;
INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES ('Memórias da história da computação brasileira (apresentação)', 'Jayme Luiz Szwarcfiter, PESC/COPPE-UFRJ', 'Apresentação acadêmica', 2015, 'https://pesc.coppe.ufrj.br/semana/2015/slides/slides_jayme.pdf', DATE '2026-11-27', 'texto');
INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f WHERE e.slug = 'univac-120-em-sao-paulo-1957' AND f.origem = 'texto' AND f.url = 'https://pesc.coppe.ufrj.br/semana/2015/slides/slides_jayme.pdf' GROUP BY e.id;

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

O Unix deu origem a uma família inteira de sistemas. No Brasil, nos anos 1980, surgiram sistemas compatíveis desenvolvidos no país, como o PLURIX, do NCE/UFRJ, e o SOX, da Cobra. O [Linux](/evento/linux), criado em 1991, também segue o modelo do Unix.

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

O primeiro modelo, a **UE96**, tinha processador Intel 386SX de 40 MHz e 2 MB de memória. A expansão foi gradual: em **1998**, a votação eletrônica chegou a **537 municípios**, e em **2000**, pela primeira vez, todo o eleitorado votou eletronicamente. O dia exato da primeira votação de 1996 aparece de formas diferentes nas fontes regionais, por isso o museu registra apenas o ano.

[[imagem 1]]

## Um computador que muda a cada eleição

[[imagem 2]]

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

INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://raw.githubusercontent.com/totvs/tds-vscode/a2e9f168644412f145809d1be7b709c94985a052/docs/dss/hover-show-symbol.png', 'Programa ADVPL aberto no TOTVS Developer Studio for VS Code; a janela flutuante mostra a definição de uma static function. Captura publicada pela TOTVS em 2024 na documentação da extensão: registro atual, não da época do lançamento da linguagem.', 'Editor de código com um programa ADVPL e uma janela com a definição de uma função', 'TOTVS, tds-vscode (GitHub), Apache 2.0', 'Apache License 2.0 (licença do repositório)', 'https://github.com/totvs/tds-vscode/blob/a2e9f168644412f145809d1be7b709c94985a052/docs/dss/hover-show-symbol.png', 1, FALSE, id FROM evento WHERE slug = 'advpl-advanced-protheus-language';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://live.staticflickr.com/65535/53883346033_8d68ff1be2_b.jpg', 'Audiência com Nelson Leoni, CEO da WideLabs, no gabinete da ministra da Ciência, Tecnologia e Inovação, em Brasília, em 26/07/2024, quatro dias antes do anúncio da Amazônia IA.', 'Reunião em torno de uma mesa de gabinete, com a bandeira do Brasil e um painel com a palavra Brasil ao fundo', 'Luara Baggi/Ascom MCTI (Flickr), CC BY 2.0', 'CC BY 2.0', 'https://www.flickr.com/photos/sintonizemcti/53883346033/', 1, FALSE, id FROM evento WHERE slug = 'amazonia-ia-widelabs';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/6/6c/Line_at_Apple_Store_in_NYC.jpg/1280px-Line_at_Apple_Store_in_NYC.jpg', 'Fila em frente a uma loja da Apple na Quinta Avenida, em Nova York, para comprar o iPhone 3G, que chegou junto com a App Store em julho de 2008.', 'Longa fila de pessoas na calçada em frente a uma loja', 'Rob DiCaterino (Wikimedia Commons), CC BY 2.0', 'CC BY 2.0', 'https://commons.wikimedia.org/wiki/File:Line_at_Apple_Store_in_NYC.jpg', 1, FALSE, id FROM evento WHERE slug = 'app-store';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/0/08/Datatron_205_computer.jpg/1280px-Datatron_205_computer.jpg', 'Um Datatron 205, o mesmo modelo instalado na PUC-Rio em 1960, em uso no Serviço Geológico dos Estados Unidos.', 'Sala com armários de um computador antigo, console com painel de luzes e uma máquina de escrever', 'U.S. Geological Survey', 'Domínio público', 'https://commons.wikimedia.org/wiki/File:Datatron_205_computer.jpg', 1, FALSE, id FROM evento WHERE slug = 'b-205-na-puc-rio';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/e/ec/IBM_1130_in_Bletchley_Park.jpg/1280px-IBM_1130_in_Bletchley_Park.jpg', 'Um IBM 1130 exposto em Bletchley Park, na Inglaterra. Era um computador deste modelo que o ITA usava no fim dos anos 1960.', 'Computador de mesa com painel, teclado e periféricos em uma sala de museu', 'Martin Skøtt (Wikimedia Commons), CC BY-SA 2.0', 'CC BY-SA 2.0', 'https://commons.wikimedia.org/wiki/File:IBM_1130_in_Bletchley_Park.jpg', 1, FALSE, id FROM evento WHERE slug = 'basic-para-o-ibm-1130-ita';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/8/8a/Submarino_logo.svg/1280px-Submarino_logo.svg.png', 'Logotipo do Submarino em versão de 2007. A loja, lançada em novembro de 1999, foi criada a partir da Booknet.', 'Logotipo com a palavra submarino em letras pretas e bolhas azuis', 'B2W / Wikimedia Commons', 'Domínio público (logotipo simples, segundo o Wikimedia Commons); marca registrada', 'https://commons.wikimedia.org/wiki/File:Submarino_logo.svg', 1, FALSE, id FROM evento WHERE slug = 'booknet-primeira-loja-virtual-brasileira';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://upload.wikimedia.org/wikipedia/commons/c/cb/BRL61-IBM_1401.jpg', 'Um IBM 1401, o modelo que o Bradesco comprou em 1962, em foto do levantamento de computadores do Exército dos EUA de 1961.', 'Sala com unidades de um computador IBM: console, leitora de cartões e impressora', 'U.S. Army / Ballistic Research Laboratory', 'Domínio público (obra do governo dos EUA)', 'https://commons.wikimedia.org/wiki/File:BRL61-IBM_1401.jpg', 1, FALSE, id FROM evento WHERE slug = 'bradesco-adota-o-ibm-1401';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://upload.wikimedia.org/wikipedia/commons/e/ea/Hollerith_Punched_Card.jpg', 'Cartão no formato criado por Herman Hollerith: cada posição perfurada registra uma característica da pessoa recenseada.', 'Cartão de papel retangular com fileiras de furos redondos', 'Autor desconhecido / Library of Congress', 'Domínio público', 'https://commons.wikimedia.org/wiki/File:Hollerith_Punched_Card.jpg', 1, FALSE, id FROM evento WHERE slug = 'censo-brasileiro-com-cartoes-perfurados';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://upload.wikimedia.org/wikipedia/commons/e/e9/IBM_1620_Model_1.jpg', 'Um IBM 1620 Model 1 em funcionamento no Computer History Museum. Foi um computador deste modelo que a USP comprou em 1962.', 'Console de computador com painel de luzes e uma máquina de escrever acoplada', 'RTC (Wikimedia Commons), CC BY-SA 3.0', 'CC BY-SA 3.0 / GFDL', 'https://commons.wikimedia.org/wiki/File:IBM_1620_Model_1.jpg', 1, FALSE, id FROM evento WHERE slug = 'cescem-vestibular-processado-por-computador-na-usp';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/a/ad/Commodore_Grace_M._Hopper%2C_USN_%28covered%29.jpg/1280px-Commodore_Grace_M._Hopper%2C_USN_%28covered%29.jpg', 'Grace Hopper em 1984. Consultora técnica do comitê do COBOL, ela criou antes o FLOW-MATIC, que influenciou a linguagem.', 'Retrato oficial de uma mulher idosa em uniforme da Marinha dos EUA', 'U.S. Navy / James S. Davis', 'Domínio público (obra do governo dos EUA)', 'https://commons.wikimedia.org/wiki/File:Commodore_Grace_M._Hopper,_USN_(covered).jpg', 1, FALSE, id FROM evento WHERE slug = 'cobol-codasyl';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/7/72/IBM_1130_TNMOC-CP.jpg/1280px-IBM_1130_TNMOC-CP.jpg', 'Um IBM 1130 em funcionamento no National Museum of Computing, na Inglaterra. A dissertação de 1971 tratava de um compilador SNOBOL para esse modelo de computador.', 'Computador de mesa com console de luzes, máquina de escrever e leitora de cartões', 'BadgersCP (Wikimedia Commons), CC0', 'CC0', 'https://commons.wikimedia.org/wiki/File:IBM_1130_TNMOC-CP.jpg', 1, FALSE, id FROM evento WHERE slug = 'compilador-snobol-para-o-ibm-1130-coppe-ufrj';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/a/af/Conectiva_Linux_3.0.jpg/1280px-Conectiva_Linux_3.0.jpg', 'CD de instalação do Conectiva Linux Guarani 3.0, lançado em 1998.', 'CD prateado com a marca Conectiva Linux e o nome Guarani', 'Esan br / Wikimedia Commons, CC BY-SA 4.0', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:Conectiva_Linux_3.0.jpg', 1, FALSE, id FROM evento WHERE slug = 'conectiva-linux';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://upload.wikimedia.org/wikipedia/commons/5/55/Peternaur.JPG', 'Peter Naur, que editou com Brian Randell o relatório da conferência de 1968.', 'Retrato de homem idoso de cabelos brancos', 'Eriktj / Wikimedia Commons, CC BY-SA 3.0', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:Peternaur.JPG', 1, FALSE, id FROM evento WHERE slug = 'conferencia-da-otan-sobre-engenharia-de-software';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://upload.wikimedia.org/wikipedia/commons/f/f0/FriedrichLBauer29-05-1995.jpg', 'Friedrich L. Bauer em 1995. Professor alemão, participou da organização da conferência e é associado à difusão do termo engenharia de software.', 'Homem de terno conversando em uma reunião', 'Rolf Kickuth / Wikimedia Commons, CC BY-SA 4.0', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:FriedrichLBauer29-05-1995.jpg', 2, FALSE, id FROM evento WHERE slug = 'conferencia-da-otan-sobre-engenharia-de-software';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/0/0f/IBM_1130_at_CHM.agr.JPG/1280px-IBM_1130_at_CHM.agr.JPG', 'Um IBM 1130 preservado no Computer History Museum. Foi em uma máquina deste modelo que o COPPEFOR rodava na COPPE/UFRJ.', 'Computador de mesa com console, máquina de escrever e unidade de disco', 'ArnoldReinhold (Wikimedia Commons), CC BY-SA 3.0', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:IBM_1130_at_CHM.agr.JPG', 1, FALSE, id FROM evento WHERE slug = 'coppefor-compilador-fortran-residente-da-coppe-ufrj';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/c/c0/Demi_Getschko_Abrint_2018.jpg/1280px-Demi_Getschko_Abrint_2018.jpg', 'Demi Getschko em 2018. Engenheiro que participou da primeira conexão da FAPESP à internet, dirige o NIC.br, braço executivo do CGI.br.', 'Homem de cabelos grisalhos falando em um evento', 'Moretti / Wikimedia Commons, CC BY-SA 4.0', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:Demi_Getschko_Abrint_2018.jpg', 1, FALSE, id FROM evento WHERE slug = 'criacao-do-comite-gestor-da-internet-no-brasil-cgi-br';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/e/ea/Pr%C3%A9dio_da_Receita_Federal.JPG/1280px-Pr%C3%A9dio_da_Receita_Federal.JPG', 'Prédio da Receita Federal em Porto Alegre, conhecido como Chocolatão, em 2013.', 'Edifício alto de fachada marrom', 'Paulo rsmenezes / Wikimedia Commons, CC BY-SA 3.0 BR', 'CC BY-SA 3.0 BR', 'https://commons.wikimedia.org/wiki/File:Pr%C3%A9dio_da_Receita_Federal.JPG', 1, FALSE, id FROM evento WHERE slug = 'declaracao-do-irpf-pela-internet';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/4/49/TOTVS_pos.jpg/1280px-TOTVS_pos.jpg', 'Logotipo da TOTVS, nome adotado em 2005 pela empresa que desenvolve a linha Protheus, em versão cedida pela própria empresa ao Wikimedia Commons em 2014.', 'Logotipo com um símbolo circular azul e a palavra TOTVS', 'TOTVS / Wikimedia Commons, CC BY-SA 3.0', 'CC BY-SA 3.0, com autorização da empresa registrada no Wikimedia Commons (VRT, ticket 2014040810022241); marca registrada', 'https://commons.wikimedia.org/wiki/File:TOTVS_pos.jpg', 1, FALSE, id FROM evento WHERE slug = 'do-siga-advanced-ao-erp-protheus';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/4/46/518392245AG185_TechCrunch_D_-_Solomon_Hykes.jpg/1280px-518392245AG185_TechCrunch_D_-_Solomon_Hykes.jpg', 'Solomon Hykes, criador do Docker, no TechCrunch Disrupt Europe, em Londres, em 2014.', 'Homem falando em um palco de conferência', 'TechCrunch / Wikimedia Commons, CC BY 2.0', 'CC BY 2.0', 'https://commons.wikimedia.org/wiki/File:518392245AG185_TechCrunch_D_-_Solomon_Hykes.jpg', 1, FALSE, id FROM evento WHERE slug = 'docker';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://upload.wikimedia.org/wikipedia/commons/3/3b/Two_women_operating_ENIAC.gif', 'Betty Jennings (à esquerda) e Frances Bilas no painel de controle do ENIAC: o programa era montado em cabos e chaves.', 'Duas mulheres diante de painéis com chaves e cabos do ENIAC', 'U.S. Army Photo', 'Domínio público (obra do governo dos EUA)', 'https://commons.wikimedia.org/wiki/File:Two_women_operating_ENIAC.gif', 1, FALSE, id FROM evento WHERE slug = 'first-draft-of-a-report-on-the-edvac';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/1/17/Edvac.jpg/1280px-Edvac.jpg', 'O EDVAC instalado no Ballistic Research Laboratory: o programa passava a ficar na memória, junto com os dados.', 'Armários de um computador antigo enfileirados numa sala, com um operador', 'U.S. Army Photo', 'Domínio público (obra do governo dos EUA)', 'https://commons.wikimedia.org/wiki/File:Edvac.jpg', 2, FALSE, id FROM evento WHERE slug = 'first-draft-of-a-report-on-the-edvac';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/5/58/FortranCardPROJ039.agr.jpg/1280px-FortranCardPROJ039.agr.jpg', 'Cartão perfurado com uma linha de um programa FORTRAN: cada linha do programa ocupava um cartão.', 'Cartão retangular com texto impresso no topo e colunas de furos retangulares', 'Arnold Reinhold (Wikimedia Commons)', 'CC BY-SA 2.5', 'https://commons.wikimedia.org/wiki/File:FortranCardPROJ039.agr.jpg', 1, FALSE, id FROM evento WHERE slug = 'fortran';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://upload.wikimedia.org/wikipedia/commons/8/80/Jamile_Sabatini-Marques_no_ABES_Summit.jpg', 'Jamile Sabatini-Marques, diretora de inovação da ABES, no ABES Summit de 30/10/2024. Foto do arquivo institucional da associação: registro atual, não da fundação, em 1986.', 'Mulher de cabelos curtos e blazer claro, de braços cruzados, diante de um painel da ABES', 'ABES / Wikimedia Commons, CC BY-SA 4.0', 'CC BY-SA 4.0, com autorização da associação registrada no Wikimedia Commons (VRT, ticket 2026062610009366)', 'https://commons.wikimedia.org/wiki/File:Jamile_Sabatini-Marques_no_ABES_Summit.jpg', 1, FALSE, id FROM evento WHERE slug = 'fundacao-da-abes';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://upload.wikimedia.org/wikipedia/commons/0/08/La%C3%A9rcio_Cosentino.png', 'Laércio Cosentino, cofundador da Microsiga e então presidente da TOTVS, em painel sobre transformação digital na ABES Conference, em São Paulo, em 20/08/2018.', 'Homem de terno falando ao microfone em um painel', 'CDTV (Convergência Digital) / YouTube, CC BY 3.0', 'CC BY 3.0 (licença de atribuição Creative Commons marcada no vídeo do YouTube)', 'https://commons.wikimedia.org/wiki/File:La%C3%A9rcio_Cosentino.png', 1, FALSE, id FROM evento WHERE slug = 'fundacao-da-microsiga-futura-totvs';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://upload.wikimedia.org/wikipedia/commons/1/1b/Ernesto_Haberkorn.png', 'Ernesto Haberkorn, fundador da SIGA e cofundador da Microsiga.', 'Retrato de homem idoso', 'Andersonop (Wikimedia Commons), CC0', 'CC0', 'https://commons.wikimedia.org/wiki/File:Ernesto_Haberkorn.png', 2, FALSE, id FROM evento WHERE slug = 'fundacao-da-microsiga-futura-totvs';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/8/8c/UFRJ-Praia_Vermelha.jpg/1280px-UFRJ-Praia_Vermelha.jpg', 'O antigo campus da Universidade do Brasil, hoje UFRJ, na Praia Vermelha. A SBC funcionou por duas décadas em uma casa desse campus, na avenida Venceslau Brás.', 'Prédio histórico de uma universidade com fachada clássica', 'Fulviusbsas (Wikimedia Commons), domínio público', 'Domínio público', 'https://commons.wikimedia.org/wiki/File:UFRJ-Praia_Vermelha.jpg', 1, FALSE, id FROM evento WHERE slug = 'fundacao-da-sociedade-brasileira-de-computacao-sbc';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/5/5c/David_V%C3%A9lez.jpg/1280px-David_V%C3%A9lez.jpg', 'David Vélez, cofundador e presidente-executivo do Nubank, em foto de 2021.', 'Retrato de homem de camisa sorrindo', 'Nubank / Wikimedia Commons, CC BY-SA 4.0', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:David_V%C3%A9lez.jpg', 1, FALSE, id FROM evento WHERE slug = 'fundacao-do-nubank';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/2/26/IBM_1620.jpg/1280px-IBM_1620.jpg', 'Console de um IBM 1620 preservado, em foto de 2009. Era deste modelo o computador do Centro de Cálculo Numérico da USP, onde Setzer trabalhou.', 'Painel frontal de computador bege com fileiras de lâmpadas, chaves e um mostrador', 'Todd Dailey / Wikimedia Commons, CC BY-SA 2.0', 'CC BY-SA 2.0', 'https://commons.wikimedia.org/wiki/File:IBM_1620.jpg', 1, FALSE, id FROM evento WHERE slug = 'fusp-compilador-fortran-de-valdemar-setzer-na-usp';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://upload.wikimedia.org/wikipedia/commons/5/52/IBM_1620_data_processing_machine_on_display%2C_Seattle_World%27s_Fair%2C_1962.jpg', 'Um IBM 1620 em demonstração na Feira Mundial de Seattle, em 1962, o ano em que a USP comprou o seu: o computador simulava o quique de uma bola, e um plotter traçava o resultado.', 'Foto em preto e branco de um homem diante do console de um computador, com um plotter ao lado', 'Roger Dudley / IMLS Digital Collections & Content, CC BY 2.0', 'CC BY 2.0', 'https://commons.wikimedia.org/wiki/File:IBM_1620_data_processing_machine_on_display,_Seattle_World%27s_Fair,_1962.jpg', 2, FALSE, id FROM evento WHERE slug = 'fusp-compilador-fortran-de-valdemar-setzer-na-usp';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/e/e6/Redegoverno.gov.br_-_Ci%C3%AAncia_e_Tecnologia_%282002-02-05%29.png/1280px-Redegoverno.gov.br_-_Ci%C3%AAncia_e_Tecnologia_%282002-02-05%29.png', 'O portal Rede Governo em fevereiro de 2002, antecessor dos portais de serviços do governo federal.', 'Página web antiga com menus e lista de serviços do governo', 'Governo do Brasil (Wikimedia Commons), domínio público', 'Domínio público (segundo o Wikimedia Commons)', 'https://commons.wikimedia.org/wiki/File:Redegoverno.gov.br_-_Ci%C3%AAncia_e_Tecnologia_%282002-02-05%29.png', 1, FALSE, id FROM evento WHERE slug = 'gov-br-portal-unico-do-governo-federal';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/6/68/Gov.br_-_Ci%C3%AAncia_e_Tecnologia_%282025-11-20%29.png/1280px-Gov.br_-_Ci%C3%AAncia_e_Tecnologia_%282025-11-20%29.png', 'O portal gov.br em novembro de 2025, numa página de serviços de ciência e tecnologia.', 'Página web moderna do gov.br com barra superior e lista de serviços', 'Governo do Brasil (Wikimedia Commons), domínio público', 'Domínio público (segundo o Wikimedia Commons)', 'https://commons.wikimedia.org/wiki/File:Gov.br_-_Ci%C3%AAncia_e_Tecnologia_%282025-11-20%29.png', 2, FALSE, id FROM evento WHERE slug = 'gov-br-portal-unico-do-governo-federal';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/7/7a/Modem-usr-courier-v34-front-online.jpg/1280px-Modem-usr-courier-v34-front-online.jpg', 'Modem analógico US Robotics Courier V.34, do tipo usado no acesso discado à internet em meados dos anos 1990.', 'Modem de mesa com luzes indicadoras acesas no painel frontal', 'Bortzmeyer / Wikimedia Commons, CC BY-SA 3.0', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:Modem-usr-courier-v34-front-online.jpg', 1, FALSE, id FROM evento WHERE slug = 'inicio-da-internet-comercial-no-brasil';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/1/14/James_Gosling_2008.jpg/1280px-James_Gosling_2008.jpg', 'James Gosling, que liderou a criação do Java na Sun Microsystems, em 2008.', 'Retrato de um homem de barba e óculos sorrindo', 'Peter Campbell (Wikimedia Commons), CC BY-SA 3.0', 'CC BY-SA 3.0 / GFDL', 'https://commons.wikimedia.org/wiki/File:James_Gosling_2008.jpg', 1, FALSE, id FROM evento WHERE slug = 'java';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/3/34/Transformer%2C_full_architecture.png/1280px-Transformer%2C_full_architecture.png', 'Diagrama da arquitetura Transformer, com codificador e decodificador formados por camadas de atenção. É a base dos modelos GPT.', 'Diagrama de blocos coloridos empilhados, ligados por setas, mostrando codificador e decodificador', 'dvgodoy (Wikimedia Commons), CC BY 4.0', 'CC BY 4.0', 'https://commons.wikimedia.org/wiki/File:Transformer,_full_architecture.png', 1, FALSE, id FROM evento WHERE slug = 'lancamento-do-chatgpt';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/8/81/UOL_logo_old.png/1280px-UOL_logo_old.png', 'Logotipo do UOL recortado da marca do UOL HOST, cedida pela empresa ao Wikimedia Commons em 2014. O museu não confirmou se era o mesmo logotipo do lançamento, em 1996.', 'Logotipo com um círculo laranja e amarelo e as letras UOL em preto', 'UOL HOST / Wikimedia Commons, CC BY-SA 3.0', 'CC BY-SA 3.0, com autorização da empresa registrada no Wikimedia Commons (VRT, ticket 2014100910016743, no arquivo de origem); marca registrada', 'https://commons.wikimedia.org/wiki/File:UOL_logo_old.png', 1, FALSE, id FROM evento WHERE slug = 'lancamento-do-uol-e-do-bol';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://upload.wikimedia.org/wikipedia/commons/3/33/Carlos-Roberto-Gauch-next-to-CP-500.webp', 'Carlos Roberto Gauch, vice-presidente da Prológica, ao lado de um computador da empresa, provavelmente um CP-500, no Jornal do Brasil de 26/09/1984, um mês antes da lei.', 'Foto em preto e branco de um homem ao lado de um microcomputador com teclado e monitor', 'Isaias Feitosa / Jornal do Brasil, via Wikimedia Commons', 'Domínio público (segundo o Wikimedia Commons)', 'https://commons.wikimedia.org/wiki/File:Carlos-Roberto-Gauch-next-to-CP-500.webp', 1, FALSE, id FROM evento WHERE slug = 'lei-7-232-politica-nacional-de-informatica';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://upload.wikimedia.org/wikipedia/commons/7/7b/Microdigital_TK85.jpg', 'Microdigital TK85, microcomputador brasileiro dos anos 1980 compatível com o Sinclair ZX81.', 'Pequeno computador preto com teclado embutido', 'Nate Cull / Wikimedia Commons, CC BY-SA 2.0', 'CC BY-SA 2.0', 'https://commons.wikimedia.org/wiki/File:Microdigital_TK85.jpg', 2, FALSE, id FROM evento WHERE slug = 'lei-7-232-politica-nacional-de-informatica';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://upload.wikimedia.org/wikipedia/commons/5/5d/Scopus_e_Itautec_sistema_operacional_SISNE_Plus_V3.30_R05_720x400.png', 'Tela do SISNE Plus, sistema operacional usado em microcomputadores nacionais da Scopus e da Itautec: software feito no Brasil na época das leis de informática.', 'Tela de texto de um sistema operacional em modo caractere', 'Ghettoblaster / Wikimedia Commons', 'Domínio público (segundo o Wikimedia Commons)', 'https://commons.wikimedia.org/wiki/File:Scopus_e_Itautec_sistema_operacional_SISNE_Plus_V3.30_R05_720x400.png', 1, FALSE, id FROM evento WHERE slug = 'lei-7-646-lei-do-software-de-1987';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/7/74/Di%C3%A1rio_Oficial_da_Uni%C3%A3o_%28Brazil%29.jpg/1280px-Di%C3%A1rio_Oficial_da_Uni%C3%A3o_%28Brazil%29.jpg', 'Primeira edição do Diário Oficial da União, de 1º de outubro de 1862, exposta em 2012. É no Diário Oficial que leis como a 9.609 são publicadas.', 'Página antiga de jornal oficial exposta em vitrine', 'Marcello Casal Jr./Agência Brasil, CC BY 3.0 BR', 'CC BY 3.0 BR', 'https://commons.wikimedia.org/wiki/File:Di%C3%A1rio_Oficial_da_Uni%C3%A3o_%28Brazil%29.jpg', 1, FALSE, id FROM evento WHERE slug = 'lei-9-609-lei-do-software';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://upload.wikimedia.org/wikipedia/commons/7/7f/Conhe%C3%A7a_a_Lei_Geral_de_Prote%C3%A7%C3%A3o_de_Dados_%28LGPD%29.png', 'Infográfico educativo sobre a LGPD produzido pelo projeto EPTrilhas em 2023 (ilustração, não fotografia).', 'Infográfico colorido com tópicos da Lei Geral de Proteção de Dados', 'EPTrilhas / Wikimedia Commons, CC BY 4.0', 'CC BY 4.0', 'https://commons.wikimedia.org/wiki/File:Conhe%C3%A7a_a_Lei_Geral_de_Prote%C3%A7%C3%A3o_de_Dados_%28LGPD%29.png', 1, FALSE, id FROM evento WHERE slug = 'lgpd-lei-13-709';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/e/ee/Pdp-11-40.jpg/1280px-Pdp-11-40.jpg', 'Um PDP-11/40 exposto em Viena. Foi na família PDP-11 que o C nasceu e que o Unix foi reescrito em C, em 1973.', 'Gabinete alto de minicomputador com painéis, unidades de disco e chaves', 'Stefan Kögl (Wikimedia Commons)', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:Pdp-11-40.jpg', 1, FALSE, id FROM evento WHERE slug = 'linguagem-c';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/5/52/LinuxCon_Europe_Linus_Torvalds_03.jpg/1280px-LinuxCon_Europe_Linus_Torvalds_03.jpg', 'Linus Torvalds, criador do kernel Linux, na LinuxCon Europe de 2014, em Düsseldorf.', 'Homem de óculos falando em um palco', 'Krd (Wikimedia Commons), CC BY-SA 4.0', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:LinuxCon_Europe_Linus_Torvalds_03.jpg', 1, FALSE, id FROM evento WHERE slug = 'linux';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/3/35/Tux.svg/1280px-Tux.svg.png', 'Tux, o pinguim desenhado por Larry Ewing em 1996 e adotado como mascote do Linux.', 'Desenho de um pinguim sentado, preto e branco com bico e pés amarelos', 'lewing@isc.tamu.edu e The GIMP', 'Uso livre com atribuição (permissão de Larry Ewing)', 'https://commons.wikimedia.org/wiki/File:Tux.svg', 2, FALSE, id FROM evento WHERE slug = 'linux';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/f/f8/Martin_Fowler_%282008%29.jpg/1280px-Martin_Fowler_%282008%29.jpg', 'Martin Fowler, um dos 17 signatários do Manifesto Ágil, em 2008.', 'Homem de óculos e barba sorrindo', 'Ade Oshineye / Wikimedia Commons, CC BY 2.0', 'CC BY 2.0', 'https://commons.wikimedia.org/wiki/File:Martin_Fowler_%282008%29.jpg', 1, FALSE, id FROM evento WHERE slug = 'manifesto-agil';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/8/88/Ward_Cunningham_-_Commons-1.jpg/1280px-Ward_Cunningham_-_Commons-1.jpg', 'Ward Cunningham, signatário do manifesto e criador do primeiro wiki, em 2011.', 'Retrato de homem de barba branca', 'Carrigg Photography / Wikimedia Foundation, CC BY-SA 3.0', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:Ward_Cunningham_-_Commons-1.jpg', 2, FALSE, id FROM evento WHERE slug = 'manifesto-agil';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/d/d4/Marcocivilcamara.jpg/1280px-Marcocivilcamara.jpg', 'Sessão de votação do Marco Civil da Internet no plenário da Câmara dos Deputados, em 25/03/2014; nas galerias, uma faixa sobre a lei.', 'Plenário da Câmara cheio, com uma faixa verde e amarela sobre o Marco Civil da Internet em primeiro plano', 'Gustavo Lima/Câmara dos Deputados, CC BY 3.0', 'CC BY 3.0 (Banco de imagens da Câmara dos Deputados)', 'https://commons.wikimedia.org/wiki/File:Marcocivilcamara.jpg', 1, FALSE, id FROM evento WHERE slug = 'marco-civil-da-internet-lei-12-965';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/a/a1/Marco_Civil_da_Internet_debate.jpeg/1280px-Marco_Civil_da_Internet_debate.jpeg', 'Ativistas debatem o Marco Civil da Internet na Arena NETmundial, em São Paulo, em 22/04/2014, véspera da sanção da lei.', 'Debatedores sentados em um palco diante de um telão, em um espaço de evento', 'Ocastro / Wikimedia Commons, CC BY-SA 3.0', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:Marco_Civil_da_Internet_debate.jpeg', 2, FALSE, id FROM evento WHERE slug = 'marco-civil-da-internet-lei-12-965';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://raw.githubusercontent.com/maritaca-ai/maritalk-api/ef6e46968c9067c8605cc4863c50525023d154e5/.github/imgs/web-interface.png', 'Interface web do MariTalk em chat.maritaca.ai, em captura publicada pela Maritaca AI em dezembro de 2023: o assistente resume em uma frase o resumo do artigo do Sabiá.', 'Tela de chat com a lista de conversas à esquerda e mensagens em português trocadas com o assistente', 'Maritaca AI, maritalk-api (GitHub), licença MIT', 'MIT (licença do repositório, Copyright (c) Maritaca AI)', 'https://github.com/maritaca-ai/maritalk-api/blob/ef6e46968c9067c8605cc4863c50525023d154e5/.github/imgs/web-interface.png', 1, FALSE, id FROM evento WHERE slug = 'maritalk-e-sabia-maritaca-ai';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://upload.wikimedia.org/wikipedia/commons/6/69/IBM_PC_5150.jpg', 'Um IBM PC 5150, lançado em 1981, com teclado e monitor monocromático verde, executando o MS-DOS.', 'Computador pessoal bege com duas unidades de disquete, teclado e monitor de tela verde', 'Boffy b (Wikimedia Commons), CC BY-SA 3.0', 'CC BY-SA 3.0 / GFDL', 'https://commons.wikimedia.org/wiki/File:IBM_PC_5150.jpg', 1, FALSE, id FROM evento WHERE slug = 'ms-dos-e-ibm-pc';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/8/8d/IBM_1130_console_lights_and_typewriter_at_CHM.agr.jpg/1280px-IBM_1130_console_lights_and_typewriter_at_CHM.agr.jpg', 'Painel de luzes e máquina de escrever do console de um IBM 1130, preservado no Computer History Museum.', 'Painel com fileiras de lâmpadas indicadoras e uma máquina de escrever elétrica embutida em uma mesa', 'ArnoldReinhold (Wikimedia Commons), CC BY-SA 4.0', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:IBM_1130_console_lights_and_typewriter_at_CHM.agr.jpg', 1, FALSE, id FROM evento WHERE slug = 'nap-montador-assembler-para-o-ibm-1130-puc-rio';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/c/cf/Diagram_for_the_computation_of_Bernoulli_numbers.jpg/1280px-Diagram_for_the_computation_of_Bernoulli_numbers.jpg', 'A tabela da Nota G: cada linha é uma operação da Máquina Analítica, com as variáveis usadas e o resultado.', 'Tabela impressa em colunas com números de operação, variáveis e fórmulas', 'Ada Lovelace, em Sketch of the Analytical Engine (1843)', 'Domínio público', 'https://commons.wikimedia.org/wiki/File:Diagram_for_the_computation_of_Bernoulli_numbers.jpg', 1, FALSE, id FROM evento WHERE slug = 'note-g-de-ada-lovelace';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/a/a4/Ada_Lovelace_portrait.jpg/1280px-Ada_Lovelace_portrait.jpg', 'Ada Lovelace em aquarela atribuída a Alfred Edward Chalon, por volta de 1840.', 'Retrato em aquarela de uma jovem com vestido de noite e leque', 'Alfred Edward Chalon (atribuído) / Science Museum Group', 'Domínio público (reprodução de obra bidimensional)', 'https://commons.wikimedia.org/wiki/File:Ada_Lovelace_portrait.jpg', 2, FALSE, id FROM evento WHERE slug = 'note-g-de-ada-lovelace';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://upload.wikimedia.org/wikipedia/commons/c/cc/Babbages_Analytical_Engine%2C_1834-1871._%289660574685%29.jpg', 'Modelo experimental de uma parte da Máquina Analítica, em construção quando Babbage morreu, em 1871 (Science Museum, Londres).', 'Mecanismo de metal com colunas de engrenagens sobre uma base', 'Science Museum London / Science and Society Picture Library', 'CC BY-SA 2.0', 'https://commons.wikimedia.org/wiki/File:Babbages_Analytical_Engine,_1834-1871._(9660574685).jpg', 3, FALSE, id FROM evento WHERE slug = 'note-g-de-ada-lovelace';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/8/87/Central_Bank_of_Brazil.jpg/1280px-Central_Bank_of_Brazil.jpg', 'Edifício-sede do Banco Central do Brasil, em Brasília, em 2015. O Banco Central regulamentou o Open Finance.', 'Edifício alto e escuro em Brasília', 'Jonas Pereira/Agência Senado, CC BY 2.0', 'CC BY 2.0', 'https://commons.wikimedia.org/wiki/File:Central_Bank_of_Brazil.jpg', 1, FALSE, id FROM evento WHERE slug = 'open-banking-e-open-finance-no-brasil';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://upload.wikimedia.org/wikipedia/commons/b/b0/Antonio_H%C3%A9lio_Guerra_Vieira_e_o_Computador_Patinho_Feio.jpg', 'Antonio Hélio Guerra Vieira, ex-reitor da USP e professor da Escola Politécnica, ao lado do Patinho Feio, preservado na universidade, em foto publicada pelo Jornal da USP.', 'Homem idoso sentado ao lado de um gabinete de computador com painel verde de chaves e lâmpadas', 'Comunicação Poli/USP, via Jornal da USP', 'Reprodução livre com citação do Jornal da USP e do autor (política de uso do Jornal da USP); o Commons marca a foto como CC0, sem autorização registrada', 'https://commons.wikimedia.org/wiki/File:Antonio_H%C3%A9lio_Guerra_Vieira_e_o_Computador_Patinho_Feio.jpg', 1, FALSE, id FROM evento WHERE slug = 'patinho-feio';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/8/87/Central_Bank_of_Brazil.jpg/1280px-Central_Bank_of_Brazil.jpg', 'Edifício-sede do Banco Central do Brasil, em Brasília, em 2015. O Pix foi criado e é gerido pelo Banco Central.', 'Edifício alto e escuro em Brasília', 'Jonas Pereira/Agência Senado, CC BY 2.0', 'CC BY 2.0', 'https://commons.wikimedia.org/wiki/File:Central_Bank_of_Brazil.jpg', 1, FALSE, id FROM evento WHERE slug = 'pix';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/4/4c/Z3_Deutsches_Museum.JPG/1280px-Z3_Deutsches_Museum.JPG', 'Réplica da Z3 no Deutsches Museum, em Munique. A máquina original de 1941 foi destruída em um bombardeio em 1943.', 'Armários de relés e uma mesa de comando de uma máquina de calcular antiga, em exposição', 'Venusianer (Wikimedia Commons), GFDL / CC BY-SA 3.0', 'GFDL / CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:Z3_Deutsches_Museum.JPG', 1, FALSE, id FROM evento WHERE slug = 'plankalkul-konrad-zuse';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/7/76/C%C3%A9sar_Lattes_%281954%29.tif/lossy-page1-960px-C%C3%A9sar_Lattes_%281954%29.tif.jpg', 'O físico César Lattes em 1954. A plataforma do CNPq leva o seu nome.', 'Retrato em preto e branco de um homem jovem de terno', 'Arquivo Nacional, via Wikimedia Commons', 'Domínio público', 'https://commons.wikimedia.org/wiki/File:C%C3%A9sar_Lattes_%281954%29.tif', 1, FALSE, id FROM evento WHERE slug = 'plataforma-lattes-curriculo-lattes';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://upload.wikimedia.org/wikipedia/commons/c/cf/Mestres_e_Doutores_cadastrados_na_Plataforma_Lattes_%282023%29.png', 'Número de mestres e doutores cadastrados na Plataforma Lattes, em gráfico de 2023 (ilustração, não fotografia).', 'Gráfico com a quantidade de mestres e doutores cadastrados', 'Kris Herik de Oliveira / Wikimedia Commons, CC BY-SA 4.0', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:Mestres_e_Doutores_cadastrados_na_Plataforma_Lattes_%282023%29.png', 2, FALSE, id FROM evento WHERE slug = 'plataforma-lattes-curriculo-lattes';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://upload.wikimedia.org/wikipedia/commons/0/0c/PegasusPlurix_team.jpg', 'Equipe do computador Pegasus e do sistema PLURIX no NCE/UFRJ, em 1987.', 'Grupo de pessoas posando ao lado de equipamentos de computador', 'Gabriel P. Silva / Wikimedia Commons, CC BY 3.0', 'CC BY 3.0', 'https://commons.wikimedia.org/wiki/File:PegasusPlurix_team.jpg', 1, FALSE, id FROM evento WHERE slug = 'plurix-sistema-operacional-tipo-unix-do-nce-ufrj';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/a/a9/Fermilab_Robert_Rathbun_Wilson_Hall_2011.jpg/1280px-Fermilab_Robert_Rathbun_Wilson_Hall_2011.jpg', 'Wilson Hall, edifício central do Fermilab, nos Estados Unidos, em 2011. A primeira ligação da FAPESP à internet foi feita com esse laboratório.', 'Edifício alto de concreto com duas torres unidas, cercado por gramado', 'CramBetter.com / Wikimedia Commons, CC BY 4.0', 'CC BY 4.0', 'https://commons.wikimedia.org/wiki/File:Fermilab_Robert_Rathbun_Wilson_Hall_2011.jpg', 1, FALSE, id FROM evento WHERE slug = 'primeira-conexao-do-brasil-a-internet';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/8/86/PunchCardDecks.agr.jpg/1280px-PunchCardDecks.agr.jpg', 'Programas em cartões perfurados, uma linha de código por cartão. Era assim que programas em FORTRAN como o do apêndice de 1965 eram entregues ao computador.', 'Caixa de papelão com maços de cartões perfurados separados por marcações', 'Arnold Reinhold (Wikimedia Commons), CC BY-SA 2.5', 'CC BY-SA 2.5', 'https://commons.wikimedia.org/wiki/File:PunchCardDecks.agr.jpg', 1, FALSE, id FROM evento WHERE slug = 'programa-em-fortran-publicado-como-apendice-de-artigo-cientifico';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/5/54/NicoBZH_-_Richard_Stallman_%28by-sa%29_%2810%29.jpg/1280px-NicoBZH_-_Richard_Stallman_%28by-sa%29_%2810%29.jpg', 'Richard Stallman, fundador do Projeto GNU e da Free Software Foundation, em palestra em Saint-Étienne (França), em 2008.', 'Homem de cabelos e barba longos falando ao microfone', 'NicoBZH (Wikimedia Commons), CC BY-SA 2.0', 'CC BY-SA 2.0', 'https://commons.wikimedia.org/wiki/File:NicoBZH_-_Richard_Stallman_(by-sa)_(10).jpg', 1, FALSE, id FROM evento WHERE slug = 'projeto-gnu';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/0/08/Datatron_205_computer.jpg/1280px-Datatron_205_computer.jpg', 'Um Datatron 205, mesmo modelo do B-205 da PUC-Rio, cujo funcionamento o simulador reproduzia.', 'Sala com computador de grande porte, painel de controle e unidades de fita', 'U.S. Geological Survey, via Wikimedia Commons', 'Domínio público', 'https://commons.wikimedia.org/wiki/File:Datatron_205_computer.jpg', 1, FALSE, id FROM evento WHERE slug = 'puc-rio-prototipo-de-compilador-algol-e-simulador-do-b-205';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://upload.wikimedia.org/wikipedia/commons/0/03/IBM_7040_and_accessories_%281%29.jpg', 'IBM 7040 com impressora, leitora e perfuradora de cartões e unidades de fita. O IBM 7044, usado na PUC-Rio, era a versão compatível e mais rápida do 7040.', 'Conjunto de gabinetes cinzentos de computador de grande porte em museu', 'Norsk Teknisk Museum / Wikimedia Commons, CC BY-SA 4.0', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:IBM_7040_and_accessories_%281%29.jpg', 1, FALSE, id FROM evento WHERE slug = 'recursividade-em-fortran-na-puc-rio-ibm-7044';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/6/6c/DotBr_logo.svg/1280px-DotBr_logo.svg.png', 'Marca do domínio .br, delegado ao Brasil em 1989 e hoje administrado pelo NIC.br, braço executivo do CGI.br.', 'Logotipo com as letras .br', 'CGI.br / Wikimedia Commons', 'Domínio público (segundo o Wikimedia Commons)', 'https://commons.wikimedia.org/wiki/File:DotBr_logo.svg', 1, FALSE, id FROM evento WHERE slug = 'registro-do-dominio-br';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://upload.wikimedia.org/wikipedia/commons/4/48/Serpro-POA.jpg', 'Entrada da regional do Serpro em Porto Alegre, em 2011.', 'Entrada de prédio com o logotipo do Serpro', 'Rachmaninoff / Wikimedia Commons, CC BY-SA 3.0', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:Serpro-POA.jpg', 1, FALSE, id FROM evento WHERE slug = 'serpro-e-os-primeiros-grandes-sistemas-nacionais-cpf-e-irpf';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://upload.wikimedia.org/wikipedia/commons/d/d1/As_novas_instala%C3%A7%C3%B5es_do_Tesouro_Nacional.jpg', 'Inauguração da Contadoria Central da República no Tesouro Nacional, em 1924, com protocolo por fichas: a contabilidade pública décadas antes do Siafi.', 'Fotos antigas de funcionários em salas com mesas e arquivos de fichas', 'O Malho, 1924, via Hemeroteca Digital Brasileira e Wikimedia Commons', 'Domínio público', 'https://commons.wikimedia.org/wiki/File:As_novas_instala%C3%A7%C3%B5es_do_Tesouro_Nacional.jpg', 1, FALSE, id FROM evento WHERE slug = 'siafi-sistema-da-execucao-financeira-do-governo-federal';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/8/87/Central_Bank_of_Brazil.jpg/1280px-Central_Bank_of_Brazil.jpg', 'Edifício-sede do Banco Central do Brasil, em Brasília, em 2015. O Banco Central opera o STR.', 'Edifício alto e escuro em Brasília', 'Jonas Pereira/Agência Senado, CC BY 2.0', 'CC BY 2.0', 'https://commons.wikimedia.org/wiki/File:Central_Bank_of_Brazil.jpg', 1, FALSE, id FROM evento WHERE slug = 'sistema-de-pagamentos-brasileiro-e-o-str';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/2/26/Punched_card_program_deck.agr.jpg/1280px-Punched_card_program_deck.agr.jpg', 'Um programa inteiro em cartões perfurados, de cerca de 1969. Os sistemas administrativos das universidades dessa época recebiam programas e dados nesse formato.', 'Maço grosso de cartões perfurados presos por um elástico', 'Arnold Reinhold (Wikimedia Commons)', 'CC BY-SA 3.0 / GFDL (à escolha)', 'https://commons.wikimedia.org/wiki/File:Punched_card_program_deck.agr.jpg', 1, FALSE, id FROM evento WHERE slug = 'sistemas-dre-e-pape-no-nce-ufrj';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/3/3a/KL_Intel_i8080_Black_Background.jpg/1280px-KL_Intel_i8080_Black_Background.jpg', 'Um Intel 8080, lançado em 1974. O SOCO foi feito para microcomputadores com processadores compatíveis com este chip.', 'Circuito integrado retangular de cerâmica com duas fileiras de pinos dourados, sobre fundo preto', 'Konstantin Lanzet (Wikimedia Commons), CC BY-SA 3.0', 'CC BY-SA 3.0 / GFDL', 'https://commons.wikimedia.org/wiki/File:KL_Intel_i8080_Black_Background.jpg', 1, FALSE, id FROM evento WHERE slug = 'soco-primeiro-sistema-operacional-do-nce-ufrj';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://upload.wikimedia.org/wikipedia/commons/2/2c/Nce-ufrj.JPG', 'Entrada do Núcleo de Computação Eletrônica (NCE) da UFRJ em 2010. O núcleo desenvolveu o SOCO, o PLURIX e o TROPIX.', 'Fachada de prédio com a placa do Núcleo de Computação Eletrônica', 'FabioMr / Wikimedia Commons, CC BY-SA 3.0', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:Nce-ufrj.JPG', 2, FALSE, id FROM evento WHERE slug = 'soco-primeiro-sistema-operacional-do-nce-ufrj';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/5/59/SOX_UNIX.svg/1280px-SOX_UNIX.svg.png', 'Recriação moderna (2024) do logotipo do SOX, feita a partir de anúncios da época; não é uma reprodução do material original.', 'Logotipo com um X formado por listras horizontais pretas e a palavra SOX', 'Galegovski / Wikimedia Commons, CC0', 'CC0', 'https://commons.wikimedia.org/wiki/File:SOX_UNIX.svg', 1, FALSE, id FROM evento WHERE slug = 'sox-sistema-operacional-da-cobra-compativel-com-unix';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://raw.githubusercontent.com/totvs/tlpp-samples/2cf890d033cb0f1858ee90e1fc0bba3c8ea4e993/tlpp_logo.jpg', 'Logotipo da linguagem TLPP usado pela TOTVS no repositório oficial de exemplos da linguagem.', 'Logotipo com o símbolo de código entre sinais de menor e maior e as letras TLPP', 'TOTVS, tlpp-samples (GitHub), licença MIT', 'MIT (licença do repositório, Copyright (c) 2023 TOTVS); marca da TOTVS', 'https://github.com/totvs/tlpp-samples/blob/2cf890d033cb0f1858ee90e1fc0bba3c8ea4e993/tlpp_logo.jpg', 1, FALSE, id FROM evento WHERE slug = 'tl-plus-plus-tlpp-a-evolucao-do-advpl';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://raw.githubusercontent.com/totvs/tds-vscode/a2e9f168644412f145809d1be7b709c94985a052/docs/gifs/tds-vscode_version.PNG', 'Página da extensão TOTVS Developer Studio for VS Code, que traz AdvPL, TLPP e 4GL no nome, na versão 1.0.1. Captura publicada pela TOTVS em 2020 na documentação da extensão.', 'Janela do VS Code com a página da extensão TOTVS Developer Studio e as notas da versão 1.0.1', 'TOTVS, tds-vscode (GitHub), Apache 2.0', 'Apache License 2.0 (licença do repositório)', 'https://github.com/totvs/tds-vscode/blob/a2e9f168644412f145809d1be7b709c94985a052/docs/gifs/tds-vscode_version.PNG', 2, FALSE, id FROM evento WHERE slug = 'tl-plus-plus-tlpp-a-evolucao-do-advpl';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/3/34/Transformer%2C_full_architecture.png/1280px-Transformer%2C_full_architecture.png', 'A arquitetura Transformer: à esquerda, o codificador; à direita, o decodificador, ambos formados por camadas de atenção e de redes neurais simples.', 'Diagrama de blocos coloridos empilhados, ligados por setas, mostrando codificador e decodificador', 'dvgodoy (Wikimedia Commons), CC BY 4.0', 'CC BY 4.0', 'https://commons.wikimedia.org/wiki/File:Transformer,_full_architecture.png', 1, FALSE, id FROM evento WHERE slug = 'transformer-attention-is-all-you-need';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://upload.wikimedia.org/wikipedia/commons/2/2c/Nce-ufrj.JPG', 'Entrada do Núcleo de Computação Eletrônica (NCE) da UFRJ em 2010, onde o TROPIX foi desenvolvido.', 'Fachada de prédio com a placa do Núcleo de Computação Eletrônica', 'FabioMr / Wikimedia Commons, CC BY-SA 3.0', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:Nce-ufrj.JPG', 1, FALSE, id FROM evento WHERE slug = 'tropix-sistema-operacional-do-nce-ufrj-para-pcs';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://upload.wikimedia.org/wikipedia/commons/a/a1/Alan_Turing_Aged_16.jpg', 'Alan Turing aos 16 anos, cerca de oito anos antes de escrever On Computable Numbers.', 'Retrato em preto e branco de um adolescente de terno e gravata', 'Possivelmente Arthur Reginald Chaffin (Wikimedia Commons)', 'Domínio público', 'https://commons.wikimedia.org/wiki/File:Alan_Turing_Aged_16.jpg', 1, FALSE, id FROM evento WHERE slug = 'turing-on-computable-numbers';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://upload.wikimedia.org/wikipedia/commons/e/ec/UNIVAC-120_BRL61-0890.jpg', 'Um Univac 120, o mesmo modelo que começou a operar no DAE de São Paulo em 1957, em foto do levantamento de computadores do Exército dos EUA de 1961.', 'Máquina eletrônica de cartões perfurados com gabinetes e leitora de cartões', 'U.S. Army / Ballistic Research Laboratory', 'Domínio público (obra do governo dos EUA)', 'https://commons.wikimedia.org/wiki/File:UNIVAC-120_BRL61-0890.jpg', 1, FALSE, id FROM evento WHERE slug = 'univac-120-em-sao-paulo-1957';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://upload.wikimedia.org/wikipedia/commons/1/1b/Ken_Thompson_and_Dennis_Ritchie--1973.jpg', 'Ken Thompson (à esquerda) e Dennis Ritchie, os principais criadores do Unix.', 'Dois homens lado a lado, um de barba e óculos', 'Autor desconhecido, via The Jargon File', 'Domínio público', 'https://commons.wikimedia.org/wiki/File:Ken_n_dennis.jpg', 1, FALSE, id FROM evento WHERE slug = 'unix';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/b/bb/Pdp-7-oslo-2004.jpeg/1280px-Pdp-7-oslo-2004.jpeg', 'Um PDP-7, minicomputador da DEC lançado em 1964, em restauração em Oslo. Foi numa máquina deste modelo que o Unix nasceu.', 'Armários metálicos de um minicomputador com painel de luzes e chaves', 'Matias Fjeld (Wikimedia Commons)', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:Pdp-7-oslo-2004.jpeg', 2, FALSE, id FROM evento WHERE slug = 'unix';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/6/62/Urna_eletr%C3%B4nica_brasileira_UE2020.jpg/1280px-Urna_eletr%C3%B4nica_brasileira_UE2020.jpg', 'A urna eletrônica modelo UE2020 e, ao lado, o terminal do mesário, em foto do TSE de dezembro de 2021.', 'Urna eletrônica branca com tela e teclado numérico, ao lado de um terminal menor com tela', 'Antonio Augusto/Secom/TSE (Wikimedia Commons), domínio público', 'Domínio público (segundo o Wikimedia Commons)', 'https://commons.wikimedia.org/wiki/File:Urna_eletr%C3%B4nica_brasileira_UE2020.jpg', 1, FALSE, id FROM evento WHERE slug = 'urna-eletronica-brasileira';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/f/fe/Evolu%C3%A7%C3%A3o_do_Sistema_de_Voto_Brasileiro.jpg/1280px-Evolu%C3%A7%C3%A3o_do_Sistema_de_Voto_Brasileiro.jpg', 'Linha do tempo da Justiça Eleitoral sobre a evolução do voto no Brasil, de 1960 a 2020, com a estreia das urnas em 1996 e a eleição totalmente informatizada em 2000.', 'Infográfico em forma de caminho com marcos datados de 1960 a 2020', 'Justiça Eleitoral (Biblioteca Digital do TSE, via Wikimedia Commons), CC BY-SA 4.0', 'CC BY-SA 4.0', 'https://commons.wikimedia.org/wiki/File:Evolu%C3%A7%C3%A3o_do_Sistema_de_Voto_Brasileiro.jpg', 2, FALSE, id FROM evento WHERE slug = 'urna-eletronica-brasileira';
INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) SELECT 'IMAGEM', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/d/d1/First_Web_Server.jpg/1280px-First_Web_Server.jpg', 'O NeXTcube usado por Tim Berners-Lee como primeiro servidor web, exposto no CERN em 2005. A etiqueta pede que a máquina não seja desligada.', 'Computador preto em forma de cubo com monitor e teclado, sobre uma mesa', 'Coolcaesar (Wikimedia Commons)', 'CC BY-SA 3.0', 'https://commons.wikimedia.org/wiki/File:First_Web_Server.jpg', 1, FALSE, id FROM evento WHERE slug = 'world-wide-web';
