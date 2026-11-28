@@ fontes
Protheus – do AP5 ao P11 || Júlio Wittwer || Blog técnico || 2016 || https://siga0984.wordpress.com/2016/06/17/protheus-do-ap5-ao-p11/
Acesso a dados – Drivers e RDDs no AdvPL || Júlio Wittwer || Blog técnico || 2015 || https://siga0984.wordpress.com/2015/10/24/acesso-a-dados-drivers-e-rdds-no-advpl/
Histórico e perfil || TOTVS Relações com Investidores || Página institucional || || https://ri.totvs.com/a-companhia/historico-e-perfil/
AdvPL – Sobre || TOTVS Development Network (TDN) || Documentação técnica || 2023 || https://tdn-homolog.totvs.com/display/tec/AdvPL%2B-%2BSobre
Webinar Release 12.1.23: linha do tempo da Linha Protheus || TOTVS (TDN) || Apresentação técnica || 2019 || https://tdn.totvs.com.br/download/attachments/374310999/Webinar_Release_12.1.23%20%281%29.pdf?api=v2
Nova interface do Protheus com PO UI || TOTVS (TDN) || Documentação técnica || 2020 || https://tdn.totvs.com/display/framework/Nova+interface+do+Protheus+com+PO+UI
Adequação da Linha Protheus à LGPD || TOTVS (TDN) || Documentação técnica || 2020 || https://tdn.totvs.com/x/9JYIHw
Ponto de entrada MT103TPC || TOTVS (TDN) || Documentação técnica || || https://tdn.totvs.com/x/Ndtc
AdvPL – As vantagens de se manter uma linguagem proprietária || Ricardo Mansano, TOTVS Developers || Apresentação técnica || 2020 || https://speakerdeck.com/totvsdevelopers/advpl-as-vantagens-de-se-manter-uma-linguagem-proprietaria
@@ texto
## O que é um ERP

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
:: 2020 | Pacotes de adequação à LGPD (release 12.1.27) e nova interface em Angular com PO UI.
