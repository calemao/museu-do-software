/**
 * Ilustracoes explicativas dos verbetes, exibidas pelo componente app-diagrama.
 * Sao esquemas didaticos feitos para o museu, e nao documentos historicos: cada um
 * resume, com texto proprio, o que o verbete correspondente explica e cita nas fontes.
 */

export type ModoDiagrama = 'fluxo' | 'camadas' | 'grade' | 'comparar';

export interface Etapa {
  nome: string;
  sub?: string;
  texto: string;
  /** Trecho de codigo ou dado exibido em fonte monoespacada (modo fluxo). */
  codigo?: string;
  /** Modo comparar: o que fica a esquerda e a direita da comparacao. */
  esquerda?: string;
  direita?: string;
}

export interface Aba {
  nome: string;
  etapas: Etapa[];
}

export interface Diagrama {
  rotulo: string;
  titulo: string;
  explica: string;
  modo: ModoDiagrama;
  abas: Aba[];
  nota?: string;
  /** Rotulos das colunas no modo comparar. */
  colunas?: [string, string];
}

const so = (nome: string, etapas: Etapa[]): Aba[] => [{ nome, etapas }];

export const DIAGRAMAS: Record<string, Diagrama> = {
  compilacao: {
    rotulo: 'Ilustração explicativa',
    titulo: 'Do texto do programa às instruções da máquina',
    explica: 'Escolha uma ferramenta e avance pelas etapas. Os exemplos são simplificados.',
    modo: 'fluxo',
    abas: [
      {
        nome: 'Compilador',
        etapas: [
          { nome: 'Programa-fonte', sub: 'FORTRAN', texto: 'O programador escreve uma fórmula quase como no papel. Cada linha vai para um cartão perfurado.', codigo: 'Y = A * X + B' },
          { nome: 'Análise', sub: 'compilador', texto: 'O compilador lê o texto, reconhece variáveis, operadores e números e verifica se a linha segue as regras da linguagem. Se houver erro, emite uma mensagem.', codigo: 'Y  =  A  *  X  +  B' },
          { nome: 'Tradução', sub: 'compilador', texto: 'A fórmula é desmontada em operações simples, na ordem certa: primeiro a multiplicação, depois a soma.', codigo: 'carrega A\nmultiplica X\nsoma B\nguarda Y' },
          { nome: 'Programa-objeto', sub: 'código de máquina', texto: 'O resultado são instruções numéricas que o processador executa diretamente. É esse programa que roda.', codigo: '1 0104\n3 0105\n2 0106\n4 0107' },
        ],
      },
      {
        nome: 'Montador',
        etapas: [
          { nome: 'Linguagem de montagem', sub: 'assembler', texto: 'Cada linha corresponde a uma instrução da máquina, escrita com abreviações (mnemônicos) e nomes no lugar de endereços.', codigo: 'LD   A\nM    X\nA    B\nSTO  Y' },
          { nome: 'Tabela de símbolos', sub: 'montador', texto: 'O montador descobre em que posição da memória fica cada nome (A, X, B, Y) e monta uma tabela.', codigo: 'A = 0104\nX = 0105\nB = 0106\nY = 0107' },
          { nome: 'Código de máquina', sub: 'montador', texto: 'Cada mnemônico vira o código numérico da instrução, e cada nome vira um endereço. A tradução é quase um para um.', codigo: '1 0104\n3 0105\n2 0106\n4 0107' },
        ],
      },
      {
        nome: 'Interpretador',
        etapas: [
          { nome: 'Programa', sub: 'BASIC', texto: 'Linhas numeradas, com comandos próximos do inglês. O BASIC foi criado para iniciantes.', codigo: '10 LET Y = A * X + B\n20 PRINT Y' },
          { nome: 'Linha a linha', sub: 'interpretador', texto: 'Um interpretador lê uma linha, executa e passa para a seguinte, sem gerar um programa-objeto separado. É mais lento, mas permite testar na hora.', codigo: '> RUN\n 42' },
        ],
      },
    ],
    nota: 'Os códigos numéricos são fictícios: cada máquina tinha o seu próprio conjunto de instruções.',
  },

  'otan-temas': {
    rotulo: 'Explore o relatório',
    titulo: 'Os temas da conferência de 1968',
    explica: 'O relatório de Garmisch se organiza em torno das etapas da vida de um software. Clique em cada uma.',
    modo: 'fluxo',
    abas: so('Temas', [
      { nome: 'Hardware', sub: 'relação', texto: 'Como o software depende das máquinas e como as decisões de hardware afetam o trabalho dos programadores.' },
      { nome: 'Projeto', sub: 'design', texto: 'Como dividir um sistema grande em partes, especificar o que cada uma faz e comunicar isso à equipe.' },
      { nome: 'Produção', sub: 'implementação', texto: 'Como escrever, testar e integrar o código, estimar prazos e acompanhar o andamento de um projeto grande.' },
      { nome: 'Distribuição', sub: 'entrega', texto: 'Como levar o software aos usuários e mantê-lo funcionando em instalações diferentes.' },
      { nome: 'Manutenção', sub: 'service', texto: 'Como corrigir erros e adaptar o software depois de entregue, uma parte do trabalho que costumava ser subestimada.' },
    ]),
    nota: 'Resumo dos temas listados na apresentação do relatório editado por Naur e Randell.',
  },

  'linhagem-unix': {
    rotulo: 'Ilustração explicativa',
    titulo: 'Unix e os sistemas brasileiros compatíveis',
    explica: 'Os sistemas do NCE/UFRJ e da Cobra seguiram o comportamento do Unix sem usar o código da AT&T.',
    modo: 'fluxo',
    abas: so('Linhagem', [
      { nome: 'Unix', sub: 'Bell Labs, 1969', texto: 'Sistema criado nos Bell Labs, da AT&T. Nos anos 1970 se espalhou por universidades do mundo, mas licenciá-lo no Brasil não foi possível para o NCE.' },
      { nome: 'PLURIX', sub: 'NCE/UFRJ, 1982–1984', texto: 'Partiu do comportamento do Unix versão 7, depois se aproximou do System V. Projetado para multiprocessamento simétrico.' },
      { nome: 'MULPLIX', sub: 'NCE/UFRJ, 1991', texto: 'Derivado do PLURIX para o multiprocessador científico MULTIPLUS.' },
      { nome: 'TROPIX', sub: 'NCE/UFRJ, anos 1990', texto: 'Derivado do PLURIX e levado aos PCs com processador Intel x86. Distribuído sob a licença GNU GPL.' },
      { nome: 'SOX', sub: 'Cobra, 1988', texto: 'Escrito a partir da especificação pública SVID do System V. Obteve a certificação X/Open em 1989.' },
    ]),
    nota: 'PLURIX, MULPLIX e TROPIX formam uma linhagem; o SOX é um caminho paralelo, na indústria.',
  },

  'camadas-so': {
    rotulo: 'Ilustração explicativa',
    titulo: 'Onde fica o sistema operacional',
    explica: 'Clique nas camadas. O sistema operacional fica entre os programas e o hardware.',
    modo: 'camadas',
    abas: so('Camadas', [
      { nome: 'Programas do usuário', sub: 'aplicativos', texto: 'Planilhas, editores, sistemas de folha de pagamento. Pedem ao sistema operacional para ler arquivos, imprimir ou usar a memória.' },
      { nome: 'Interpretador de comandos', sub: 'shell', texto: 'A parte do sistema com que o usuário conversa, digitando comandos para listar arquivos ou executar programas.' },
      { nome: 'Núcleo do sistema', sub: 'kernel', texto: 'Reparte o processador e a memória entre os programas, controla os arquivos e protege um usuário do outro nos sistemas multiusuário.' },
      { nome: 'Hardware', sub: 'máquina', texto: 'Processador, memória, discos e terminais. Só o sistema operacional fala diretamente com eles.' },
    ]),
  },

  'atividades-informatica': {
    rotulo: 'Explore a lei',
    titulo: 'O que a Lei 7.232 chamava de atividades de informática',
    explica: 'O artigo 3º da lei listava cinco grupos de atividades. Clique em cada um.',
    modo: 'grade',
    abas: so('Art. 3º', [
      { nome: 'Componentes', sub: 'inciso I', texto: 'Pesquisa, produção e comércio de componentes semicondutores e optoeletrônicos.' },
      { nome: 'Máquinas', sub: 'inciso II', texto: 'Máquinas e equipamentos com técnicas digitais para coletar, tratar, guardar e mostrar informações.' },
      { nome: 'Software', sub: 'inciso III', texto: 'Programas de computador e sua documentação técnica. O software aparecia na lei ao lado do hardware.' },
      { nome: 'Bases de dados', sub: 'inciso IV', texto: 'Estruturação e exploração de bases de dados.' },
      { nome: 'Serviços', sub: 'inciso V', texto: 'Prestação de serviços técnicos de informática.' },
    ]),
    nota: 'Resumo do artigo 3º da Lei nº 7.232/1984, com redação própria.',
  },

  'leis-software': {
    rotulo: 'Compare as leis',
    titulo: 'Lei do Software: 1987 e 1998',
    explica: 'Clique em cada linha para ver o que mudou entre as duas leis.',
    modo: 'comparar',
    colunas: ['Lei 7.646/1987', 'Lei 9.609/1998'],
    abas: so('Comparação', [
      { nome: 'Regime de proteção', esquerda: 'Direito autoral, com adaptações', direita: 'Direito autoral, como obra literária', texto: 'As duas leis protegem o software pelo direito autoral, e não por patente.' },
      { nome: 'Prazo', esquerda: '25 anos do lançamento', direita: '50 anos', texto: 'A lei de 1998 dobrou o prazo, contado a partir de 1º de janeiro do ano seguinte à publicação ou criação.' },
      { nome: 'Registro', esquerda: 'Facultativo', direita: 'Facultativo (hoje no INPI)', texto: 'Nas duas, a proteção não depende de registro; registrar ajuda a provar a autoria.' },
      { nome: 'Para vender', esquerda: 'Cadastramento obrigatório na SEI', direita: 'Sem cadastramento', texto: 'O cadastramento prévio era uma ferramenta da reserva de mercado e foi abandonado.' },
      { nome: 'Software estrangeiro', esquerda: 'Só sem "similar nacional"', direita: 'Sem essa restrição', texto: 'A regra do similar nacional favorecia empresas brasileiras e era difícil de aplicar.' },
      { nome: 'Pirataria', esquerda: 'Crime, detenção de 6 meses a 2 anos', direita: 'Crime, com penas maiores se houver lucro', texto: 'As duas leis tratam a cópia não autorizada como crime.' },
    ]),
    nota: 'Resumo comparativo com redação própria; consulte o texto das leis nas fontes do verbete.',
  },

  'erp-modulos': {
    rotulo: 'Ilustração explicativa',
    titulo: 'Um ERP: módulos ligados aos mesmos dados',
    explica: 'Clique nos módulos. Num sistema integrado, um único lançamento atualiza várias áreas.',
    modo: 'grade',
    abas: so('Módulos', [
      { nome: 'Faturamento', sub: 'vendas', texto: 'Emite pedidos e notas fiscais. Uma venda registrada aqui baixa o estoque e gera uma conta a receber.' },
      { nome: 'Estoque', sub: 'materiais', texto: 'Controla entradas e saídas de produtos, atualizado automaticamente pelas compras e vendas.' },
      { nome: 'Financeiro', sub: 'contas', texto: 'Contas a pagar e a receber, fluxo de caixa e conciliação bancária.' },
      { nome: 'Contabilidade', sub: 'lançamentos', texto: 'Recebe os lançamentos das outras áreas e produz os registros exigidos pela legislação.' },
      { nome: 'Folha de pagamento', sub: 'pessoal', texto: 'Calcula salários, encargos e impostos sobre a folha, conforme as regras trabalhistas brasileiras.' },
      { nome: 'Banco de dados único', sub: 'integração', texto: 'O centro do ERP: todos os módulos leem e gravam nos mesmos dados, o que evita redigitação e divergências.' },
    ]),
  },

  'despesa-publica': {
    rotulo: 'Ilustração explicativa',
    titulo: 'As etapas de uma despesa pública',
    explica: 'Cada gasto do governo federal passa por estas etapas, registradas no Siafi.',
    modo: 'fluxo',
    abas: so('Etapas', [
      { nome: 'Orçamento', sub: 'dotação', texto: 'A lei orçamentária autoriza o gasto e define quanto cada órgão pode empenhar em cada tipo de despesa.' },
      { nome: 'Empenho', sub: 'reserva', texto: 'O órgão reserva o valor para um compromisso específico, como um contrato. Sem empenho prévio, a despesa não pode ser feita.' },
      { nome: 'Liquidação', sub: 'verificação', texto: 'Depois da entrega do bem ou serviço, verifica-se que o fornecedor cumpriu o que foi contratado e que o valor é devido.' },
      { nome: 'Pagamento', sub: 'saída do dinheiro', texto: 'O valor é pago ao fornecedor. No Siafi, cada etapa fica registrada, o que permite acompanhar o orçamento em tempo real.' },
    ]),
    nota: 'Empenho, liquidação e pagamento são as etapas definidas pela Lei nº 4.320/1964.',
  },

  'dns-br': {
    rotulo: 'Ilustração explicativa',
    titulo: 'A hierarquia de um endereço .br',
    explica: 'Avance pelas etapas para ver como o DNS encontra um endereço como www.exemplo.com.br.',
    modo: 'fluxo',
    abas: so('Consulta', [
      { nome: 'Raiz', sub: '.', texto: 'Os servidores-raiz sabem quem responde por cada domínio de primeiro nível, como .com, .org e .br.', codigo: '.' },
      { nome: 'Domínio do país', sub: '.br', texto: 'Os servidores do .br, registrado em 1989 e hoje operado pelo Registro.br, sabem quem responde por com.br, gov.br, org.br.', codigo: 'br.' },
      { nome: 'Categoria', sub: '.com.br', texto: 'Dentro do .br há categorias. O registro indica quais servidores respondem por cada nome registrado nelas.', codigo: 'com.br.' },
      { nome: 'Domínio registrado', sub: 'exemplo.com.br', texto: 'O dono do domínio mantém servidores que dizem qual é o endereço IP de www.exemplo.com.br.', codigo: 'www.exemplo.com.br → 203.0.113.10' },
    ]),
    nota: 'O nome exemplo.com.br e o endereço IP são ilustrativos.',
  },

  'rede-1991': {
    rotulo: 'Ilustração explicativa',
    titulo: 'O caminho dos primeiros pacotes, em 1991',
    explica: 'Siga a ligação que trouxe a internet ao Brasil.',
    modo: 'fluxo',
    abas: so('Ligação', [
      { nome: 'Internet', sub: 'Estados Unidos', texto: 'A rede de redes que usava o protocolo TCP/IP, então concentrada em universidades e centros de pesquisa.' },
      { nome: 'Fermilab', sub: 'Illinois', texto: 'Laboratório de física de altas energias que tinha uma linha dedicada com a FAPESP desde o fim dos anos 1980.' },
      { nome: 'Linha dedicada', sub: '9.600 bits/s', texto: 'A mesma linha internacional passou a transportar pacotes da internet. Até 1994, levou todo o tráfego brasileiro com o exterior.' },
      { nome: 'VAX com Multinet', sub: 'FAPESP, São Paulo', texto: 'Um computador VAX, da Digital, com o software Multinet, da TGV, fazia o papel de roteador.' },
      { nome: 'Rede ANSP', sub: 'instituições paulistas', texto: 'A rede acadêmica paulista distribuía o acesso às universidades e institutos ligados a ela.' },
    ]),
  },

  'cadeia-acesso': {
    rotulo: 'Ilustração explicativa',
    titulo: 'Quem vende o quê na internet comercial',
    explica: 'O modelo adotado em 1995 separou a infraestrutura do serviço de acesso.',
    modo: 'fluxo',
    abas: so('Cadeia', [
      { nome: 'Backbone', sub: 'Embratel e operadoras', texto: 'A infraestrutura de longa distância e as ligações internacionais, vendidas por atacado.' },
      { nome: 'Provedor de acesso', sub: 'empresa privada', texto: 'Compra a conexão por atacado, instala modems e servidores e revende o acesso, além de serviços como e-mail.' },
      { nome: 'Linha telefônica', sub: 'acesso discado', texto: 'O usuário liga o modem do computador ao provedor por uma chamada telefônica comum.' },
      { nome: 'Usuário', sub: 'casa ou empresa', texto: 'Com a conexão estabelecida, usa a web, o e-mail e o bate-papo pelo navegador e outros programas.' },
    ]),
  },

  'cgi-composicao': {
    rotulo: 'Ilustração explicativa',
    titulo: 'Os setores representados no CGI.br',
    explica: 'Desde 2003, o comitê reúne representantes de vários setores. Clique em cada um.',
    modo: 'grade',
    abas: so('Setores', [
      { nome: 'Governo', sub: 'federal', texto: 'Representantes de ministérios e órgãos ligados a comunicações, ciência e tecnologia, entre outros.' },
      { nome: 'Setor empresarial', sub: 'eleitos', texto: 'Provedores de acesso e de conteúdo, empresas de telecomunicações, indústria e usuários empresariais.' },
      { nome: 'Terceiro setor', sub: 'eleitos', texto: 'Organizações da sociedade civil, eleitas pelo próprio setor.' },
      { nome: 'Comunidade científica', sub: 'eleitos', texto: 'Representantes da comunidade científica e tecnológica.' },
      { nome: 'Notório saber', sub: 'especialista', texto: 'Um representante de notório saber em assuntos de internet.' },
    ]),
    nota: 'Composição definida pelo Decreto nº 4.829/2003. Consulte o decreto para o número de assentos de cada setor.',
  },

  'loja-virtual': {
    rotulo: 'Ilustração explicativa',
    titulo: 'As etapas de uma compra on-line',
    explica: 'Um esquema geral de loja virtual; não descreve o sistema específico da Booknet.',
    modo: 'fluxo',
    abas: so('Compra', [
      { nome: 'Catálogo', sub: 'banco de dados', texto: 'As páginas da loja mostram produtos guardados em um banco de dados, com preço e disponibilidade.' },
      { nome: 'Busca e escolha', sub: 'navegador', texto: 'O cliente procura o produto e o coloca no pedido.' },
      { nome: 'Pedido', sub: 'formulário', texto: 'O cliente informa endereço e forma de pagamento em um formulário enviado ao servidor da loja.' },
      { nome: 'Pagamento', sub: 'instituição financeira', texto: 'O pagamento é autorizado pela instituição financeira, por cartão, boleto ou, hoje, Pix.' },
      { nome: 'Entrega', sub: 'logística', texto: 'O pedido aprovado vai para o estoque e para a transportadora, e o cliente acompanha o envio.' },
    ]),
  },

  'catalogo-busca': {
    rotulo: 'Compare',
    titulo: 'Catálogo feito por pessoas ou índice feito por robôs',
    explica: 'Dois jeitos de organizar a web. Clique em cada linha.',
    modo: 'comparar',
    colunas: ['Catálogo (Cadê?, Yahoo!)', 'Índice automático (Google)'],
    abas: so('Comparação', [
      { nome: 'Quem encontra os sites', esquerda: 'Pessoas cadastram e revisam', direita: 'Programas percorrem a web sozinhos', texto: 'Os catálogos dependiam de cadastro e revisão humana; os robôs seguem links de página em página.' },
      { nome: 'Organização', esquerda: 'Categorias e subcategorias', direita: 'Palavras de cada página', texto: 'No catálogo, o usuário navega por temas; no índice, digita palavras e recebe uma lista.' },
      { nome: 'Ordem dos resultados', esquerda: 'Definida pela categoria', direita: 'Calculada por relevância', texto: 'O Google ordenava os resultados considerando também os links entre as páginas.' },
      { nome: 'Escala', esquerda: 'Limitada pela equipe', direita: 'Acompanha o crescimento da web', texto: 'Com milhões de páginas novas, a classificação manual não conseguiu acompanhar.' },
    ]),
  },

  'portal-1996': {
    rotulo: 'Ilustração explicativa',
    titulo: 'O que um portal oferecia em 1996',
    explica: 'Clique nos serviços que portais como o UOL e o BOL reuniam em uma só página.',
    modo: 'grade',
    abas: so('Serviços', [
      { nome: 'Notícias', sub: 'diárias', texto: 'Conteúdo dos jornais e revistas dos grupos de comunicação, atualizado todos os dias.' },
      { nome: 'Bate-papo', sub: 'salas', texto: 'Salas de conversa por tema ou cidade, uma das atrações mais populares da época.' },
      { nome: 'E-mail', sub: 'correio', texto: 'Uma caixa de correio eletrônico com o endereço do portal.' },
      { nome: 'Multimídia', sub: 'som e imagem', texto: 'Áudio, imagens e conteúdos especiais, limitados pela velocidade das conexões discadas.' },
      { nome: 'Acesso', sub: 'conexão', texto: 'Em muitos casos, o portal também vendia a conexão discada à internet.' },
    ]),
  },

  'irpf-internet': {
    rotulo: 'Ilustração explicativa',
    titulo: 'A declaração pela internet, em 1997',
    explica: 'Avance pelas etapas da entrega on-line.',
    modo: 'fluxo',
    abas: so('Entrega', [
      { nome: 'Programa', sub: 'CD ou download', texto: 'O contribuinte instala no computador o programa da declaração, distribuído pela Receita Federal.' },
      { nome: 'Preenchimento', sub: 'no computador', texto: 'Os dados são digitados no programa, que confere contas e campos obrigatórios antes de gravar.' },
      { nome: 'Transmissão', sub: 'ReceitaNet', texto: 'O arquivo da declaração é enviado pela internet aos servidores da Receita, operados pelo Serpro.' },
      { nome: 'Recibo', sub: 'comprovante', texto: 'O contribuinte recebe um recibo eletrônico de entrega, que comprova o envio.' },
    ]),
  },

  'lattes-base': {
    rotulo: 'Ilustração explicativa',
    titulo: 'Um currículo, muitos usos',
    explica: 'O mesmo currículo, guardado uma vez, alimenta vários processos. Clique em cada um.',
    modo: 'grade',
    abas: so('Usos', [
      { nome: 'Currículo único', sub: 'pesquisador', texto: 'O pesquisador mantém um só currículo, com formação, produção, projetos e orientações.' },
      { nome: 'Bolsas e editais', sub: 'agências', texto: 'Agências de fomento consultam o currículo ao avaliar pedidos de bolsa e de financiamento.' },
      { nome: 'Pós-graduação', sub: 'avaliação', texto: 'A produção dos professores alimenta a avaliação dos programas de pós-graduação.' },
      { nome: 'Grupos de pesquisa', sub: 'diretório', texto: 'Os currículos se ligam aos grupos de pesquisa e às instituições cadastradas na plataforma.' },
      { nome: 'Estudos sobre a ciência', sub: 'indicadores', texto: 'Os dados agregados permitem estudar a produção científica brasileira.' },
    ]),
  },

  'valores-ageis': {
    rotulo: 'Explore o manifesto',
    titulo: 'Os quatro valores do Manifesto Ágil',
    explica: 'O manifesto valoriza mais os itens da esquerda, sem negar valor aos da direita. Clique em cada par.',
    modo: 'comparar',
    colunas: ['Mais valorizado', 'Também tem valor'],
    abas: so('Valores', [
      { nome: 'Pessoas', esquerda: 'Indivíduos e interações', direita: 'Processos e ferramentas', texto: 'A comunicação entre as pessoas da equipe pesa mais do que seguir um processo à risca.' },
      { nome: 'Resultado', esquerda: 'Software em funcionamento', direita: 'Documentação abrangente', texto: 'A principal medida de progresso é software que funciona, entregue com frequência.' },
      { nome: 'Cliente', esquerda: 'Colaboração com o cliente', direita: 'Negociação de contratos', texto: 'O cliente participa durante o projeto, em vez de só aprovar uma especificação no início.' },
      { nome: 'Mudança', esquerda: 'Responder a mudanças', direita: 'Seguir um plano', texto: 'Mudanças de requisitos são esperadas e aproveitadas, mesmo em fases avançadas.' },
    ]),
    nota: 'Resumo com redação própria dos valores do Manifesto para o Desenvolvimento Ágil de Software (2001).',
  },

  'cadeia-certificados': {
    rotulo: 'Ilustração explicativa',
    titulo: 'A cadeia de confiança da ICP-Brasil',
    explica: 'Cada nível confia no de cima. Avance pelas etapas.',
    modo: 'camadas',
    abas: so('Cadeia', [
      { nome: 'AC Raiz', sub: 'ITI', texto: 'A Autoridade Certificadora Raiz credencia e fiscaliza as autoridades certificadoras. Seu certificado é o ponto de partida da confiança.' },
      { nome: 'Autoridade certificadora', sub: 'credenciada', texto: 'Emite os certificados digitais de pessoas e empresas, assinando-os com sua própria chave.' },
      { nome: 'Autoridade de registro', sub: 'identificação', texto: 'Confere a identidade de quem pede o certificado antes da emissão.' },
      { nome: 'Certificado do titular', sub: 'pessoa ou empresa', texto: 'Liga uma chave pública a um titular. Com a chave privada correspondente, o titular assina documentos com validade jurídica.' },
    ]),
  },

  'str-liquidacao': {
    rotulo: 'Ilustração explicativa',
    titulo: 'Uma transferência entre bancos no STR',
    explica: 'Avance pelas etapas de uma liquidação bruta em tempo real.',
    modo: 'fluxo',
    abas: so('Liquidação', [
      { nome: 'Ordem', sub: 'banco A', texto: 'O banco A envia ao Banco Central, pela rede do sistema financeiro, uma ordem de transferência para o banco B.' },
      { nome: 'Verificação de saldo', sub: 'STR', texto: 'O STR confere se a conta do banco A no Banco Central tem saldo suficiente. Sem saldo, a ordem não é liquidada.' },
      { nome: 'Débito e crédito', sub: 'contas no Banco Central', texto: 'O valor sai da conta do banco A e entra na do banco B, pelo valor integral, naquele instante.' },
      { nome: 'Confirmação', sub: 'irrevogável', texto: 'Os dois bancos são avisados. A operação não pode ser desfeita: é irrevogável e incondicional.' },
    ]),
  },

  'loja-apps': {
    rotulo: 'Ilustração explicativa',
    titulo: 'O caminho de um aplicativo até o celular',
    explica: 'Avance pelas etapas do modelo de loja de aplicativos.',
    modo: 'fluxo',
    abas: so('Caminho', [
      { nome: 'Desenvolvedor', sub: 'SDK', texto: 'Escreve o aplicativo com o kit de desenvolvimento oferecido pela empresa da plataforma.' },
      { nome: 'Envio e revisão', sub: 'loja', texto: 'O aplicativo é enviado à loja e passa por uma revisão antes de ser publicado.' },
      { nome: 'Vitrine', sub: 'no celular', texto: 'O usuário busca, compra ou baixa o aplicativo diretamente no aparelho.' },
      { nome: 'Receita e atualizações', sub: 'divisão', texto: 'A loja fica com uma parte do valor das vendas e distribui as atualizações automaticamente.' },
    ]),
  },

  'container-vm': {
    rotulo: 'Compare as camadas',
    titulo: 'Máquina virtual e contêiner',
    explica: 'Troque de aba e clique nas camadas para comparar.',
    modo: 'camadas',
    abas: [
      {
        nome: 'Máquina virtual',
        etapas: [
          { nome: 'Aplicação', sub: 'com bibliotecas', texto: 'O programa e tudo de que ele precisa.' },
          { nome: 'Sistema operacional convidado', sub: 'completo', texto: 'Cada máquina virtual carrega um sistema operacional inteiro, o que ocupa memória e demora para iniciar.' },
          { nome: 'Hipervisor', sub: 'virtualização', texto: 'Simula o hardware para cada máquina virtual.' },
          { nome: 'Sistema hospedeiro e hardware', sub: 'servidor', texto: 'A máquina física.' },
        ],
      },
      {
        nome: 'Contêiner',
        etapas: [
          { nome: 'Aplicação', sub: 'com bibliotecas', texto: 'O programa e tudo de que ele precisa, empacotados em uma imagem.' },
          { nome: 'Motor de contêineres', sub: 'Docker', texto: 'Cria e executa os contêineres a partir das imagens.' },
          { nome: 'Kernel do hospedeiro', sub: 'compartilhado', texto: 'Todos os contêineres usam o mesmo kernel Linux, isolados por recursos como namespaces e cgroups. Por isso iniciam em segundos.' },
          { nome: 'Hardware', sub: 'servidor', texto: 'A máquina física.' },
        ],
      },
    ],
  },

  'banco-app': {
    rotulo: 'Ilustração explicativa',
    titulo: 'Um banco que funciona pelo aplicativo',
    explica: 'Clique nas partes do sistema que ficam por trás do aplicativo.',
    modo: 'grade',
    abas: so('Partes', [
      { nome: 'Aplicativo', sub: 'cliente', texto: 'Pedido de conta e cartão, faturas, pagamentos e atendimento, tudo pelo celular.' },
      { nome: 'Análise de crédito', sub: 'dados', texto: 'Modelos estatísticos decidem limites com base nos dados do cliente e do seu comportamento de pagamento.' },
      { nome: 'Prevenção de fraudes', sub: 'segurança', texto: 'Sistemas monitoram as transações para identificar operações suspeitas.' },
      { nome: 'Infraestrutura em nuvem', sub: 'servidores', texto: 'Os sistemas rodam em centros de dados contratados, que crescem conforme a demanda.' },
      { nome: 'Sistema financeiro', sub: 'Pix e Open Finance', texto: 'O banco se conecta às infraestruturas do Banco Central para pagamentos e compartilhamento de dados.' },
    ]),
  },

  'marco-civil': {
    rotulo: 'Explore a lei',
    titulo: 'Três pilares do Marco Civil',
    explica: 'Clique em cada pilar.',
    modo: 'grade',
    abas: so('Pilares', [
      { nome: 'Neutralidade da rede', sub: 'art. 9º', texto: 'Quem transmite os dados deve tratar todos os pacotes de forma igual, sem favorecer ou prejudicar conteúdos, serviços ou aplicações.' },
      { nome: 'Privacidade', sub: 'registros', texto: 'Intimidade e sigilo das comunicações são protegidos. Registros de conexão e de acesso têm regras de guarda e só são entregues com ordem judicial.' },
      { nome: 'Liberdade de expressão', sub: 'art. 19', texto: 'Na redação original, o provedor de aplicações respondia por conteúdo de terceiros só se descumprisse ordem judicial de remoção. O STF reinterpretou a regra em 2025.' },
    ]),
  },

  'lgpd-bases': {
    rotulo: 'Explore a lei',
    titulo: 'Algumas bases legais para tratar dados pessoais',
    explica: 'Todo tratamento de dados precisa se apoiar em uma base legal. Clique em algumas delas.',
    modo: 'grade',
    abas: so('Bases', [
      { nome: 'Consentimento', sub: 'do titular', texto: 'A pessoa autoriza o uso dos seus dados para uma finalidade específica e pode revogar a autorização.' },
      { nome: 'Obrigação legal', sub: 'exigência', texto: 'A lei obriga a organização a tratar os dados, como no envio de informações ao fisco.' },
      { nome: 'Contrato', sub: 'execução', texto: 'Os dados são necessários para cumprir um contrato com o titular, como entregar uma compra.' },
      { nome: 'Políticas públicas', sub: 'administração', texto: 'O poder público trata dados para executar políticas previstas em lei.' },
      { nome: 'Proteção da vida', sub: 'saúde', texto: 'Para proteger a vida ou a integridade física do titular ou de outra pessoa.' },
      { nome: 'Legítimo interesse', sub: 'com limites', texto: 'Para interesses legítimos da organização, desde que não prevaleçam os direitos do titular.' },
    ]),
    nota: 'A LGPD lista outras bases além destas; consulte o artigo 7º da lei.',
  },

  'gov-br-login': {
    rotulo: 'Ilustração explicativa',
    titulo: 'Os níveis da conta gov.br',
    explica: 'Quanto mais segura a validação da identidade, mais serviços ficam disponíveis.',
    modo: 'camadas',
    abas: so('Níveis', [
      { nome: 'Ouro', sub: 'mais confiável', texto: 'Validação por biometria em bases oficiais ou por certificado digital. Dá acesso aos serviços mais sensíveis.' },
      { nome: 'Prata', sub: 'intermediário', texto: 'Validação por meio de um banco credenciado ou de outras bases confiáveis.' },
      { nome: 'Bronze', sub: 'básico', texto: 'Cadastro com dados pessoais conferidos em bases do governo. Permite os serviços mais simples.' },
      { nome: 'CPF', sub: 'identificador', texto: 'O número que identifica a conta em todos os níveis.' },
    ]),
    nota: 'As formas de validação de cada nível mudam com o tempo; consulte o portal gov.br.',
  },

  'open-finance': {
    rotulo: 'Ilustração explicativa',
    titulo: 'Compartilhar dados com consentimento',
    explica: 'Avance pelas etapas de um compartilhamento no Open Finance.',
    modo: 'fluxo',
    abas: so('Compartilhamento', [
      { nome: 'Pedido', sub: 'instituição receptora', texto: 'Uma instituição pede ao cliente acesso a dados que estão em outra, por exemplo para oferecer crédito mais barato.' },
      { nome: 'Consentimento', sub: 'cliente', texto: 'O cliente escolhe quais dados, por quanto tempo e para qual finalidade, e confirma na instituição de origem.' },
      { nome: 'Transmissão', sub: 'APIs padronizadas', texto: 'Os sistemas das duas instituições trocam os dados por interfaces de programação definidas pelo Banco Central.' },
      { nome: 'Revogação', sub: 'a qualquer momento', texto: 'O cliente pode cancelar o compartilhamento quando quiser.' },
    ]),
  },

  'llm-treinamento': {
    rotulo: 'Ilustração explicativa',
    titulo: 'Como um modelo é adaptado ao português',
    explica: 'Um caminho comum para criar modelos de linguagem voltados a uma língua.',
    modo: 'fluxo',
    abas: so('Etapas', [
      { nome: 'Modelo-base', sub: 'pré-treinado', texto: 'Um modelo de linguagem já treinado com grandes volumes de texto, muitas vezes de código aberto e majoritariamente em inglês.' },
      { nome: 'Mais texto em português', sub: 'treinamento continuado', texto: 'O modelo continua sendo treinado com textos em português e sobre o contexto brasileiro.' },
      { nome: 'Ajuste para instruções', sub: 'conversa', texto: 'Exemplos de perguntas e respostas ensinam o modelo a seguir instruções e conversar.' },
      { nome: 'Serviço', sub: 'aplicação', texto: 'O modelo é oferecido como assistente de conversa ou por uma API para outras empresas.' },
    ]),
    nota: 'Esquema geral; as empresas não divulgam todos os detalhes de seus processos de treinamento.',
  },
};
