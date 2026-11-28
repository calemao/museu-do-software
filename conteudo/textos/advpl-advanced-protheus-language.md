@@ fontes
AdvPL – Sobre || TOTVS Development Network (TDN) || Documentação técnica || 2023 || https://tdn-homolog.totvs.com/display/tec/AdvPL%2B-%2BSobre
Histórico e perfil || TOTVS Relações com Investidores || Página institucional || || https://ri.totvs.com/a-companhia/historico-e-perfil/
AdvPL – As vantagens de se manter uma linguagem proprietária || Ricardo Mansano, TOTVS Developers || Apresentação técnica || 2020 || https://speakerdeck.com/totvsdevelopers/advpl-as-vantagens-de-se-manter-uma-linguagem-proprietaria
Protheus – do AP5 ao P11 || Júlio Wittwer || Blog técnico || 2016 || https://siga0984.wordpress.com/2016/06/17/protheus-do-ap5-ao-p11/
Função SubStr (exemplos) || TOTVS (TDN) || Documentação técnica || || https://tdn.totvs.com/x/2YZc
AdvPL || Wikipedia || Enciclopédia || || https://en.wikipedia.org/wiki/AdvPL
Glossário (ADVPL) || TOTVS Relações com Investidores || Página institucional || || https://ri.totvs.com/en/investor-services/glossary
TOTVS Developer Studio para VS Code || TOTVS (GitHub) || Repositório oficial || || https://github.com/totvs/tds-vscode
@@ texto
## Milhões de linhas em Clipper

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
:: 2019 | O TL++ é apresentado como evolução do ADVPL.
