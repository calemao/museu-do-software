::: {custom-style="Capa"}
**FACULDADE SENAI FATESG**

**CURSO DE ENGENHARIA DE SOFTWARE**

**PARADIGMAS DE LINGUAGEM DE PROGRAMAÇÃO**

&nbsp;

&nbsp;

CHRISTIAN AMSBERG JANNER

LUCCA LOPES ARAÚJO

LUCAS VALADARES

&nbsp;

&nbsp;

**MUSEU DO SOFTWARE:** paradigmas de programação no código, critério por critério

&nbsp;

&nbsp;

&nbsp;

&nbsp;

&nbsp;

&nbsp;

&nbsp;

Goiânia

2026
:::

::: quebra
:::

::: {custom-style="Capa"}
CHRISTIAN AMSBERG JANNER

LUCCA LOPES ARAÚJO

LUCAS VALADARES

&nbsp;

&nbsp;

**MUSEU DO SOFTWARE:** paradigmas de programação no código, critério por critério

&nbsp;
:::

::: {custom-style="Natureza"}
Trabalho apresentado à disciplina de Paradigmas de Linguagem de Programação do curso de Engenharia de Software da Faculdade SENAI FATESG, como parte do Projeto Integrador 2026/2.

Professor da disciplina: Allan da Silva Braga

Professora líder do Projeto Integrador: Carmen Cecilia Centeno da Silva
:::

::: {custom-style="Capa"}
&nbsp;

&nbsp;

&nbsp;

&nbsp;

Goiânia

2026
:::

::: quebra
:::

::: {.resumo titulo="Resumo"}
Este trabalho mostra onde e como os paradigmas de programação foram aplicados no código do Museu do Software, desenvolvido no Projeto Integrador 2026/2 da Faculdade SENAI FATESG, para a disciplina de Paradigmas de Linguagem de Programação. O sistema combina a orientação a objetos, na API em Java 21 com Spring Boot e nos serviços do aplicativo; a programação funcional, nas transformações de dados com *streams*, funções puras e imutabilidade; e a programação reativa e declarativa, na interface em Angular com *signals*, RxJS e *templates* declarativos. Cada um dos dez critérios de avaliação é examinado numa seção própria, com trechos reais do código, o caminho de cada arquivo e uma avaliação do quanto foi atendido. Sete critérios estão atendidos e três têm ressalvas registradas: a herança aparece só a partir de classes do Java e do Spring, por decisão de projeto; o padrão arquitetural é o de camadas, e não a arquitetura limpa; e os comentários ocupam menos de 5% das linhas, concentrados nas regras que não são óbvias.

**Palavras-chave:** paradigmas de programação; orientação a objetos; programação funcional; programação reativa; Angular.
:::

::: {.resumo titulo="Abstract"}
This work shows where and how programming paradigms were applied in the code of the Software Museum, developed in the 2026/2 Integrative Project at Faculdade SENAI FATESG, for the Programming Language Paradigms course. The system combines object orientation, in the Java 21 and Spring Boot API and in the application services; functional programming, in data transformations with streams, pure functions and immutability; and reactive and declarative programming, in the Angular interface with signals, RxJS and declarative templates. Each of the ten assessment criteria is examined in its own section, with real code excerpts, the path of each file and an assessment of how far it was met. Seven criteria are met and three have recorded reservations: inheritance appears only from Java and Spring classes, by design decision; the architectural pattern is layered rather than clean architecture; and comments take up less than 5% of the lines, concentrated on rules that are not obvious.

**Keywords:** programming paradigms; object orientation; functional programming; reactive programming; Angular.
:::

::: {.lista tipo="Quadro"}
:::

::: {.lista tipo="Tabela"}
:::

::: sumario
:::

::: fim-pretextual
:::

# Introdução

