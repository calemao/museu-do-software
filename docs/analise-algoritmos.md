# Análise de algoritmos

Este documento analisa os algoritmos que o Museu do Software realmente executa, com sua complexidade de tempo e de espaço, e organiza o material para o relatório técnico de Análise e Projeto de Algoritmos ("A Evolução da Computação e seus Impactos na Complexidade de Algoritmos", seção 7).

Notação usada:

- *n*: número de eventos do acervo (71 hoje);
- *k*: número de eventos encontrados numa busca;
- *L*: tamanho total dos textos percorridos, em caracteres;
- *m*: tamanho do termo buscado;
- *p* e *t*: número de personagens (50) e de tecnologias (42).

## 1. Ordem cronológica do acervo

**Onde:** `api/.../servico/Cronologia.java` e `app/src/app/core/rotulos.ts` (`emOrdemCronologica`).

Datas de verbetes históricos são irregulares: "1843", "cerca de 1950", "1942–1945", "08/2024". Compará-las como texto dá resultados errados ("1969" vem depois de "08/2024" em ordem alfabética). A solução converte cada evento numa chave inteira:

```java
public static long chave(Evento e) {
    long ano = e.getAno() == null ? 0 : e.getAno();
    long mes = e.getMes() == null ? 0 : e.getMes();
    long dia = e.getDia() == null ? 0 : e.getDia();
    long id = e.getId() == null ? 0 : e.getId();
    return ((ano * 100 + mes) * 100 + dia) * 100_000L + id;
}

public static final Comparator<Evento> ORDEM = Comparator
        .comparing((Evento e) -> e.getPeriodo().getOrdem())
        .thenComparingLong(Cronologia::chave);
```

- **Chave:** O(1) por evento. Mês ou dia desconhecidos valem 0, então o evento fica no início do intervalo conhecido, antes dos eventos do mesmo ano com data completa. O `id` no fim desempata e torna a ordem total e determinística.
- **Ordenação:** `stream().sorted(ORDEM)` usa o TimSort da biblioteca Java (merge sort adaptativo e estável): **O(n log n)** no pior caso, **O(n)** quando a entrada já está quase ordenada, espaço O(n).
- **No front-end:** a API envia `chaveCronologica` pronta. `emOrdemCronologica` copia a lista (O(n)) e ordena com `Array.prototype.sort`, estável desde o ES2019: O(n log n), sem alterar a lista original.
- **Por que não ordenar no banco?** Com *n* = 71, ordenar em memória custa microssegundos e mantém a regra num lugar só, testada em `CronologiaTest`. Com milhões de linhas, o certo seria um `ORDER BY` sobre uma coluna indexada com a chave, para o banco devolver os dados já ordenados (O(log n) para localizar a página no índice, em vez de ordenar tudo a cada pedido).

## 2. Busca sem acentos

**Onde:** `CatalogoService.buscar` e `Texto.java` (API); `shared/destaque-termo.ts` (front, destaca o termo achado).

```java
static String normalizar(String texto) {
    return Normalizer.normalize(texto, Normalizer.Form.NFD)   // "ç" vira "c" + cedilha combinante
            .replaceAll("\\p{M}", "")                         // remove as marcas combinantes
            .toLowerCase(Locale.ROOT);
}
```

Passos da busca:

1. Normalizar o termo: O(m).
2. Percorrer os *n* eventos e testar título e resumo: normalizar é linear no tamanho de cada texto, e `String.contains` é, no pior caso, O(|texto| · m). Somando todos, **O(L · m)** no pior caso, e na prática perto de O(L), porque termos de busca têm poucos caracteres.
3. Percorrer de novo os eventos que não apareceram no passo 2 e testar o texto ampliado (sem as marcações internas): mesma ordem, O(L · m).
4. Se `ordem=cronologica`, ordenar os *k* achados: O(k log k).
5. Filtrar personagens e tecnologias pelo nome: O((p + t) · m).

**Melhoria aplicada nesta rodada.** O passo 3 consultava se o evento já tinha sido achado com `List.contains`, que percorre a lista: O(k) por evento, **O(n · k)** no total e O(n²) no pior caso (termo que aparece em todos os títulos). A versão atual guarda os achados num `HashSet`, com consulta O(1) em média, e o passo cai para **O(n)** mais o custo do texto:

```java
// antes
.filter(e -> !noResumo.contains(e) && ...)
// depois
Set<Evento> jaAchados = new HashSet<>(noResumo);
.filter(e -> !jaAchados.contains(e) && ...)
```

Com 71 eventos a diferença não é perceptível: são no máximo 71 × 71 = 5.041 comparações. O exemplo vale pelo princípio, que é o tema do relatório: o que importa a longo prazo é a taxa de crescimento, não o tempo com os dados de hoje.

**Limite conhecido.** A busca é linear no tamanho do acervo a cada pedido. Para um acervo grande, o próximo passo seria um índice invertido (termo → lista de eventos), como os de mecanismos de busca, ou a busca textual do próprio PostgreSQL. A consulta passaria a depender do número de resultados, e não do tamanho de todos os textos.

## 3. Interpretação do texto ampliado

**Onde:** `app/src/app/shared/texto-rico.parser.ts` (`analisar` e `inline`).

Os verbetes são escritos num Markdown reduzido (`## Seção`, `- lista`, `> destaque`, `:: data | marco`, `[[imagem N]]`, `[[interativo nome]]`, blocos de código). O parser é uma **máquina de estados de uma passada**:

