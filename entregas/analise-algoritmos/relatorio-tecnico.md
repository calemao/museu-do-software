::: {custom-style="Capa"}
**FACULDADE SENAI FATESG**

**CURSO DE ENGENHARIA DE SOFTWARE**

**ANÁLISE E PROJETO DE ALGORITMOS**

&nbsp;

&nbsp;

CHRISTIAN AMSBERG JANNER

LUCCA LOPES ARAÚJO

LUCAS VALADARES

&nbsp;

**A EVOLUÇÃO DA COMPUTAÇÃO E SEUS IMPACTOS NA COMPLEXIDADE DE ALGORITMOS**

Relatório técnico

&nbsp;

&nbsp;

&nbsp;

&nbsp;

&nbsp;

&nbsp;

Goiânia

2026
:::

```{=openxml}
<w:p><w:r><w:br w:type="page"/></w:r></w:p>
```

::: {custom-style="Capa"}
CHRISTIAN AMSBERG JANNER

LUCCA LOPES ARAÚJO

LUCAS VALADARES

&nbsp;

**A EVOLUÇÃO DA COMPUTAÇÃO E SEUS IMPACTOS NA COMPLEXIDADE DE ALGORITMOS**

Relatório técnico

&nbsp;
:::

::: {custom-style="Natureza"}
Relatório técnico apresentado à disciplina de Análise e Projeto de Algoritmos do curso de Engenharia de Software da Faculdade SENAI FATESG, como parte do Projeto Integrador 2026/2 (Museu do Software).

Professora da disciplina: Carmen Cecilia Centeno da Silva

Professora líder do Projeto Integrador: Carmen Cecilia Centeno da Silva
:::

::: {custom-style="Capa"}
&nbsp;

&nbsp;

&nbsp;

Goiânia

2026
:::

```{=openxml}
<w:p><w:r><w:br w:type="page"/></w:r></w:p>
```

::: {custom-style="Capa"}
**RESUMO**
:::

Este relatório discute como a evolução da computação, em especial a do software, eixo temático do projeto, e a do hardware que o executa, se relaciona com a análise da complexidade de algoritmos. A contextualização histórica vai da Nota G de Ada Lovelace (1843) e da máquina de Turing (1936) aos avanços do software (linguagens de alto nível e compiladores, algoritmos como o *Quicksort*, programação estruturada, sistemas e bibliotecas) e, no hardware, da Lei de Moore ao fim do ganho automático de desempenho por aumento de frequência, em meados dos anos 2000. Em seguida, apresentam-se os conceitos de complexidade temporal e espacial e a notação assintótica (O, Ω e Θ), com atenção à diferença entre desempenho medido, que depende da máquina, e taxa de crescimento, que depende do algoritmo. Como estudo de caso, foi realizado um experimento reproduzível em Java 21 que compara a ordenação por inserção, O(n²), com a ordenação por intercalação (*merge sort*), O(n log n), em vetores de 1.000 a 128.000 inteiros. Os tempos medianos confirmam as previsões teóricas: ao dobrar a entrada, o tempo da inserção cresceu entre 3,7 e 4,4 vezes e o da intercalação entre 2,0 e 2,2 vezes a partir de 8.000 elementos; com 128.000 elementos, a inserção foi cerca de 70 vezes mais lenta. Conclui-se que o hardware mais rápido amplia o tamanho dos problemas tratáveis, mas não altera a classe de complexidade de um algoritmo, e que a escolha do algoritmo continua determinando se uma solução escala.

**Palavras-chave:** complexidade de algoritmos; notação assintótica; ordenação; história do software; evolução da computação.

```{=openxml}
<w:p><w:r><w:br w:type="page"/></w:r></w:p>
```

```{=openxml}
<w:p><w:pPr><w:jc w:val="center"/></w:pPr><w:r><w:rPr><w:b/></w:rPr><w:t>SUMÁRIO</w:t></w:r></w:p>
<w:p><w:r><w:fldChar w:fldCharType="begin" w:dirty="true"/></w:r><w:r><w:instrText xml:space="preserve"> TOC \o "1-2" \h \z \u </w:instrText></w:r><w:r><w:fldChar w:fldCharType="separate"/></w:r><w:r><w:t>Atualize este campo para gerar o sumário.</w:t></w:r><w:r><w:fldChar w:fldCharType="end"/></w:r></w:p>
```

```{=openxml}
<w:p><w:r><w:br w:type="page"/></w:r></w:p>
```

# Introdução

