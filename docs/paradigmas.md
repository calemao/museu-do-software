# Paradigmas de programação no projeto

O PDF pede que o projeto mostre onde cada paradigma foi aplicado. Este documento aponta trechos reais do código, com o arquivo de cada exemplo. O projeto usa três paradigmas de forma combinada: **orientação a objetos** na API e nos serviços, **funcional** nas transformações de dados e **reativo/declarativo** na interface.

## 1. Orientação a objetos

### Classes e objetos

As entidades do domínio são classes Java mapeadas pelo JPA. Cada objeto representa uma linha do banco (`api/.../dominio/`): `Evento`, `Periodo`, `Eixo`, `Personagem`, `Tecnologia`, `Exposicao`, `Fonte`, `Midia`, `Sessao`, `Interacao`.

### Encapsulamento

Os campos são privados. O estado só é definido pelo construtor e só é lido por getters; não há setters públicos nas entidades de interação. O construtor sem argumentos é `protected`, visível só para o JPA.

```java
// dominio/Interacao.java
public class Interacao {
    private Long id;
    private String sessaoId;
    private TipoEvento tipoEvento;
    private String tela;
    ...
    protected Interacao() {
    }

    public Interacao(String sessaoId, TipoEvento tipoEvento, String tela,
                     AlvoTipo alvoTipo, String alvoId, LocalDateTime ocorridoEm) { ... }

    public LocalDateTime getOcorridoEm() { return ocorridoEm; }
}
```

No Angular, os serviços escondem detalhes internos com `private`: `InteracaoService` guarda a promessa da sessão em `private sessao`, e as páginas só chamam `registrar(...)`.

### Herança

- **Exceções de negócio** estendem `RuntimeException` e herdam mensagem e pilha de chamadas (`servico/RecursoNaoEncontradoException.java`, `servico/RequisicaoInvalidaException.java`).
- **Repositórios** estendem a interface genérica `JpaRepository<T, ID>` e herdam `findAll`, `save`, `existsById` e outras operações sem escrever implementação (`repositorio/*.java`).

O modelo de dados evita herança entre entidades de propósito: `Personagem` usa um campo `tipo` (PESSOA ou ORGANIZACAO) em vez de duas subclasses, decisão registrada em [decisoes.md](decisoes.md) para manter as tabelas simples.

### Abstração

- Os serviços dependem de **interfaces** de repositório, não de implementações. O Spring Data gera a implementação em tempo de execução.
- `InteracaoService` recebe um `java.time.Clock`, uma abstração do relógio. Em produção é o relógio do sistema; no teste, um relógio fixo ([testes.md](testes.md), seção 2.1).
- No front-end, `Estado<T>` (`core/estado.ts`) abstrai qualquer carga remota em três situações: carregando, erro e dados.

### Polimorfismo

- **Por subtipo:** `ApiExceptionHandler` escolhe a resposta conforme a classe da exceção (`RecursoNaoEncontradoException` → 404, `RequisicaoInvalidaException` e erros de validação → 400).
- **Paramétrico (genéricos):** `JpaRepository<Evento, Long>`, `Estado<T>`, `comEstado<T>(fonte: Observable<T>)` e `emOrdemCronologica<T extends { chaveCronologica: number }>` funcionam para qualquer tipo que cumpra o contrato.
- **Estratégia:** `Comparator<Evento>` é um objeto de comportamento. `Cronologia.ORDEM` é passado a `sorted(...)` e a `min(...)` em vários lugares.
- **Uniões discriminadas no TypeScript:** `Bloco` (`shared/texto-rico.parser.ts`) é uma união de tipos (`titulo`, `paragrafo`, `lista`, `imagem`, `interativo`...). O template escolhe a renderização pelo campo `tipo` com `@switch`, e o compilador confere que cada caso usa os campos certos.

### Modularização

- API em camadas e pacotes: `controlador`, `servico`, `repositorio`, `dominio`, `dto`, `config`.
- Front-end com componentes standalone. Cada página é carregada sob demanda (`loadComponent` nas 15 rotas de `app.routes.ts`), e os interativos são componentes independentes em `shared/`.
- Conteúdo separado do código: planilha, `conteudo/` e scripts geradores.

## 2. Programação funcional

### Streams e funções de ordem superior (Java)

```java
// servico/CatalogoService.java
public List<EventoResumoDto> filtrarEventos(Boolean brasil, String eixoSlug) {
    return emOrdem().stream()
            .filter(e -> brasil == null || e.isBrasil() == brasil)
            .filter(e -> eixoSlug == null || eixoSlug.isBlank() || e.getEixo().getSlug().equals(eixoSlug))
            .map(EventoResumoDto::de)
            .toList();
}
```

`filter` e `map` recebem funções (lambdas e referências de método) e devolvem um novo fluxo, sem alterar a lista original. `Comparator.comparing(...).thenComparingLong(...)` compõe funções para formar a ordem cronológica.

### Imutabilidade