- divide o texto em linhas e lê cada uma uma única vez;
- tem dois estados, "dentro de bloco de código" e "fora", e no estado "fora" testa uma lista fixa de padrões ancorados no início da linha (expressões regulares sem retrocesso catastrófico);
- agrupa linhas consecutivas do mesmo tipo (itens de lista, marcos, linhas de destaque) olhando só o último bloco criado, em O(1).

Complexidade: **O(L)** em tempo e em espaço para um texto de *L* caracteres, porque cada caractere é visitado um número constante de vezes. O verbete mais longo é interpretado em menos de um milissegundo. Os casos estão em `texto-rico.parser.spec.ts`.

## 4. Geração das migrações a partir da planilha

**Onde:** `scripts/gerar_acervo.py` e `scripts/gerar_textos.py`.

- Leitura dos arquivos: O(N), com *N* o total de linhas.
- Validação de referências (link interno para slug inexistente, imagem fora da faixa, interativo desconhecido): os slugs e os nomes válidos ficam em conjuntos (`set`), e cada consulta é O(1) em média, então validar *r* referências custa O(r) em vez de O(r · n).
- Escrita do SQL: linear no tamanho da saída.

O total é linear no tamanho do conteúdo, e a geração completa leva menos de um segundo.

## 5. Algoritmos dos interativos

Os interativos dos verbetes mostram, de forma visual, algoritmos clássicos:

| Interativo | Algoritmo | Complexidade |
| --- | --- | --- |
| Recursão (`shared/recursao.ts`) | Fatorial recursivo, com a pilha de chamadas desenhada | Tempo O(n), espaço O(n) na pilha; a versão iterativa usaria O(1) de espaço |
| Dígitos do CPF (`shared/cpf-digitos.ts`) | Soma ponderada módulo 11 | O(1): sempre 9 ou 10 dígitos |
| Máquina de Turing (`shared/maquina-turing.ts`) | Simulação passo a passo de uma máquina com fita | O(s) para *s* passos; cada passo consulta a tabela de transições em O(1) |
| Atenção (`shared/atencao.ts`) | Pesos de atenção de um Transformer, de forma simplificada | O(w²) para *w* palavras: cada palavra "olha" para todas as outras, o custo que motivou pesquisas de atenção eficiente |
| Geração de texto (`shared/fluxo-llm.ts`) | Geração de um token por vez | O(T) passos para *T* tokens; num modelo real, cada passo custa O(T) por causa da atenção, o que leva a O(T²) |

## 6. Outros pontos analisados

- **Ordem das exposições** (`CatalogoService.listarExposicoes`): o comparador calcula o evento mais antigo de cada exposição a cada comparação, então custa O(x log x · e) para *x* exposições com até *e* eventos. Com *x* = 7, não compensa mudar. Para muitas exposições, o certo seria calcular a chave uma vez por exposição (O(x · e + x log x)).
- **Contagens das estatísticas** (`InteracaoRepository`): `GROUP BY` no banco. O banco percorre a tabela de interações uma vez, O(i) para *i* interações; o Java só converte as linhas agregadas em mapa.
- **Cache do service worker:** a estratégia *freshness* tenta a rede por até 6 s e, se falhar, usa a última resposta guardada. O custo de uma consulta ao cache não depende do número de páginas guardadas na prática (limite de 400 respostas).

## 7. Roteiro do relatório técnico (APA)

O PDF pede um relatório técnico em PDF, nas normas ABNT, com o tema "A Evolução da Computação e seus Impactos na Complexidade de Algoritmos". O relatório é um entregável separado. Este roteiro liga a estrutura pedida ao conteúdo do museu e aos exemplos acima.

1. **Introdução.** Problema: computadores ficaram milhões de vezes mais rápidos; isso tornou a análise de algoritmos menos importante? Objetivo do relatório e método (revisão histórica mais exemplos medidos no próprio sistema).
2. **Contextualização histórica.** Use os verbetes do museu como linha do tempo: Nota G de Ada Lovelace (1843), máquina de Turing (1936), programa armazenado do EDVAC (1945), FORTRAN (1957) e a busca por compiladores eficientes, Unix e C (anos 1970), internet e a escala de dados (anos 1990), Transformer e o custo quadrático da atenção (2017). Cada verbete do museu já traz fontes que podem ir para as referências.
3. **Relação com a complexidade de algoritmos.**
   - Diferença entre **desempenho** (tempo medido, que depende do hardware) e **complexidade assintótica** (taxa de crescimento, que não depende).
   - Exemplo do museu: ordenar 71 eventos leva microssegundos tanto em O(n log n) quanto em O(n²); com 10 milhões de registros, O(n²) é inviável em qualquer hardware.
   - Exemplo da busca: a troca de `List.contains` por `HashSet` (seção 2), de O(n · k) para O(n).
   - Hardware mais rápido aumenta o tamanho de problema que cabe no mesmo tempo, mas o ganho é proporcional ao hardware, enquanto a diferença entre classes de complexidade cresce com *n*.
   - Novos limites: memória e cache, paralelismo, e o custo quadrático da atenção nos modelos de linguagem.
4. **Conclusão.** A evolução do hardware não eliminou a análise de complexidade: ela continua sendo o que decide se um problema escala.
5. **Referências (ABNT).** Ver as fontes dos verbetes em `/referencias`. Clássicos sugeridos: CORMEN, T. H. et al. *Algoritmos: teoria e prática*; KNUTH, D. E. *The Art of Computer Programming*; TURING, A. M. On computable numbers... (1936); VASWANI, A. et al. Attention is all you need (2017).

Sugestão de medição para o relatório: rodar uma ordenação O(n²) (inserção) e uma O(n log n) (a da biblioteca) com *n* = 71, 10³, 10⁴ e 10⁵ e montar uma tabela de tempos. Os números devem ser medidos, não estimados.