Durante várias décadas, o número de componentes em um circuito integrado cresceu em ritmo exponencial, como Moore (1965) havia previsto, e a velocidade dos processadores acompanhou esse crescimento durante boa parte do período. Diante de um ganho tão expressivo, é natural perguntar se a preocupação com a eficiência dos algoritmos perdeu importância: se o computador fica mil vezes mais rápido, por que gastar esforço escolhendo entre dois métodos de ordenação?

Este relatório responde a essa pergunta em três etapas. A primeira reconstrói a evolução da computação, com foco no software (linguagens, compiladores, sistemas e bibliotecas), que é o eixo temático do grupo, e no hardware que o executa, mostrando como cada fase mudou os problemas que os algoritmos precisavam resolver. A segunda apresenta os fundamentos da análise de complexidade, em especial a notação assintótica. A terceira traz um estudo de caso: um experimento medido em Java, que compara um algoritmo O(n²) com um algoritmo O(n log n) e mostra, com números reais, por que a classe de complexidade importa mais que a velocidade da máquina quando a entrada cresce.

O tema dialoga com o projeto integrador do semestre, o Museu do Software, desenvolvido no eixo temático Software. Por isso, o relatório dá atenção especial aos avanços do próprio software e à forma como eles mudaram a maneira de projetar e analisar algoritmos; o hardware entra como o contexto que define os limites de cada época. O acervo do museu percorre a mesma história, da Nota G de Ada Lovelace aos modelos de linguagem, e alguns exemplos vêm do próprio código do museu.

O objetivo geral é analisar a relação entre a evolução da computação, em especial a do software e a do hardware que o sustenta, e a complexidade de algoritmos. Os objetivos específicos são: (a) descrever as principais fases da evolução da computação; (b) explicar complexidade temporal e espacial e a notação assintótica; (c) comparar, em teoria e por experimento, algoritmos de ordenação O(n²) e O(n log n); e (d) discutir por que hardware mais rápido melhora o desempenho real sem eliminar os limites impostos pela complexidade assintótica.

A apresentação do relatório segue a ABNT NBR 10719 (ABNT, 2015); as citações seguem a NBR 10520 (ABNT, 2023) e as referências, a NBR 6023 (ABNT, 2025).

# Contextualização histórica

## Dos fundamentos teóricos às primeiras máquinas

A ideia de descrever um cálculo como uma sequência de passos executável por uma máquina antecede o computador eletrônico. Em 1843, Ada Lovelace publicou, como notas à tradução de um artigo de Luigi Menabrea sobre a Máquina Analítica de Charles Babbage, a chamada Nota G: um procedimento detalhado para calcular os números de Bernoulli, considerado um dos primeiros programas da história (Menabrea; Lovelace, 1843). A máquina nunca foi construída, mas a nota já trata de repetição de operações e de reaproveitamento de resultados intermediários, preocupações que hoje associamos à eficiência.

Em 1936, Alan Turing propôs um modelo abstrato de computação, a máquina que leva seu nome, para responder ao problema da decisão formulado por Hilbert (Turing, 1937); o artigo foi publicado em partes no fim de 1936, no volume do periódico datado de 1937. O modelo define o que significa um procedimento ser computável e, por consequência, oferece a base para medir quantos passos uma computação exige. Quase trinta anos depois, Hartmanis e Stearns (1965) usaram justamente máquinas de Turing para formalizar a ideia de classes de complexidade, classificando problemas pelo tempo necessário em função do tamanho da entrada. Esse trabalho é considerado o marco fundador da teoria da complexidade computacional.

Em 1945, o relatório de John von Neumann sobre o EDVAC descreveu a arquitetura de programa armazenado, em que instruções e dados ficam na mesma memória (Von Neumann, 1945). Essa organização, adotada até hoje, tornou possível tratar programas como dados e, mais tarde, criar compiladores e sistemas operacionais. As máquinas dessa geração, porém, tinham memórias de poucos milhares de palavras e executavam milhares de operações por segundo. Nessas condições, um algoritmo que precisasse de memória extra proporcional à entrada simplesmente não cabia, e a economia de espaço era tão importante quanto a de tempo.

## Transistor, circuito integrado e a Lei de Moore

A substituição das válvulas por transistores, nos anos 1950, e depois a integração de vários transistores em um único chip mudaram a escala do problema. Em 1965, Gordon Moore observou que o número de componentes por circuito integrado com custo mínimo vinha dobrando a cada ano e previu que a tendência continuaria (Moore, 1965). A tendência ficou conhecida como Lei de Moore e orientou a indústria por décadas.

