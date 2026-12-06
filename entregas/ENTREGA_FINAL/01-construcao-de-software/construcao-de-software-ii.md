::: {custom-style="Capa"}
**FACULDADE SENAI FATESG**

**CURSO DE ENGENHARIA DE SOFTWARE**

**CONSTRUÇÃO DE SOFTWARE II**

&nbsp;

&nbsp;

CHRISTIAN AMSBERG JANNER

LUCCA LOPES ARAÚJO

LUCAS VALADARES

&nbsp;

&nbsp;

**MUSEU DO SOFTWARE:** aplicação responsiva e API de interações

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

**MUSEU DO SOFTWARE:** aplicação responsiva e API de interações

&nbsp;
:::

::: {custom-style="Natureza"}
Trabalho apresentado à disciplina de Construção de Software II do curso de Engenharia de Software da Faculdade SENAI FATESG, como parte do Projeto Integrador 2026/2.

Professor da disciplina: Jonatas Edward Dias De Oliveira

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
Este trabalho documenta a aplicação desenvolvida para a disciplina de Construção de Software II no Projeto Integrador 2026/2 da Faculdade SENAI FATESG: o Museu do Software, museu virtual sobre a história do software. A solução reúne um *front-end* em Angular com TypeScript, responsivo e instalável no celular como aplicativo web progressivo (PWA), e uma API REST em Spring Boot que entrega o acervo e grava em banco de dados cada interação do visitante, com data e hora, tipo de evento, tela e sessão. Essa arquitetura substitui o React Native indicado no enunciado e foi autorizada pela professora líder do projeto e pelo professor da disciplina. O documento descreve a execução do sistema, os *endpoints*, o modelo dos dados de interação para análises de uso e as evidências de cada um dos dez critérios de avaliação, entre elas registros reais gravados em PostgreSQL por um navegador e os testes automatizados da API. Nove critérios estão atendidos, um deles por emulação, pois a responsividade não foi testada em celular físico; a demonstração ainda depende de ensaio da equipe.

**Palavras-chave:** aplicação web progressiva; API REST; registro de interações; Angular; Spring Boot.
:::

::: {.resumo titulo="Abstract"}
This work documents the application developed for the Software Construction II course in the 2026/2 Integrative Project at Faculdade SENAI FATESG: the Software Museum, a virtual museum about the history of software. The solution combines an Angular and TypeScript front end, responsive and installable on phones as a progressive web app (PWA), with a Spring Boot REST API that serves the collection and stores every visitor interaction in a database, with date and time, event type, screen and session. This architecture replaces the React Native framework named in the assignment and was authorized by the project's lead professor and by the course professor. The document describes how to run the system, the endpoints, the interaction data model for usage analytics and the evidence for each of the ten assessment criteria, including real records stored in PostgreSQL by a browser and the automated API tests. Nine criteria are met, one of them through emulation, since responsiveness was not tested on a physical phone; the demonstration still depends on a team rehearsal.

**Keywords:** progressive web app; REST API; interaction logging; Angular; Spring Boot.
:::

::: {.lista tipo="Figura"}
:::

::: {.lista tipo="Quadro"}
:::

::: sumario
:::

::: fim-pretextual
:::

# Introdução

O produto pedido pela disciplina no Projeto Integrador (Faculdade SENAI FATESG, 2026) é uma aplicação responsiva que registre e armazene em banco de dados as interações dos visitantes, para uso futuro em análises de comportamento (*analytics*), entregue com o link do repositório e um README que explique a execução, os endpoints e o modelo dos dados de interação.

O enunciado indica React Native com TypeScript. **A arquitetura adotada pela equipe foi autorizada pela professora líder do Projeto Integrador, Carmen Cecilia Centeno da Silva, e pelo professor de Construção de Software II, Jonatas Edward Dias De Oliveira, responsável por essa definição na disciplina:** um único front-end em Angular com TypeScript, responsivo e instalável no celular como PWA (*Progressive Web App*), consumindo uma API própria em Spring Boot. Por isso não há app React Native nem Expo, e os critérios que citam recursos do React são atendidos pelos equivalentes do Angular, explicados na seção 5.6.

O código do aplicativo e da API está num único repositório (Janner; Araújo; Valadares, 2026), em <https://github.com/calemao/museu-do-software>. O @qd-partes resume as partes do sistema.