- Os DTOs são `record`s do Java: imutáveis, com `equals`, `hashCode` e `toString` gerados (`dto/Dtos.java`).
- `Stream.toList()` devolve listas que não podem ser modificadas.
- No TypeScript: campos `readonly` em todos os componentes e serviços, `as const` em tabelas fixas e parâmetros `readonly T[]`.

### Funções puras

Funções que dependem só dos argumentos e não têm efeitos colaterais, fáceis de testar:

```ts
// core/rotulos.ts: copia a lista em vez de ordená-la no lugar
export function emOrdemCronologica<T extends { chaveCronologica: number }>(lista: readonly T[]): T[] {
  return [...lista].sort((a, b) => a.chaveCronologica - b.chaveCronologica);
}
```

Outros exemplos: `Texto.normalizar` e `Cronologia.chave` (Java); `idDe`, `inline` e `analisar` do parser, `faixaDoPeriodo`, `dataDoEvento` e `digitoCpf` (TypeScript). Em `mensagemDeErro`, o estado da conexão entra como parâmetro com valor padrão (`online = navigator.onLine`), para que a função possa ser testada sem depender do navegador.

## 3. Programação reativa

### Fluxos (RxJS)

Cada carga de dados é um `Observable` transformado por operadores:

```ts
// core/estado.ts
export function comEstado<T>(fonte: Observable<T>): Observable<Estado<T>> {
  return fonte.pipe(
    map((dados): Estado<T> => ({ carregando: false, erro: null, dados })),
    catchError((e: unknown) => of<Estado<T>>({ carregando: false, erro: mensagemDeErro(e), dados: null })),
    startWith<Estado<T>>({ carregando: true, erro: null, dados: null }),
  );
}
```

### Estado reativo (signals)

Os componentes guardam estado em *signals*. Valores derivados (`computed`) são recalculados sozinhos quando a dependência muda:

```ts
// pages/periodo.ts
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

Quando o visitante vai de um período para outro, `slug` muda, `switchMap` cancela o pedido anterior e faz o novo, e `anterior` e `proximo` se atualizam sem nenhum código imperativo. O `PwaService` usa o mesmo modelo para `online`, `podeInstalar`, `instalado` e `atualizacaoPronta`.

### Equivalência com os hooks do React

O PDF de Construção de Software II cita hooks do React Native. O projeto foi feito em Angular ([mobile-pwa.md](mobile-pwa.md)); os mesmos conceitos aparecem com outros nomes:

| React (hooks) | Angular (neste projeto) | Exemplo |
| --- | --- | --- |
| `useState` | `signal()` | `menuAberto` em `app.ts`; `online` em `PwaService` |
| `useMemo` | `computed()` | `anterior` e `proximo` em `pages/periodo.ts` |
| `useEffect` | `effect()`, `toSignal()` com operadores RxJS | aviso que some depois de 4 s em `shared/avisos-pwa.ts`; cargas em todas as páginas |
| Hook personalizado | Serviço injetável ou função reutilizável | `comEstado()`, `InteracaoService`, `PwaService` |
| Carregamento e erro | `Estado<T>` + componente `Carga` | todas as páginas |
| Props | `input()` / `output()` | `BarraApp` (`menuAberto` e `alternarMenu`) |

## 4. Interface declarativa

Os templates descrevem **o que** mostrar para cada estado, e não os passos para mudar a tela:

```html
<!-- shared/carga.ts -->
@if (estado().carregando) {
  <p class="msg" role="status">Carregando…</p>
} @else if (estado().erro) {
  <p class="msg erro" role="alert">{{ estado().erro }}</p>
} @else {
  <ng-content />
}
```

Componentes pequenos e compostos (`EventoCard`, `Figura`, `PeriodoIcone`, `BarraApp`, `AvisosPwa`) cumprem o papel dos *widgets* declarativos citados no PDF.

## 5. Padrão arquitetural

- **API:** arquitetura em camadas (Controller → Service → Repository → Domain) com DTOs na fronteira. A camada web não conhece o banco, e o domínio não conhece o HTTP.
- **Front-end:** páginas (componentes de rota) que buscam dados por serviços e componentes de apresentação reutilizáveis que só recebem `input()`. Serviços singleton (`providedIn: 'root'`) concentram efeitos externos: HTTP, armazenamento, service worker e tema.
- **Conteúdo:** pipeline de dados (planilha → texto → SQL) com validação antes da gravação.
- Diagramas em [arquitetura.md](arquitetura.md).

## 6. Código limpo e comentado

- Nomes no vocabulário do domínio, em português (`Cronologia.ORDEM`, `emOrdemCronologica`, `registrar`, `garantirSessao`), alinhados à planilha e às telas.
- Comentários explicam o porquê, não o óbvio. Exemplo em `Cronologia.java`: por que mês e dia desconhecidos valem 0 e por que datas não são comparadas como texto.
- Funções curtas e testáveis; efeitos colaterais isolados nos serviços.
- Prettier configurado no front-end (`app/.prettierrc`) e build sem avisos.