Um segundo fenômeno, menos conhecido, foi tão importante quanto: o escalonamento descrito por Dennard *et al.* (1974). Ao reduzir as dimensões de um transistor por um fator *k*, também se reduzem a tensão e a corrente, de modo que a densidade de potência permanece constante. Na prática, cada nova geração de chips trazia mais transistores, mais rápidos, sem aumentar o consumo por área. Foi esse efeito que permitiu elevar a frequência dos processadores de alguns megahertz, no fim dos anos 1970, para alguns gigahertz no início dos anos 2000.

## Memória e armazenamento

A memória acompanhou o processador em capacidade, mas não em velocidade. A capacidade passou de kilobytes, nos primeiros computadores pessoais, para gigabytes nos aparelhos atuais, e o armazenamento migrou de fitas e discos magnéticos para memórias de estado sólido. O tempo de acesso à memória principal, porém, diminuiu muito mais devagar que o tempo de um ciclo do processador. Para compensar essa diferença, os processadores passaram a usar hierarquias de memória *cache* em vários níveis, e o padrão de acesso de um algoritmo à memória passou a influenciar seu desempenho real tanto quanto o número de operações.

Essa mudança ajuda a explicar por que dois algoritmos da mesma classe assintótica podem ter tempos bem diferentes, e por que algoritmos simples, com acessos sequenciais à memória, costumam vencer em entradas pequenas. O experimento da seção 6 mostra esse efeito.

## O fim do ganho automático de desempenho

Por volta de 2005, o escalonamento de Dennard deixou de valer: a tensão não podia mais ser reduzida na mesma proporção, e a potência dissipada passou a limitar o aumento de frequência. Sutter (2005) resumiu a consequência para o software no artigo *The free lunch is over*: os programas deixariam de ficar mais rápidos automaticamente a cada nova geração de processadores, e o ganho passaria a depender de paralelismo, com vários núcleos executando ao mesmo tempo.

Hennessy e Patterson (2019) descrevem o cenário atual como o fim simultâneo da Lei de Moore, em sua forma clássica, e do escalonamento de Dennard. A resposta da indústria tem sido a especialização: unidades de processamento gráfico, processadores para redes neurais e outras arquiteturas dedicadas a um domínio. Para quem projeta algoritmos, isso significa que o desempenho passou a depender também de como o algoritmo se divide entre núcleos e de como ele usa a hierarquia de memória.

## O eixo Software: linguagens, sistemas e bibliotecas

A evolução do software acompanhou a do hardware e, em vários momentos, determinou como os algoritmos passaram a ser escritos e avaliados. Nos primeiros computadores, programava-se em linguagem de máquina, e a eficiência dependia de truques específicos de cada modelo. O FORTRAN, entregue pela IBM em 1957, mostrou que um compilador podia traduzir fórmulas escritas em notação próxima da matemática para código de máquina quase tão eficiente quanto o escrito à mão (Backus *et al.*, 1957). A partir daí, o algoritmo passou a ser descrito em uma linguagem independente da máquina, e a análise de sua eficiência pôde se separar dos detalhes do processador.

As linguagens de alto nível também abriram caminho para algoritmos mais eficientes. Hoare (1962) publicou o *Quicksort*, que ordena dentro do próprio vetor dividindo-o em partes menores em torno de um elemento de referência; o método tem custo médio O(*n* log *n*) e usa pouca memória extra, uma vantagem decisiva nas máquinas da época. A recursão, oferecida por linguagens como o ALGOL 60, tornou natural descrever algoritmos de divisão e conquista como esse e como a ordenação por intercalação usada no estudo de caso. Na mesma máquina, a troca de um método quadrático por um desses métodos produz um ganho que nenhuma melhoria de hardware da época alcançaria.

No fim dos anos 1960, a chamada crise do software levou à programação estruturada. Dijkstra (1968) argumentou que o uso indiscriminado de desvios incondicionais (*go to*) tornava os programas difíceis de entender e de provar corretos. Programas organizados em sequência, decisão e repetição são justamente os que se prestam à contagem de operações usada na análise de complexidade: um laço dentro de outro sugere um custo quadrático; um laço que divide o problema ao meio sugere um custo logarítmico. No mesmo período, Knuth começou a publicar *The Art of Computer Programming*, que tratou a análise matemática de algoritmos como disciplina própria, com a ordenação e a busca no centro do terceiro volume (Knuth, 1998).

Os anos 1970 trouxeram sistemas que dependiam diretamente de algoritmos eficientes. O Unix, reescrito em C em 1973 (Ritchie; Thompson, 1974), tornou-se conhecido por ferramentas pequenas que processam texto em fluxo, como `sort` e `grep`. O modelo relacional de Codd (1970) separou a descrição lógica dos dados da forma como eles são armazenados; com isso, a escolha do algoritmo de consulta passou a caber ao sistema gerenciador de banco de dados, que pode usar estruturas de índice para não percorrer todos os registros.