O Projeto Integrador (Faculdade SENAI FATESG, 2026) pede que a solução mostre onde e como os paradigmas de programação foram aplicados. Este documento percorre os dez critérios de avaliação da disciplina, um por seção, com trechos reais do código, o caminho de cada arquivo e uma avaliação honesta do quanto cada critério é atendido.

O projeto combina três paradigmas:

- **Orientação a objetos**, na API (Java 21 com Spring Boot) e nos serviços do aplicativo.
- **Programação funcional**, nas transformações de dados (streams do Java, funções puras e imutabilidade).
- **Programação reativa e declarativa**, na interface (Angular com *signals*, RxJS e templates declarativos).

O @qd-partes indica onde está cada parte do código analisado.

::: {.quadro #qd-partes titulo="Partes do código analisadas" fonte="Elaborado pelos autores (2026)."}
| Parte | Pasta | Tecnologia |
| --- | --- | --- |
| API | `api/src/main/java/br/com/museudosoftware/` | Java 21, Spring Boot 3.4.5, Spring Data JPA |
| Aplicativo | `app/src/app/` | Angular 22, TypeScript 6 com `strict` e `strictTemplates` |
:::

O código está no repositório do projeto (Janner; Araújo; Valadares, 2026), em <https://github.com/calemao/museu-do-software>. Nos caminhos abaixo, `api/.../` abrevia `api/src/main/java/br/com/museudosoftware/`.

## Observação sobre o enunciado

No PDF do PI, a seção 4 (Produtos de entrega) tem o item "5- Paradigmas de Linguagem de Programação" só com o título, sem descrição do produto. Na seção 5 (Critérios de avaliação), os critérios de Paradigmas aparecem no item 4, e o item 5 repete o título da disciplina sem conteúdo. A equipe considerou como critérios os dez listados no item 4 da seção 5 e entrega este documento como produto. Se o professor da disciplina esperar outro formato, ele pode ser ajustado.

# Critério 1: classes e objetos

As entidades do domínio são classes Java mapeadas pelo JPA. Cada objeto representa uma linha do banco: `Evento`, `Periodo`, `Eixo`, `Personagem`, `Tecnologia`, `Exposicao`, `Fonte`, `Midia`, `Sessao` e `Interacao`, em `api/.../dominio/`. Os valores fixos de domínio são enumerações (`TipoEvento`, `AlvoTipo`, `TipoPersonagem`, `Precisao`, `Prioridade`), e o banco recusa valores fora delas.

Os serviços também são objetos, criados e ligados pelo Spring. O `InteracaoService` recebe os objetos de que depende pelo construtor:

```java
// api/.../servico/InteracaoService.java
@Service
public class InteracaoService {

    private final SessaoRepository sessoes;
    private final InteracaoRepository interacoes;
    private final Clock relogio;

    public InteracaoService(SessaoRepository sessoes, InteracaoRepository interacoes, Clock relogio) {
        this.sessoes = sessoes;
        this.interacoes = interacoes;
        this.relogio = relogio;
    }
```

No aplicativo, cada tela e cada componente é uma classe TypeScript (`EventoPagina`, `PeriodoPagina`, `EventoCard`, `BarraApp`), e os serviços são classes injetáveis (`ApiService`, `InteracaoService`, `PwaService`, `TemaService`, em `app/src/app/core/`).

**Avaliação: atendido.**

# Critério 2: herança, abstração e polimorfismo

## Herança

A herança aparece onde o framework oferece uma base útil:

- As exceções de negócio estendem `RuntimeException` e herdam mensagem e pilha de chamadas (`api/.../servico/RecursoNaoEncontradoException.java` e `RequisicaoInvalidaException.java`).
- Os nove repositórios estendem a interface genérica `JpaRepository<T, ID>` e herdam `findAll`, `save`, `existsById` e outras operações sem escrever implementação (`api/.../repositorio/`).
- `ConfiguracaoApi` implementa `WebMvcConfigurer` e sobrescreve `addCorsMappings`.

**Não há hierarquia de classes própria entre as entidades**, por decisão de projeto: `Personagem` usa um campo `tipo` (pessoa ou organização) em vez de duas subclasses, para manter as tabelas simples (`docs/decisoes.md`). No aplicativo, os componentes não herdam uns dos outros; o reaproveitamento é feito por composição (um componente usa outro no template), o que não é herança.

## Abstração

- Os serviços dependem de **interfaces** de repositório, não de implementações; o Spring Data gera a implementação em tempo de execução.
- `InteracaoService` depende de `java.time.Clock`, uma abstração do relógio. Em produção é o relógio do sistema (`ConfiguracaoApi.relogio()`); no teste de unidade, um relógio fixo.
- No aplicativo, `Estado<T>` (`app/src/app/core/estado.ts`) abstrai qualquer carga remota em três situações: carregando, erro e dados.

## Polimorfismo

- **Por subtipo:** `ApiExceptionHandler` escolhe a resposta HTTP pela classe da exceção.

```java
// api/.../controlador/ApiExceptionHandler.java
@ExceptionHandler(RecursoNaoEncontradoException.class)
public ProblemDetail naoEncontrado(RecursoNaoEncontradoException ex) {
    return ProblemDetail.forStatusAndDetail(HttpStatus.NOT_FOUND, ex.getMessage());
}

@ExceptionHandler(RequisicaoInvalidaException.class)
public ProblemDetail requisicaoInvalida(RequisicaoInvalidaException ex) {
    return ProblemDetail.forStatusAndDetail(HttpStatus.BAD_REQUEST, ex.getMessage());
}
```

- **Paramétrico (genéricos):** `JpaRepository<Evento, Long>`, `Estado<T>`, `comEstado<T>(...)` e `emOrdemCronologica<T extends { chaveCronologica: number }>` funcionam para qualquer tipo que cumpra o contrato.
- **Comportamento como objeto:** `Cronologia.ORDEM` é um `Comparator<Evento>` passado a `sorted(...)` e `min(...)` em vários pontos do `CatalogoService`.
- **Uniões discriminadas no TypeScript:** `Bloco` (`app/src/app/shared/texto-rico.parser.ts`) une nove formas de bloco de texto. O template escolhe a renderização pelo campo `tipo` com `@switch`, e o compilador confere que cada caso usa os campos certos.

```ts
// app/src/app/shared/texto-rico.parser.ts
export type Bloco =
  | { tipo: 'titulo'; id: string; texto: string }
  | { tipo: 'paragrafo'; partes: Inline[] }
  | { tipo: 'lista'; itens: Inline[][] }
  | { tipo: 'imagem'; indice: number }
  | { tipo: 'interativo'; nome: string }
  // ... mais quatro formas
```

**Avaliação: atendido, com ressalva.** Abstração e polimorfismo aparecem em vários pontos. A herança é usada só a partir de classes e interfaces do Java e do Spring; não há hierarquia criada pela equipe, e isso foi uma escolha documentada.

# Critério 3: encapsulamento e modularização

## Encapsulamento

Nas entidades, os campos são privados, o estado é definido pelo construtor e lido por *getters*. **Nenhuma entidade tem setter público.** O construtor sem argumentos é `protected`, visível só para o JPA.

```java
// api/.../dominio/Interacao.java
public class Interacao {
    private Long id;
    private String sessaoId;
    private TipoEvento tipoEvento;
    private String tela;
    // ...
    protected Interacao() {
    }

    public Interacao(String sessaoId, TipoEvento tipoEvento, String tela,
                     AlvoTipo alvoTipo, String alvoId, LocalDateTime ocorridoEm) { /* ... */ }
```

No aplicativo, `InteracaoService` guarda a sessão em um campo `private` e expõe um único método público, `registrar(...)`. As páginas não sabem como a sessão é criada nem como a chamada HTTP é feita.

## Modularização

- API em pacotes por camada: `controlador`, `servico`, `repositorio`, `dominio`, `dto`, `config`.
- Aplicativo dividido em `core/` (serviços, modelos, funções utilitárias), `pages/` (uma tela por arquivo) e `shared/` (componentes reutilizáveis e os interativos).
- Cada tela é carregada sob demanda (`loadComponent` nas 15 rotas de `app/src/app/app.routes.ts`):

```ts
// app/src/app/app.routes.ts
{
  path: 'periodo/:slug',
  title: `Período · ${TITULO}`,
  loadComponent: () => import('./pages/periodo').then((m) => m.PeriodoPagina),
},
```

- O conteúdo do museu fica separado do código: planilha, pasta `conteudo/` e scripts que geram as migrações do banco.

**Avaliação: atendido.**

# Critério 4: funções e métodos com responsabilidades claras

Cada método faz uma coisa e tem nome que diz qual. No `InteracaoService`, `iniciarSessao` cria a sessão, `registrar` grava uma interação depois de conferir que a sessão existe, `estatisticas` monta os totais e `agora` concentra a leitura do relógio:

```java
// api/.../servico/InteracaoService.java
@Transactional
public InteracaoResponse registrar(InteracaoRequest pedido) {
    if (!sessoes.existsById(pedido.sessaoId())) {
        throw new RecursoNaoEncontradoException("Sessao nao encontrada: " + pedido.sessaoId());
    }
    Interacao interacao = new Interacao(pedido.sessaoId(), pedido.tipoEvento(), pedido.tela(),
            pedido.alvoTipo(), pedido.alvoId(), agora());
    return InteracaoResponse.de(interacoes.save(interacao));
}

private LocalDateTime agora() {
    return LocalDateTime.now(relogio);
}
```

A divisão de responsabilidades também vale entre camadas: o controlador só recebe a requisição e devolve o status; a validação fica nas anotações dos DTOs (Bean Validation); a regra fica no serviço; e o `ApiExceptionHandler` concentra a tradução de erros em respostas HTTP.

No aplicativo, `InteracaoService` separa `registrar` (público, não bloqueia a tela), `enviar` (faz a chamada), `garantirSessao` (cria a sessão uma única vez) e `abrirSessao` (recupera ou cria). As funções de `app/src/app/core/rotulos.ts` (`faixaDoPeriodo`, `dataDoEvento`, `rotuloCategoria`, `emOrdemCronologica`) fazem cada uma uma formatação.

**Avaliação: atendido.**

# Critério 5: streams ou estados reativos no app

## Fluxos com RxJS

Cada carga de dados é um `Observable` transformado por operadores. A função `comEstado` transforma qualquer fluxo em um fluxo de estados (carregando, dados ou erro):

```ts
// app/src/app/core/estado.ts
export function comEstado<T>(fonte: Observable<T>): Observable<Estado<T>> {
  return fonte.pipe(
    map((dados): Estado<T> => ({ carregando: false, erro: null, dados })),
    catchError((e: unknown) => of<Estado<T>>({ carregando: false, erro: mensagemDeErro(e), dados: null })),
    startWith<Estado<T>>({ carregando: true, erro: null, dados: null }),
  );
}
```

## Estado reativo com *signals*

Os componentes guardam estado em *signals*, e os valores derivados (`computed`) se recalculam sozinhos quando a dependência muda:

```ts
// app/src/app/pages/periodo.ts
readonly slug = input.required<string>();

protected readonly dados = toSignal(
  toObservable(this.slug).pipe(
    tap((s) => this.interacoes.registrar('ABRIR_PERIODO', 'periodo', 'PERIODO', s)),
    switchMap((s) => comEstado(combineLatest({ periodos: this.api.periodos(), eventos: this.api.eventosDoPeriodo(s) }))),
  ),
  { initialValue: ESTADO_VAZIO },
);

protected readonly anterior = computed(() => this.dados().dados?.periodos[this.indice() - 1] ?? null);
```

Quando o visitante passa de um período para outro, `slug` muda, `switchMap` cancela o pedido anterior e faz o novo, e `anterior` e `proximo` se atualizam sem código imperativo. O `PwaService` usa o mesmo modelo para `online`, `podeInstalar`, `instalado` e `atualizacaoPronta`, e `effect()` reage a eles em `shared/avisos-pwa.ts`, `shared/visor.ts` e `shared/busca-global.ts`.

## Streams do Java

Na API, as listas são filtradas e transformadas com a Stream API:

```java
// api/.../servico/CatalogoService.java
public List<EventoResumoDto> filtrarEventos(Boolean brasil, String eixoSlug) {
    return emOrdem().stream()
            .filter(e -> brasil == null || e.isBrasil() == brasil)
            .filter(e -> eixoSlug == null || eixoSlug.isBlank() || e.getEixo().getSlug().equals(eixoSlug))
            .map(EventoResumoDto::de).toList();
}
```

## Equivalência com os hooks do React

O enunciado de Construção de Software II cita os hooks do React. A arquitetura em Angular + PWA foi autorizada pela professora líder do Projeto Integrador, Carmen Cecilia Centeno da Silva, e pelo professor de Construção de Software II, Jonatas Edward Dias De Oliveira. Nela, os mesmos conceitos aparecem com outros nomes, como mostra o @qd-hooks.

::: {.quadro #qd-hooks titulo="Correspondência entre os hooks do React e os recursos do Angular" fonte="Elaborado pelos autores (2026)."}
| React (hooks) | Angular (neste projeto) | Exemplo |
| --- | --- | --- |
| `useState` | `signal()` | `menuAberto` em `app.ts`; `online` em `PwaService` |
| `useMemo` | `computed()` | `anterior` e `proximo` em `pages/periodo.ts` |
| `useEffect` | `effect()`, `toSignal()` com operadores RxJS | aviso que some depois de 4 s em `shared/avisos-pwa.ts`; cargas em todas as páginas |
| Hook personalizado | Serviço injetável ou função reutilizável | `comEstado()`, `InteracaoService`, `PwaService` |
| Carregamento e erro | `Estado<T>` + componente `Carga` | todas as páginas |
| Props | `input()` / `output()` | `BarraApp` (`menuAberto` e `alternarMenu`) |
:::

**Avaliação: atendido.**

# Critério 6: interface com widgets declarativos e reutilizáveis

O termo *widget* vem de frameworks como Flutter; no Angular, o equivalente é o componente *standalone*. Os templates descrevem **o que** mostrar para cada estado, e não os passos para alterar a tela:

```html
<!-- app/src/app/shared/carga.ts -->
@if (estado().carregando) {
  <p class="msg" role="status">Carregando…</p>
} @else if (estado().erro) {
  <p class="msg erro" role="alert">{{ estado().erro }}</p>
} @else {
  <ng-content />
}
```

Componentes reutilizáveis recebem dados por `input()` e avisam eventos por `output()`:

```ts
// app/src/app/shared/evento-card.ts
export class EventoCard {
  readonly evento = input.required<EventoResumo>();
  protected readonly rotulo = rotuloCategoria;
  protected readonly data = dataDoEvento;
}

// app/src/app/shared/barra-app.ts
readonly menuAberto = input(false);
readonly alternarMenu = output<void>();
```

Uso medido no código: `EventoCard` aparece em 8 arquivos de tela e `Carga` em 10. Outros componentes reutilizáveis: `Figura`, `PeriodoIcone`, `BarraApp`, `AvisosPwa`, `TextoRico`, `FontesLista` e os interativos (máquina de Turing, JVM, recursão, atenção, fluxo do Pix, entre outros).

**Avaliação: atendido.**

# Critério 7: princípios de programação funcional

## Imutabilidade

- Os 19 DTOs da API são `record`s do Java (`api/.../dto/Dtos.java`), recurso definido pela JEP 395 (Bierman, 2020): imutáveis, com `equals`, `hashCode` e `toString` gerados.
- `Stream.toList()` devolve listas que não podem ser modificadas.
- No TypeScript, campos `readonly` em componentes e serviços (238 ocorrências fora dos testes), parâmetros `readonly T[]` e `as const` em tabelas fixas.

As entidades JPA não são imutáveis no sentido estrito, porque o JPA precisa preenchê-las; o que se garante é que o código da equipe não as altera depois de criadas (não há setters públicos).

## Funções puras

Funções que dependem só dos argumentos e não têm efeitos colaterais:

```ts
// app/src/app/core/rotulos.ts: copia a lista em vez de ordená-la no lugar
export function emOrdemCronologica<T extends { chaveCronologica: number }>(lista: readonly T[]): T[] {
  return [...lista].sort((a, b) => a.chaveCronologica - b.chaveCronologica);
}
```

```java
// api/.../servico/Cronologia.java
public static long chave(Evento e) {
    long ano = e.getAno() == null ? 0 : e.getAno();
    long mes = e.getMes() == null ? 0 : e.getMes();
    long dia = e.getDia() == null ? 0 : e.getDia();
    long id = e.getId() == null ? 0 : e.getId();
    return ((ano * 100 + mes) * 100 + dia) * 100_000L + id;
}
```

Em `mensagemDeErro` (`core/estado.ts`), o estado da conexão entra como parâmetro com valor padrão (`online: boolean = navigator.onLine`), para que a função possa ser testada sem depender do navegador.

## Funções de ordem superior e composição

`filter` e `map` recebem funções (lambdas e referências de método). A ordem cronológica é composta a partir de duas funções:

```java
// api/.../servico/Cronologia.java
public static final Comparator<Evento> ORDEM = Comparator
        .comparing((Evento e) -> e.getPeriodo().getOrdem())
        .thenComparingLong(Cronologia::chave);
```

**Avaliação: atendido.**

# Critério 8: padrão arquitetural

O padrão definido é a **arquitetura em camadas**, nas duas pontas:

- **API:** Controller → Service → Repository → Domain, com DTOs na fronteira. A camada web não conhece o banco, e o domínio não conhece o HTTP. Para uma API sem telas, é a divisão Model–Controller do MVC, com a "View" substituída pelo JSON dos DTOs.
- **Aplicativo:** páginas (componentes de rota) buscam dados pelos serviços de `core/` e entregam a componentes de apresentação de `shared/`, que só recebem `input()`. Os efeitos externos (HTTP, armazenamento, service worker, tema) ficam concentrados nos serviços. A classe do componente expõe o estado em *signals* e o template se liga a ele, o que se aproxima do MVVM.

Os diagramas estão em `docs/arquitetura.md`.

**Avaliação: atendido, com ressalva.** O projeto segue um padrão definido e consistente, mas não implementa Clean Architecture (não há casos de uso nem inversão de dependência entre domínio e infraestrutura: as entidades são anotadas com JPA). A aproximação com MVVM no aplicativo é a do próprio Angular, não uma camada criada pela equipe.

# Critério 9: código limpo, legível e bem comentado

- **Nomes no vocabulário do domínio**, em português, iguais aos da planilha e das telas: `Cronologia.ORDEM`, `emOrdemCronologica`, `registrar`, `garantirSessao`, `filtrarEventos`.
- **Comentários que explicam o porquê**, não o óbvio. Exemplo:

```java
// api/.../servico/Cronologia.java
/**
 * Ordem cronologica crescente do acervo, usada em todas as listas da API.
 *
 * <p>Regras: primeiro o periodo (Primordios a Era Digital e IA), depois a data de inicio.
 * Ano, mes e dia sao comparados como numeros, nunca como texto. Quando o mes ou o dia nao
 * estao confirmados, o evento vem antes dos eventos do mesmo ano (ou mes) com data completa ...
 */
```

- **Padronização:** Prettier configurado no aplicativo (`app/.prettierrc`); TypeScript com `strict` e `strictTemplates`; build de produção sem avisos.
- **Métodos curtos e testáveis**, com efeitos colaterais isolados nos serviços; 48 testes na API e 28 no aplicativo.

A @tb-comentarios mostra a medição feita em 04/12/2026, contando linhas não vazias e sem os arquivos de teste.

::: {.tabela #tb-comentarios titulo="Linhas de código e de comentário, sem os testes" fonte="contagem feita pelos autores em 04/12/2026."}
| Parte | Arquivos | Linhas de código | Linhas de comentário | Proporção |
| --- | --- | --- | --- | --- |
| API (Java) | 39 | 1.205 | 58 | 4,8% |
| Aplicativo (TypeScript) | 50 | 4.398 | 148 | 3,4% |
:::

**Avaliação: atendido, com ressalva.** O código é legível e padronizado, mas os comentários são poucos e ficam nas regras que não são óbvias. Classes simples (entidades, DTOs, repositórios) não têm comentários, porque os nomes já dizem o que fazem. Se o professor considerar "bem comentado" como documentação de cada classe pública, esse ponto não é atendido por completo.

# Critério 10: documentação de onde e como os paradigmas foram aplicados

Este documento é a documentação pedida. A mesma análise está no repositório em `docs/paradigmas-programacao.md`. As decisões que afetam os paradigmas (por exemplo, não usar herança entre entidades) estão em `docs/decisoes.md`, e a arquitetura em `docs/arquitetura.md`.

**Avaliação: atendido.**

# Considerações finais

O código do museu aplica os três paradigmas em lugares bem definidos: objetos nas entidades, nos serviços e nos componentes; funções e imutabilidade nas transformações de dados; e estado reativo e *templates* declarativos na interface. O @qd-resumo resume a situação de cada critério, inclusive as três ressalvas.

::: {.quadro #qd-resumo titulo="Situação de cada critério" fonte="Elaborado pelos autores (2026)."}
| Critério | Situação |
| --- | --- |
| 1. Classes e objetos | Atendido |
| 2. Herança, abstração e polimorfismo | Atendido, com ressalva (herança só a partir do framework) |
| 3. Encapsulamento e modularização | Atendido |
| 4. Funções e métodos com responsabilidades claras | Atendido |
| 5. Streams ou estados reativos | Atendido |
| 6. Widgets declarativos e reutilizáveis | Atendido (componentes Angular) |
| 7. Programação funcional | Atendido |
| 8. Padrão arquitetural | Atendido, com ressalva (camadas, não Clean Architecture) |
| 9. Código limpo, legível e comentado | Atendido, com ressalva (poucos comentários) |
| 10. Documentação dos paradigmas | Atendido |
:::

# Referências {.unnumbered}

::: {custom-style="Referencias"}
BIERMAN, Gavin. **JEP 395**: records. [*S. l.*]: OpenJDK, 2020. Disponível em: <https://openjdk.org/jeps/395>. Acesso em: 5 dez. 2026.

FACULDADE SENAI FATESG. **Projeto Integrador 2026/2**: Museu Interativo da Computação: uma jornada pela evolução tecnológica no mundo e no Brasil. Goiânia: Faculdade SENAI FATESG, 2026. Documento da disciplina, 10 p.

JANNER, Christian Amsberg; ARAÚJO, Lucca Lopes; VALADARES, Lucas. **Museu do Software**: código-fonte do aplicativo e da API. GitHub, 2026. Disponível em: <https://github.com/calemao/museu-do-software>. Acesso em: 5 dez. 2026.
:::