::: {.quadro #qd-partes titulo="Partes do sistema e tecnologias" fonte="Elaborado pelos autores (2026)."}
| Parte | Pasta | Tecnologia |
| --- | --- | --- |
| Aplicativo | `app/` | Angular 22, TypeScript 6, PWA com `@angular/service-worker` |
| API | `api/` | Java 21, Spring Boot 3.4.5, Spring Data JPA, Bean Validation, Flyway |
| Banco | `api/data` (local) | H2 em arquivo no uso diário; PostgreSQL pelo perfil `postgres` |
:::

# Como executar

As instruções completas estão no `README.md` do repositório. Resumo, no Windows (PowerShell), a partir da raiz:

```text
# API em http://localhost:8080 (documentação interativa em /swagger-ui.html)
cd api
mvn spring-boot:run

# em outro terminal: aplicativo em http://localhost:4200, com /api encaminhado para a 8080
cd app
npm install
npm start
```

Para testar a versão instalável (PWA), é preciso o build de produção (`npx ng build`) servido por `python scripts\servir-pwa.py`; o passo a passo para celular está em `docs/mobile-pwa.md`, seção 4.

# Endpoints

Base `http://localhost:8080/api`. A referência completa, com parâmetros, exemplos de resposta reais e códigos de status de cada rota, está em `docs/api.md`. O @qd-endpoints resume as rotas.

::: {.quadro #qd-endpoints titulo="Endpoints da API" fonte="Elaborado pelos autores (2026)."}
| Método | Rota | Respostas | Finalidade |
| --- | --- | --- | --- |
| GET | `/eixos`, `/periodos` | 200 | Categorias do eixo Software e os 5 períodos |
| GET | `/periodos/{slug}/eventos` | 200, 404 | Acontecimentos de um período |
| GET | `/eventos?brasil=&eixo=` | 200 | Acontecimentos, com filtros opcionais |
| GET | `/eventos/{slug}` | 200, 404 | Verbete completo |
| GET | `/personagens`, `/personagens/{slug}` | 200, 404 | Pessoas e organizações |
| GET | `/tecnologias`, `/tecnologias/{slug}` | 200, 404 | Tecnologias |
| GET | `/exposicoes`, `/exposicoes/{slug}` | 200, 404 | Percursos guiados |
| GET | `/fontes` | 200 | Referências |
| GET | `/busca?q=&ordem=` | 200, 400 | Busca (mínimo de 2 caracteres) |
| POST | `/sessoes` | 201 | Abre uma sessão anônima |
| POST | `/interacoes` | 201, 400, 404 | Registra uma interação |
| GET | `/estatisticas` | 200 | Totais por tipo de evento e por tela |
:::

# Modelo dos dados de interação

Duas tabelas, criadas pela migração `V1__modelo_inicial.sql`, guardam os dados de interação; as colunas estão no @qd-modelo.

::: {.quadro #qd-modelo titulo="Colunas das tabelas de sessão e de interação" fonte="Elaborado pelos autores (2026)."}
| Tabela | Coluna | Tipo | Significado |
| --- | --- | --- | --- |
| `sessao` | `id` | VARCHAR(36) | UUID gerado pela API na primeira ação do visitante |
| | `iniciada_em` | TIMESTAMP | Início da sessão (relógio do servidor) |
| | `dispositivo` | VARCHAR(60) | `mobile` ou `desktop`, informado pelo aplicativo |
| `interacao` | `id` | BIGINT | Identificador sequencial |
| | `sessao_id` | VARCHAR(36) | Sessão a que a interação pertence (chave estrangeira para `sessao`) |
| | `tipo_evento` | VARCHAR(30) | Tipo da ação (10 valores, conferidos por restrição `CHECK`) |
| | `tela` | VARCHAR(60) | Tela em que a ação ocorreu |
| | `alvo_tipo` | VARCHAR(20) | Tipo do conteúdo (período, eixo, evento, busca...) |
| | `alvo_id` | VARCHAR(120) | Slug do conteúdo, eixo filtrado ou termo buscado |
| | `ocorrido_em` | TIMESTAMP | Data e hora da ação, sempre do relógio do servidor |
:::

Registros reais, gravados em 04/12/2026 quando um navegador (Chromium emulando um celular) percorreu o aplicativo ligado à API sobre um PostgreSQL 16 descartável, e consultados direto no banco, estão no @qd-registros.

::: {.quadro #qd-registros titulo="Registros de interação gravados na demonstração de 04/12/2026" fonte="consulta à tabela `interacao` do PostgreSQL, feita pelos autores em 04/12/2026."}
| id | tipo_evento | tela | alvo_tipo | alvo_id | ocorrido_em (04/12/2026) |
| --- | --- | --- | --- | --- | --- |
| 4 | ABRIR_TELA | home | | | 01:09:01.258 |
| 5 | ABRIR_TELA | linha-do-tempo | | | 01:09:01.944 |
| 6 | FILTRAR_EIXO | linha-do-tempo | EIXO | sistemas-e-plataformas | 01:09:03.157 |
| 7 | FILTRAR_BRASIL | linha-do-tempo | | true | 01:09:03.651 |
| 8 | ABRIR_PERIODO | periodo | PERIODO | fundacao | 01:09:04.224 |
| 9 | ABRIR_EVENTO | evento | EVENTO | unix | 01:09:05.295 |
| 10 | BUSCAR | busca | BUSCA | cobol | 01:09:06.914 |
| 11 | ABRIR_TELA | estatisticas | | | 01:09:08.132 |
:::

Horários com milissegundos truncados; a saída completa da consulta está em `docs/evidencias/demonstracao-interacoes-2026-12-04.txt`.

Todas as linhas pertencem à sessão `511640e5-08a3-4f4c-b4fd-4a3deb3b3af9`, com `dispositivo = mobile`. Os ids começam em 4 porque uma primeira tentativa do roteiro automatizado gravou 3 linhas, que foram apagadas antes da repetição. Com essas colunas é possível, por exemplo, contar os verbetes mais abertos, os termos mais buscados, o tamanho e a duração de cada visita e o uso por tipo de aparelho; as consultas SQL estão em `docs/api.md`.

A @fig-uso mostra a página "Uso do museu" depois desse percurso. Ela indica 7 interações porque os números são pedidos à API antes de a abertura da própria página ser gravada; no banco, essa abertura é a linha 11.

![Página "Uso do museu" depois do percurso de demonstração](img/uso-apos-demonstracao.png){#fig-uso width=40% fonte="captura de tela do aplicativo, feita pelos autores em 04/12/2026."}

# Critérios de avaliação

## Critério 1: Implementação funcional

O @qd-criterio1 mostra onde cada requisito de navegação e de conteúdo aparece no aplicativo.

::: {.quadro #qd-criterio1 titulo="Requisitos de navegação e conteúdo no aplicativo" fonte="Elaborado pelos autores (2026)."}
| Requisito | Onde está no aplicativo |
| --- | --- |
| Navegação por períodos | Régua dos 5 períodos na página inicial; páginas `/periodo/:slug` com anterior e próximo; linha do tempo agrupada por período |
| Navegação por eixo | O grupo trata o eixo Software, dividido pela equipe em 4 categorias (Sistemas e plataformas: 32 verbetes; Fundamentos e linguagens: 22; Sociedade e mercado: 12; Contexto de hardware: 5), que são filtros na linha do tempo |
| Conteúdos | 71 verbetes com texto ampliado, fontes e imagens com crédito; 50 personagens; percursos guiados; interativos (máquina de Turing, JVM, Pix e outros) |
| Destaques brasileiros | 52 dos 71 verbetes marcados como brasileiros, com selo nos cartões e filtro "Mostrar só o que aconteceu no Brasil" |
:::

As 15 rotas estão em `app/src/app/app.routes.ts`. Situação: **atendido**. A interpretação de que o grupo trata só o eixo Software e de que as 4 categorias são uma proposta da equipe foi enviada aos professores e não teve resposta registrada.

## Critério 2: Registro de interações

O serviço `app/src/app/core/interacao.service.ts` abre a sessão na primeira ação (`POST /api/sessoes`), guarda o id na aba do navegador e envia cada ação (`POST /api/interacoes`). As páginas chamam `registrar(...)` ao abrir telas, períodos, verbetes, personagens, tecnologias, percursos e fontes, ao filtrar e ao buscar. A API grava pela classe `InteracaoService` e pelo repositório JPA.

Evidências: os registros da seção 4, gravados por um navegador real; o teste de integração `interacaoFicaGravadaNoBancoComTipoTelaSessaoEHorarioDoServidor`, que lê a tabela `interacao`; e os 4 testes de `interacao.spec.ts` no front-end. Situação: **atendido**. Não há registro de "respostas e progresso nos desafios", porque a Abordagem 1 não tem desafios; a dúvida foi enviada aos professores.

## Critério 3: API REST

Endpoints em `api/src/main/java/br/com/museudosoftware/controlador/` (`CatalogoController`, `InteracaoController`). A validação de entrada usa Bean Validation nos `record`s de pedido:

```java
public record InteracaoRequest(@NotBlank @Size(max = 36) String sessaoId,
                               @NotNull TipoEvento tipoEvento,
                               @NotBlank @Size(max = 60) String tela,
                               AlvoTipo alvoTipo,
                               @Size(max = 120) String alvoId) {
}
```

Os códigos de status são 200 nas leituras, 201 na criação de sessão e interação, 400 para corpo ou parâmetro inválido e 404 para recurso inexistente, todos com corpo no formato *Problem Details* definido pela RFC 9457 (Nottingham; Wilde; Dalal, 2023), montado pela classe `ApiExceptionHandler`. Evidência: 48 testes da API, 0 falhas, em 03/12/2026, incluindo os casos 400 e 404 (`docs/testes.md`). Situação: **atendido**.

## Critério 4: Modelo de dados para analytics

Cada interação guarda data e hora (`ocorrido_em`), tipo de evento, tela e sessão, além do alvo (seção 4). O horário vem do servidor, mesmo que o cliente envie outro, o que evita relógios errados nos aparelhos. Situação: **atendido**.

## Critério 5: Estrutura do código

A organização do código está no @qd-estrutura.

::: {.quadro #qd-estrutura titulo="Organização do código" fonte="Elaborado pelos autores (2026)."}
| Pasta | Conteúdo |
| --- | --- |
| `app/src/app/core/` | Serviços de acesso à API (`ApiService`), interações, PWA, tema, busca global; modelos de dados (`models.ts`) e estado de carga (`estado.ts`) |
| `app/src/app/pages/` | Telas (uma por rota, carregadas sob demanda) |
| `app/src/app/shared/` | Componentes reutilizáveis: cartões, figuras, carga, barra inferior e os interativos |
| `api/.../controlador`, `servico`, `repositorio`, `dominio`, `dto`, `config` | Camadas da API |
:::

Situação: **atendido**.

## Critério 6: Gestão do estado

O critério cita `useState` e `useEffect`, do React. Como a arquitetura em Angular + PWA foi autorizada pelos professores responsáveis (seção 1), o critério é atendido pelos recursos equivalentes do Angular: *signals*, observáveis do RxJS e serviços. O projeto **não** usa hooks do React, e o @qd-hooks mostra a correspondência entre os dois.

**Carregamento e erro.** Toda chamada à API passa pela função `comEstado`, que transforma o observável da requisição num estado com três situações:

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

O componente `Carga` (`shared/carga.ts`) mostra "Carregando…" (`role="status"`), a mensagem de erro (`role="alert"`) ou o conteúdo. `mensagemDeErro` diferencia sem conexão, API fora do ar, 404 e 400.

**Estado e atualização.** As telas convertem o observável em *signal* com `toSignal`. Quando um parâmetro da rota muda, `switchMap` cancela a requisição anterior e faz a nova, e os valores derivados (`computed`) se recalculam sozinhos:

```ts
// app/src/app/pages/evento.ts
protected readonly evento = toSignal(
  toObservable(this.slug).pipe(
    tap((s) => this.interacoes.registrar('ABRIR_EVENTO', 'evento', 'EVENTO', s)),
    switchMap((s) => comEstado(this.api.evento(s))),
  ),
  { initialValue: ESTADO_VAZIO },
);
```

::: {.quadro #qd-hooks titulo="Correspondência entre os hooks do React e os recursos do Angular" fonte="Elaborado pelos autores (2026)."}
| Papel | React | Neste projeto |
| --- | --- | --- |
| Estado local | `useState` | `signal()`, por exemplo os filtros `eixo` e `soBrasil` da linha do tempo |
| Valor derivado | `useMemo` | `computed()`, por exemplo a lista filtrada e os grupos por período |
| Efeito e carga | `useEffect` | `toSignal` com operadores RxJS; `effect()` para efeitos de interface (aviso de conexão que some em 4 s) |
| Lógica reutilizável | Hook personalizado | Serviços injetáveis (`InteracaoService`, `PwaService`) e a função `comEstado` |
:::

Não há botão "tentar de novo": depois de um erro, o visitante recarrega a página ou navega de novo. Situação: **atendido**, por equivalência, na arquitetura autorizada pelos professores responsáveis.

## Critério 7: Design responsivo

Layout de uma coluna no celular, com barra de navegação inferior e menu em folha, e de duas colunas no computador, com sumário lateral nos verbetes. Evidências: `scripts/testar-responsividade.py`, sem falhas em 86 páginas e 7 larguras, de 320 a 1440 px, inclusive tablet (768 e 1024 px), em 03/12/2026, por emulação no Chromium. Situação: **atendido por emulação**; o teste em celular físico ainda não foi feito.

## Critério 8: Boas práticas e versionamento

Tipos dos dados da API em `core/models.ts`; `strict` e `strictTemplates` ativados no TypeScript (o código compilou sem erros nesse modo); nomes no vocabulário do domínio, em português; Prettier no front-end. O histórico tinha 47 commits em 03/12/2026, com mensagens no padrão `tipo: descrição` (`feat`, `fix`, `test`, `docs`). Situação: **atendido**.

## Critério 9: Documentação técnica

O @qd-documentacao indica onde está cada item pedido.

::: {.quadro #qd-documentacao titulo="Onde está a documentação técnica pedida" fonte="Elaborado pelos autores (2026)."}
| Pedido | Onde |
| --- | --- |
| Execução do app e da API | `README.md`, seção "Como executar" |
| Endpoints | `README.md`, seção "API"; detalhe em `docs/api.md`; Swagger em `/swagger-ui.html` |
| Modelo dos dados de interação | `README.md`, seção "Registro de interações"; `docs/modelo-de-dados.md`; diagrama em `docs/arquitetura.md` |
:::

Situação: **atendido**.

## Critério 10: Entrega e apresentação

O roteiro da demonstração está em `entregas/apresentacao/roteiro.md`. Sequência para mostrar as interações gravadas:

1. Abrir a linha do tempo e filtrar por uma categoria do eixo (grava `FILTRAR_EIXO`).
2. Abrir o período Fundação (`ABRIR_PERIODO`) e o verbete do Unix (`ABRIR_EVENTO`).
3. Abrir `/uso`: os totais por tipo de evento e por tela incluem as ações que acabaram de ser feitas.
4. Mostrar o dado bruto em `http://localhost:8080/api/estatisticas`.
5. Opcional: com a API parada, `scripts\verificar-integracao.ps1 -Banco` lista as linhas da tabela `interacao` no H2.

Situação: **pendente de ensaio** pela equipe.

# Considerações finais

A aplicação atende ao que a disciplina pede: navega pelos períodos e pelo eixo Software, mostra o acervo com destaques brasileiros e grava cada interação com data e hora, tipo de evento, tela e sessão, num modelo pronto para análises de uso. As evidências vêm de registros reais no banco, de testes automatizados e de verificações por emulação, e cada critério traz a situação encontrada, inclusive o que ainda depende da equipe.

## Limitações

- O teste do PWA em celular físico ainda não foi feito; os resultados de responsividade e de instalação vêm de emulação.
- A API usa H2 no dia a dia. Com PostgreSQL, foi executada e comparada rota a rota com o H2 em 03/12/2026 (`docs/testes.md`, seção 4.5), mas a suíte JUnit roda só com H2.
- As mensagens de validação de campo vêm do Hibernate Validator, em inglês.
- Não há tela para o visitante acompanhar o próprio progresso: o registro serve à análise de uso, não a desafios.

# Referências {.unnumbered}

::: {custom-style="Referencias"}
FACULDADE SENAI FATESG. **Projeto Integrador 2026/2**: Museu Interativo da Computação: uma jornada pela evolução tecnológica no mundo e no Brasil. Goiânia: Faculdade SENAI FATESG, 2026. Documento da disciplina, 10 p.

JANNER, Christian Amsberg; ARAÚJO, Lucca Lopes; VALADARES, Lucas. **Museu do Software**: código-fonte do aplicativo e da API. GitHub, 2026. Disponível em: <https://github.com/calemao/museu-do-software>. Acesso em: 5 dez. 2026.

NOTTINGHAM, Mark; WILDE, Erik; DALAL, Sanjay. **RFC 9457**: problem details for HTTP APIs. [*S. l.*]: Internet Engineering Task Force, jul. 2023. DOI: https://doi.org/10.17487/RFC9457. Disponível em: <https://www.rfc-editor.org/rfc/rfc9457>. Acesso em: 5 dez. 2026.
:::