Por fim, a consolidação de bibliotecas padrão mudou a prática cotidiana: em vez de implementar cada ordenação ou estrutura de dados, o programador passou a escolher entre implementações prontas, cuja complexidade é documentada. Essa mudança não eliminou a necessidade de entender complexidade; ela a deslocou para a escolha da estrutura certa, como mostram o exemplo da busca do Museu do Software (seção 7) e o uso de algoritmos híbridos na biblioteca do Java (seção 3).

# A evolução da computação e o desenvolvimento de algoritmos

A relação entre hardware e algoritmos é de mão dupla. De um lado, cada fase do hardware mudou o que era considerado um bom algoritmo. Com memórias pequenas, valorizavam-se métodos que ordenam no próprio vetor, sem cópia; com dados maiores que a memória principal, surgiram os algoritmos de ordenação externa, que leem e gravam blocos em fita ou disco (Knuth, 1998); com processadores de vários núcleos, ganharam espaço os algoritmos que dividem o problema em partes independentes, como a ordenação por intercalação, que se paraleliza naturalmente.

De outro lado, os avanços algorítmicos produziram ganhos comparáveis ou maiores que os do hardware. Um relatório do Conselho de Assessores em Ciência e Tecnologia da Presidência dos Estados Unidos cita o caso de um modelo de planejamento da produção resolvido por programação linear: em 1988, sua solução levaria cerca de 82 anos; em 2003, cerca de um minuto. Do ganho total, de aproximadamente 43 milhões de vezes, um fator de cerca de 1.000 veio de processadores mais rápidos e um fator de cerca de 43.000 veio de algoritmos melhores (President's Council of Advisors on Science and Technology, 2010).

Mesmo nas bibliotecas de uso diário, a escolha do algoritmo acompanha o hardware. A biblioteca padrão do Java 21, usada no experimento deste relatório, ordena vetores de tipos primitivos com o *Dual-Pivot Quicksort* e listas de objetos com o *TimSort*, que combina intercalação com ordenação por inserção em trechos pequenos (Oracle, 2023). A combinação existe justamente porque a inserção, apesar de ser O(n²), é mais rápida que a intercalação para poucos elementos, como o experimento confirma.

# Complexidade de algoritmos

## Complexidade temporal e espacial

Analisar um algoritmo é prever os recursos que ele consome. Os dois recursos principais são o **tempo**, medido pelo número de operações elementares executadas (comparações, atribuições, acessos à memória), e o **espaço**, medido pela memória adicional necessária além da própria entrada (Cormen *et al.*, 2012). Contar operações em vez de segundos torna a análise independente da máquina: o mesmo algoritmo executa o mesmo número de comparações em um computador de 1970 ou de 2026, mas cada comparação leva tempos muito diferentes.

O custo é expresso em função do tamanho da entrada, *n*. Como entradas diferentes de mesmo tamanho podem exigir esforços diferentes, distinguem-se três situações: o **melhor caso**, o **pior caso** e o **caso médio**. A ordenação por inserção, por exemplo, faz cerca de *n* comparações quando o vetor já está ordenado, mas cerca de *n*²/2 quando ele está em ordem inversa. Em geral, o pior caso é o mais usado, porque oferece uma garantia válida para qualquer entrada (Ziviani, 2011).

## Notação assintótica

Para valores grandes de *n*, os termos de menor grau e as constantes multiplicativas perdem importância diante do termo dominante. A notação assintótica formaliza essa ideia (Cormen *et al.*, 2012; Knuth, 1976):

- *f*(*n*) = O(*g*(*n*)) quando existem constantes positivas *c* e *n*₀ tais que *f*(*n*) ≤ *c*·*g*(*n*) para todo *n* ≥ *n*₀. É um limite superior: o algoritmo não cresce mais rápido que *g*.
- *f*(*n*) = Ω(*g*(*n*)) quando *f*(*n*) ≥ *c*·*g*(*n*) a partir de algum *n*₀. É um limite inferior.
- *f*(*n*) = Θ(*g*(*n*)) quando valem as duas condições ao mesmo tempo. É um limite justo.

Knuth (1976) defendeu o uso conjunto das três notações justamente para evitar o hábito de usar O como se fosse um limite exato. Por exemplo, a ordenação por inserção é O(*n*²) e também Ω(*n*) no melhor caso; no pior caso, ela é Θ(*n*²).

## Por que a notação assintótica importa

A notação assintótica separa duas grandezas que costumam ser confundidas. O **desempenho** é o tempo efetivamente medido: depende do processador, da memória, do compilador e da linguagem. A **taxa de crescimento** descreve como o custo aumenta quando a entrada aumenta: depende apenas do algoritmo. Uma máquina mais rápida reduz as constantes; ela não muda a taxa de crescimento.

A Tabela 1 mostra quantas operações cada classe exige para alguns tamanhos de entrada. Os valores são calculados diretamente pelas fórmulas, sem considerar constantes.

::: {custom-style="Table Caption"}
Tabela 1 — Número de operações por classe de complexidade
:::

| *n* | log₂ *n* | *n* | *n* log₂ *n* | *n*² | 2ⁿ |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 10 | 3,3 | 10 | 33 | 100 | 1.024 |
| 1.000 | 10 | 1.000 | 9.966 | 10⁶ | ≈ 10³⁰¹ |
| 10⁶ | 20 | 10⁶ | ≈ 2 × 10⁷ | 10¹² | — |
| 10⁹ | 30 | 10⁹ | ≈ 3 × 10¹⁰ | 10¹⁸ | — |

::: {custom-style="Fonte"}
Fonte: elaborado pela equipe (2026).
:::

Com *n* = 10⁹, a diferença entre *n* log *n* e *n*² é de cerca de 30 milhões de vezes. Nenhum avanço de hardware dentro de uma geração humana compensa uma diferença dessa ordem.

# Ordenação: O(n²) versus O(n log n)

## Ordenação por inserção

A ordenação por inserção percorre o vetor da esquerda para a direita. A cada passo, o elemento atual é deslocado para a esquerda até encontrar sua posição entre os elementos já ordenados, como quem organiza cartas na mão (Cormen *et al.*, 2012). No pior caso, o elemento *i* é comparado com os *i* − 1 anteriores, e o total de comparações é 1 + 2 + ... + (*n* − 1) = *n*(*n* − 1)/2, ou seja, Θ(*n*²). No caso médio, com dados aleatórios, cada elemento percorre em média metade dos anteriores, e o custo continua Θ(*n*²). O algoritmo ordena no próprio vetor, com espaço extra O(1), e é estável.

## Ordenação por intercalação

A ordenação por intercalação (*merge sort*) aplica a estratégia de divisão e conquista: divide o vetor em duas metades, ordena cada uma recursivamente e intercala as duas metades ordenadas em uma só (Cormen *et al.*, 2012). A intercalação de *n* elementos custa Θ(*n*), e o tempo total obedece à recorrência *T*(*n*) = 2*T*(*n*/2) + Θ(*n*), cuja solução é Θ(*n* log *n*). A árvore de recursão tem log₂ *n* níveis, e cada nível processa os *n* elementos uma vez. Em troca, a versão usual precisa de um vetor auxiliar, com espaço extra Θ(*n*).

Esse é um exemplo do compromisso entre tempo e espaço: a intercalação gasta mais memória para economizar tempo. Na época das memórias de poucos kilobytes, esse custo podia inviabilizá-la; hoje, raramente é um problema.

## O limite inferior da ordenação por comparação

Qualquer algoritmo que ordena apenas comparando pares de elementos precisa de Ω(*n* log *n*) comparações no pior caso, porque precisa distinguir entre as *n*! ordens possíveis da entrada, e log₂(*n*!) cresce como *n* log₂ *n* (Knuth, 1998; Cormen *et al.*, 2012). Portanto, a intercalação é assintoticamente ótima entre os algoritmos baseados em comparação: nenhum avanço de hardware ou de técnica permite ordenar por comparação em tempo menor que essa classe.

# Estudo de caso: experimento de desempenho

## Objetivo e método

O experimento mede o tempo real das duas ordenações para verificar se o crescimento observado segue as previsões teóricas: ao dobrar *n*, o tempo da inserção deveria multiplicar-se por cerca de 4, e o da intercalação por pouco mais de 2.

- **Algoritmos:** ordenação por inserção e ordenação por intercalação de cima para baixo, implementadas em Java (arquivo `experimento/Ordenacao.java`).
- **Dados:** vetores de inteiros aleatórios gerados por `java.util.Random` com semente fixa, de modo que os dois algoritmos recebem exatamente os mesmos dados e o experimento pode ser repetido.
- **Tamanhos:** 1.000, 2.000, 4.000, 8.000, 16.000, 32.000, 64.000 e 128.000 elementos.
- **Execuções:** antes de qualquer medição, os dois algoritmos são executados 30 vezes sobre um vetor de 8.000 elementos, para que o compilador *just-in-time* da máquina virtual Java otimize o código. Depois, para cada tamanho e algoritmo, há 3 execuções descartadas e 7 execuções medidas.
- **Critério:** é apresentada a **mediana** das 7 execuções, menos sensível a interrupções do sistema que a média. O mínimo e o máximo ficam registrados no arquivo `resultados.csv`.
- **Medição:** `System.nanoTime()` antes e depois da ordenação de uma cópia do vetor. Ao fim de cada execução, o programa confere se o vetor ficou ordenado.
- **Ambiente:** OpenJDK 21.0.13, Linux de 64 bits, processador Intel Xeon a 2,10 GHz com 2 núcleos disponíveis e cerca de 8 GB de memória, em 28/11/2026. O programa usa uma única *thread*.
- **Onde foi executado:** em um ambiente Linux em nuvem disponibilizado por uma ferramenta de inteligência artificial generativa usada pela equipe como assistente no desenvolvimento do projeto. A execução **não** ocorreu em computador dos integrantes. Os arquivos `Ordenacao.java`, `resultados.csv` e `ambiente.txt` permitem repetir a medição em qualquer computador com Java 21; novas medições devem ser registradas à parte, sem substituir estas.

Comando para repetir o experimento: `java Ordenacao.java 7 > resultados.csv`, na pasta `experimento`.

## Resultados

A Tabela 2 apresenta os tempos medianos medidos. As duas últimas colunas mostram por quanto o tempo foi multiplicado em relação ao tamanho anterior (que tem metade dos elementos).

::: {custom-style="Table Caption"}
Tabela 2 — Tempos medianos de ordenação (milissegundos)
:::

| *n* | Inserção | Intercalação | Inserção ÷ intercalação | Razão da inserção | Razão da intercalação |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 1.000 | 0,065 | 0,046 | 1,4 | — | — |
| 2.000 | 0,234 | 0,199 | 1,2 | 3,60 | 4,33 |
| 4.000 | 0,908 | 0,307 | 3,0 | 3,88 | 1,54 |
| 8.000 | 3,515 | 0,671 | 5,2 | 3,87 | 2,19 |
| 16.000 | 13,945 | 1,459 | 9,6 | 3,97 | 2,17 |
| 32.000 | 61,102 | 3,220 | 19,0 | 4,38 | 2,21 |
| 64.000 | 227,212 | 6,743 | 33,7 | 3,72 | 2,09 |
| 128.000 | 952,165 | 13,699 | 69,5 | 4,19 | 2,03 |

::: {custom-style="Fonte"}
Fonte: dados do experimento descrito na seção 6.1 (2026).
:::

O Gráfico 1 mostra os mesmos dados em escalas logarítmicas. Nesse tipo de gráfico, uma função potência aparece como reta, e a inclinação indica o expoente: a reta da inserção é aproximadamente duas vezes mais inclinada que a da intercalação.

::: {custom-style="Table Caption"}
Gráfico 1 — Tempo de ordenação em função do tamanho da entrada
:::

![](grafico-tempos.png){width=15cm}

::: {custom-style="Fonte"}
Fonte: dados do experimento descrito na seção 6.1 (2026).
:::

## Análise

Os resultados confirmam as previsões. A partir de 8.000 elementos, cada vez que a entrada dobrou, o tempo da inserção foi multiplicado por um valor entre 3,72 e 4,38, próximo do fator 4 previsto por Θ(*n*²). O tempo da intercalação foi multiplicado por valores entre 2,03 e 2,21, próximos do fator 2 · log(2*n*)/log(*n*), ligeiramente acima de 2, previsto por Θ(*n* log *n*).

A distância entre os dois algoritmos cresce com a entrada: de 1,4 vez com 1.000 elementos para 69,5 vezes com 128.000. Esse comportamento é a assinatura de classes de complexidade diferentes. Se a diferença fosse só de constante, a razão entre os tempos seria aproximadamente fixa.

Com entradas pequenas, os tempos ficam abaixo de um milissegundo e as duas ordenações são quase equivalentes. As razões da intercalação em 2.000 e 4.000 elementos (4,33 e 1,54) fogem do padrão porque, nessa escala, variações de poucos microssegundos, causadas por coleta de lixo, *cache* e escalonamento do sistema, pesam muito na medição. Isso mostra o limite de medições muito curtas e reforça a escolha da mediana. Mostra também por que bibliotecas reais usam a inserção para trechos pequenos: com poucos elementos, sua simplicidade e seus acessos sequenciais à memória compensam a classe de complexidade pior.

As limitações do experimento devem ser registradas: ele foi feito em uma única máquina, com dados aleatórios (não cobre os casos melhor e pior da inserção) e com implementações didáticas, sem as otimizações das bibliotecas profissionais. Os valores absolutos mudam em outro computador; as razões de crescimento devem se manter.

# Hardware moderno e os limites da complexidade assintótica

Os dados medidos permitem um exercício que resume a tese deste relatório. Suponha um computador 100 vezes mais rápido que o usado no experimento, com o mesmo tempo disponível de cerca de 0,95 segundo, que a inserção levou para ordenar 128.000 elementos.

- Com a **inserção**, o custo cresce com *n*². Ser 100 vezes mais rápido permite processar uma entrada √100 = 10 vezes maior: cerca de 1,3 milhão de elementos no mesmo tempo.
- Com a **intercalação**, o custo cresce com *n* log *n*. Na máquina atual, ela levou 13,7 ms para 128.000 elementos; mantido o mesmo modelo de crescimento, 0,95 segundo seria suficiente para alguns milhões de elementos, ainda sem o ganho de 100 vezes.

Esses valores são estimativas calculadas a partir das medições e do modelo de crescimento, não medições. Ainda assim, mostram o essencial: trocar de algoritmo, de O(*n*²) para O(*n* log *n*), traz um ganho maior que multiplicar a velocidade do hardware por 100, e esse ganho aumenta com o tamanho da entrada.

O raciocínio vale também no sentido inverso. Um hardware mais rápido melhora o desempenho real de qualquer algoritmo: no experimento, ambos levariam menos tempo em um processador mais moderno. Mas o tamanho máximo de entrada que um algoritmo O(*n*²) consegue tratar cresce apenas com a raiz quadrada do ganho de velocidade, e o de um algoritmo exponencial cresce apenas com o logaritmo desse ganho. Para essas classes, nenhum avanço de hardware muda a conclusão de que o problema não escala.

Um exemplo do próprio Museu do Software ilustra o ponto em escala menor. Na busca da API, uma etapa verificava se cada evento já havia sido encontrado consultando uma lista, operação que percorre a lista inteira, o que levava a O(*n* · *k*) para *n* eventos e *k* resultados. A troca da lista por um conjunto com tabela de dispersão (`HashSet`), com consulta em tempo constante em média, reduziu a etapa para O(*n*). Com os 71 eventos atuais, a diferença é imperceptível; com um acervo de milhões de itens, seria decisiva.

Há, por fim, limites que o hardware moderno torna mais visíveis em vez de menos. Os modelos de linguagem atuais usam o mecanismo de atenção dos *Transformers*, cujo custo cresce com o quadrado do tamanho do texto processado (Vaswani *et al.*, 2017). Mesmo com aceleradores especializados, esse crescimento quadrático limita o tamanho dos textos e motivou uma linha inteira de pesquisa sobre variantes mais eficientes da atenção. A história se repete: o hardware avança, os problemas crescem, e a complexidade do algoritmo volta a ser o fator que decide o que é viável.

# Conclusão

A evolução da computação multiplicou por muitas ordens de grandeza a capacidade de processamento, de memória e de armazenamento. Esse progresso, porém, não tornou a análise de algoritmos menos importante. Ele mudou a natureza dos problemas: dos programas que precisavam caber em poucos kilobytes passou-se a programas que precisam explorar a hierarquia de memória e vários núcleos, e o fim do ganho automático de frequência devolveu ao software a responsabilidade pelo desempenho.

A notação assintótica permite separar o que depende da máquina (as constantes) do que depende do algoritmo (a taxa de crescimento). O experimento realizado confirmou essa separação com dados reais: ao dobrar a entrada, a ordenação por inserção ficou cerca de quatro vezes mais lenta, e a ordenação por intercalação, cerca de duas vezes; com 128.000 elementos, a diferença entre elas chegou a quase 70 vezes, e continuaria crescendo.

Conclui-se que o hardware moderno melhora o desempenho real de todos os algoritmos, mas não altera sua classe de complexidade. Ele amplia o tamanho dos problemas tratáveis por um fator limitado, enquanto a escolha de um algoritmo de classe melhor oferece ganhos que crescem com a entrada. Por isso, a análise de complexidade continua sendo o critério que decide se uma solução escala.

# Referências {.unnumbered}

::: {custom-style="Referencias"}
ASSOCIAÇÃO BRASILEIRA DE NORMAS TÉCNICAS. **ABNT NBR 6023**: informação e documentação: referências: elaboração. 3. ed. Rio de Janeiro: ABNT, 2025.

ASSOCIAÇÃO BRASILEIRA DE NORMAS TÉCNICAS. **ABNT NBR 10520**: informação e documentação: citações em documentos: apresentação. 2. ed. Rio de Janeiro: ABNT, 2023.

ASSOCIAÇÃO BRASILEIRA DE NORMAS TÉCNICAS. **ABNT NBR 10719**: informação e documentação: relatório técnico e/ou científico: apresentação. 4. ed. Rio de Janeiro: ABNT, 2015.

BACKUS, John W. *et al*. The FORTRAN automatic coding system. *In*: WESTERN JOINT COMPUTER CONFERENCE, 1957, Los Angeles. **Proceedings** [...]. New York: ACM, 1957. p. 188-198.

CODD, Edgar F. A relational model of data for large shared data banks. **Communications of the ACM**, New York, v. 13, n. 6, p. 377-387, jun. 1970.

CORMEN, Thomas H. *et al*. **Algoritmos**: teoria e prática. 3. ed. Rio de Janeiro: Elsevier, 2012.

DENNARD, Robert H. *et al*. Design of ion-implanted MOSFET's with very small physical dimensions. **IEEE Journal of Solid-State Circuits**, New York, v. 9, n. 5, p. 256-268, out. 1974.

DIJKSTRA, Edsger W. Go to statement considered harmful. **Communications of the ACM**, New York, v. 11, n. 3, p. 147-148, mar. 1968.

HARTMANIS, Juris; STEARNS, Richard E. On the computational complexity of algorithms. **Transactions of the American Mathematical Society**, Providence, v. 117, p. 285-306, maio 1965. DOI: https://doi.org/10.1090/S0002-9947-1965-0170805-7.

HENNESSY, John L.; PATTERSON, David A. A new golden age for computer architecture. **Communications of the ACM**, New York, v. 62, n. 2, p. 48-60, fev. 2019. DOI: https://doi.org/10.1145/3282307.

HOARE, Charles A. R. Quicksort. **The Computer Journal**, Oxford, v. 5, n. 1, p. 10-16, 1962. DOI: https://doi.org/10.1093/comjnl/5.1.10.

KNUTH, Donald E. Big omicron and big omega and big theta. **ACM SIGACT News**, New York, v. 8, n. 2, p. 18-24, abr./jun. 1976. DOI: https://doi.org/10.1145/1008328.1008329.

KNUTH, Donald E. **The art of computer programming**: sorting and searching. 2. ed. Reading: Addison-Wesley, 1998. v. 3.

MENABREA, Luigi F.; LOVELACE, Ada A. Sketch of the analytical engine invented by Charles Babbage, with notes by the translator. **Scientific Memoirs**, London, v. 3, p. 666-731, 1843.

MOORE, Gordon E. Cramming more components onto integrated circuits. **Electronics**, New York, v. 38, n. 8, p. 114-117, 19 abr. 1965.

ORACLE. **Class Arrays**: Java SE 21 & JDK 21. [*S. l.*]: Oracle, 2023. Disponível em: https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/util/Arrays.html. Acesso em: 28 nov. 2026.

PRESIDENT'S COUNCIL OF ADVISORS ON SCIENCE AND TECHNOLOGY (Estados Unidos). **Designing a digital future**: federally funded research and development in networking and information technology. Washington, DC: Executive Office of the President, 2010.

RITCHIE, Dennis M.; THOMPSON, Ken. The UNIX time-sharing system. **Communications of the ACM**, New York, v. 17, n. 7, p. 365-375, jul. 1974.

SUTTER, Herb. The free lunch is over: a fundamental turn toward concurrency in software. **Dr. Dobb's Journal**, San Francisco, v. 30, n. 3, mar. 2005.

TURING, Alan M. On computable numbers, with an application to the Entscheidungsproblem. **Proceedings of the London Mathematical Society**, London, s. 2, v. 42, n. 1, p. 230-265, 1937. DOI: https://doi.org/10.1112/plms/s2-42.1.230.

VASWANI, Ashish *et al*. Attention is all you need. *In*: CONFERENCE ON NEURAL INFORMATION PROCESSING SYSTEMS, 31., 2017, Long Beach. **Advances in Neural Information Processing Systems 30**. Red Hook: Curran Associates, 2017. p. 5998-6008.

VON NEUMANN, John. **First draft of a report on the EDVAC**. Philadelphia: Moore School of Electrical Engineering, University of Pennsylvania, 1945.

ZIVIANI, Nivio. **Projeto de algoritmos**: com implementações em Pascal e C. 3. ed. rev. e ampl. São Paulo: Cengage Learning, 2011.
:::
