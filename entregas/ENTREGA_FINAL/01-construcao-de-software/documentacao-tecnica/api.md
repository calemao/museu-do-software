# Referência da API

Base: `http://localhost:8080/api`. Todas as respostas são JSON (UTF-8). A documentação interativa gerada pelo springdoc fica em `http://localhost:8080/swagger-ui.html` e a descrição OpenAPI, em `/v3/api-docs`.

Os exemplos abaixo são respostas reais da API, capturadas em 04/12/2026 com a API rodando sobre PostgreSQL 16 (perfil `postgres`). Listas longas foram cortadas e estão marcadas com `...`.

## Erros

Os erros seguem o formato *Problem Details* (RFC 9457), montado pelo `ApiExceptionHandler`:

| Situação | Status | Exemplo de `detail` |
| --- | --- | --- |
| Verbete, período, personagem, tecnologia, percurso ou sessão inexistente | 404 | `Evento nao encontrado: nao-existe` |
| Campo obrigatório ausente ou fora do limite no corpo | 400 | `Dados de entrada invalidos`, com o campo em `erros` |
| Corpo que não é JSON ou com valor de enumeração inválido | 400 | `Corpo da requisicao ausente ou com valor invalido` |
| Parâmetro obrigatório ausente | 400 | `Parametro obrigatorio ausente: q` |
| Busca com menos de 2 caracteres | 400 | `O termo de busca precisa ter ao menos 2 caracteres` |

```json
{
  "type": "about:blank",
  "title": "Bad Request",
  "status": 400,
  "detail": "Dados de entrada invalidos",
  "instance": "/api/interacoes",
  "erros": { "tipoEvento": "must not be null" }
}
```

As mensagens de validação de campo (`erros`) vêm do Hibernate Validator, em inglês.

## Catálogo (leitura)

Todas as listas de acontecimentos seguem a ordem cronológica (`Cronologia.ORDEM`: período, depois ano, mês e dia como números). Fontes, personagens e tecnologias seguem a ordem alfabética do português.

| Método e rota | Parâmetros | Respostas | O que devolve |
| --- | --- | --- | --- |
| `GET /eixos` | — | 200 | As 4 categorias do eixo Software |
| `GET /periodos` | — | 200 | Os 5 períodos, em ordem |
| `GET /periodos/{slug}/eventos` | `slug` do período | 200; 404 se o período não existe | Acontecimentos do período |
| `GET /eventos` | `brasil` (opcional, `true` ou `false`); `eixo` (opcional, slug do eixo) | 200 | Acontecimentos, filtrados se houver parâmetros; eixo inexistente devolve lista vazia |
| `GET /eventos/{slug}` | `slug` do acontecimento | 200; 404 | Verbete completo |
| `GET /personagens` | — | 200 | Pessoas e organizações |
| `GET /personagens/{slug}` | `slug` | 200; 404 | Biografia, fontes e acontecimentos |
| `GET /tecnologias` | — | 200 | Tecnologias |
| `GET /tecnologias/{slug}` | `slug` | 200; 404 | Descrição, fontes e acontecimentos |
| `GET /exposicoes` | — | 200 | Percursos guiados |
| `GET /exposicoes/{slug}` | `slug` | 200; 404 | Percurso com os acontecimentos na ordem do percurso |
| `GET /fontes` | — | 200 | Todas as referências do acervo |
| `GET /busca` | `q` (obrigatório, 2 caracteres ou mais); `ordem` (opcional: `relevancia`, padrão, ou `cronologica`) | 200; 400 sem `q` ou com menos de 2 caracteres | Acontecimentos, personagens e tecnologias que contêm o termo, sem diferença de acentos e maiúsculas |

Um valor desconhecido em `ordem` não gera erro: a busca usa `relevancia`.

### Exemplos

`GET /periodos` (2 dos 5):

```json
[
  { "slug": "primordios", "nome": "Primórdios", "anoInicio": null, "anoFim": 1949,
    "descricao": "Das ideias teóricas sobre programação e computação até o fim dos anos 1940.", "ordem": 1 },
  { "slug": "fundacao", "nome": "Fundação", "anoInicio": 1950, "anoFim": 1969,
    "descricao": "Linguagens de alto nível, primeiros sistemas operacionais e o nascimento da engenharia de software.", "ordem": 2 },
  ...
]
```

`GET /eventos?brasil=true&eixo=sistemas-e-plataformas` (26 itens; o primeiro):

```json
{
  "slug": "cescem-vestibular-processado-por-computador-na-usp",
  "titulo": "CESCEM: vestibular processado por computador na USP",
  "resumo": "A programação do primeiro vestibular unificado processado por computador (CESCEM) foi feita em SPS, linguagem de montagem do IBM 1620, por Cláudio Lucchesi, Reinaldo Braga e Sílvio Ursic.",
  "dataExibicao": "1964–1965", "ano": 1964, "anoFim": 1965, "precisao": "ANO", "dataAproximada": false,
  "chaveCronologica": 1964000000039, "brasil": true, "categoria": "SISTEMA", "prioridade": "RESERVA",
  "periodoSlug": "fundacao", "eixoSlug": "sistemas-e-plataformas"
}
```

`GET /eventos/unix` (campos de um verbete; textos cortados):

```json
{
  "slug": "unix", "titulo": "Unix",
  "resumo": "Ken Thompson e Dennis Ritchie desenvolvem o Unix nos Bell Labs.",
  "texto": "## Contexto\n\nNo fim dos anos 1960, os Bell Labs, centro de pesquisa da companhia ...",
  "dataExibicao": "1969", "ano": 1969, "mes": null, "dia": null, "anoFim": null, "precisao": "ANO",
  "dataAproximada": false, "notaData": "Ritchie situa o nascimento do Unix em 1969, no PDP-7; ...",
  "chaveCronologica": 1969000000009, "brasil": false, "categoria": "SISTEMA_OPERACIONAL", "prioridade": "NUCLEO",
  "periodoSlug": "fundacao", "eixoSlug": "sistemas-e-plataformas",
  "fontes": [ { "titulo": "Ken Thompson: biografia", "autores": "Bell Labs (arquivo)", "tipo": "Página institucional",
                "anoPublicacao": null, "url": "https://www.bell-labs.com/unix-history/thompsonbio.html", "acessadoEm": "2026-11-27" }, ... ],
  "personagens": [ { "slug": "bell-labs", "nome": "Bell Labs" }, { "slug": "dennis-ritchie", "nome": "Dennis Ritchie" }, ... ],
  "tecnologias": [ { "slug": "unix", "nome": "Unix" } ],
  "relacionados": [ { "slug": "linguagem-c", "titulo": "Linguagem C", ... }, ... ],
  "midias": [ { "tipo": "IMAGEM",
                "url": "https://upload.wikimedia.org/wikipedia/commons/1/1b/Ken_Thompson_and_Dennis_Ritchie--1973.jpg",
                "legenda": "Ken Thompson (à esquerda) e Dennis Ritchie, os principais criadores do Unix.",
                "textoAlternativo": "Dois homens lado a lado, um de barba e óculos",
                "credito": "Autor desconhecido, via The Jargon File", "licenca": "Domínio público", ... } ],
  "anterior": { "slug": "conferencia-da-otan-sobre-engenharia-de-software", ... },
  "proximo": { "slug": "recursividade-em-fortran-na-puc-rio-ibm-7044", ... }
}
```

`GET /busca?q=cobol`: `eventos` com 8 acontecimentos (primeiro `cobol-codasyl`, cujo título contém o termo; depois os que o citam só no texto ampliado), `personagens` vazio e `tecnologias` com `cobol`.

```json
{ "termo": "cobol", "eventos": [ { "slug": "cobol-codasyl", ... }, ... ], "personagens": [],
  "tecnologias": [ { "slug": "cobol", "nome": "COBOL", "categoria": "Linguagem de programação", "anoCriacao": 1959 } ] }
```

## Interações (escrita e analytics)

| Método e rota | Corpo | Respostas | O que faz |
| --- | --- | --- | --- |
| `POST /sessoes` | `{"dispositivo": "mobile"}` (opcional, até 60 caracteres; o app envia `mobile` ou `desktop`) | 201 | Cria uma sessão anônima e devolve o `id` (UUID) |
| `POST /interacoes` | ver tabela de campos | 201; 400 corpo inválido; 404 sessão inexistente | Grava uma interação com data e hora do servidor |
| `GET /estatisticas` | — | 200 | Totais de sessões e interações, por tipo de evento e por tela |

Campos de `POST /interacoes`:

| Campo | Regras |
| --- | --- |
| `sessaoId` | Obrigatório, até 36 caracteres; a sessão precisa existir |
| `tipoEvento` | Obrigatório: `ABRIR_TELA`, `ABRIR_PERIODO`, `ABRIR_EVENTO`, `ABRIR_PERSONAGEM`, `ABRIR_TECNOLOGIA`, `ABRIR_EXPOSICAO`, `ABRIR_FONTE`, `FILTRAR_EIXO`, `FILTRAR_BRASIL`, `BUSCAR` |
| `tela` | Obrigatório, até 60 caracteres |
| `alvoTipo` | Opcional: `PERIODO`, `EIXO`, `EVENTO`, `PERSONAGEM`, `TECNOLOGIA`, `EXPOSICAO`, `BUSCA` |
| `alvoId` | Opcional, até 120 caracteres: slug aberto, eixo filtrado, termo buscado ou `true`/`false` do filtro Brasil |
| `ocorridoEm` | Não é aceito do cliente: o servidor grava o horário do próprio relógio |

### Exemplos

```http
POST /api/sessoes
{"dispositivo": "desktop"}

201
{"id": "289a98ea-d97f-4a7c-8cc4-018ac24a4fc5", "iniciadaEm": "2026-12-04T01:09:22.556151243"}
```

```http
POST /api/interacoes
{"sessaoId": "289a98ea-d97f-4a7c-8cc4-018ac24a4fc5", "tipoEvento": "ABRIR_EVENTO",
 "tela": "evento", "alvoTipo": "EVENTO", "alvoId": "unix"}

201
{"id": 12, "sessaoId": "289a98ea-d97f-4a7c-8cc4-018ac24a4fc5", "tipoEvento": "ABRIR_EVENTO", "tela": "evento",
 "alvoTipo": "EVENTO", "alvoId": "unix", "ocorridoEm": "2026-12-04T01:09:22.597111007"}
```

```http
POST /api/interacoes
{"sessaoId": "nao-existe", "tipoEvento": "ABRIR_TELA", "tela": "inicio"}

404
{"type": "about:blank", "title": "Not Found", "status": 404,
 "detail": "Sessao nao encontrada: nao-existe", "instance": "/api/interacoes"}
```

`GET /estatisticas`, depois de uma visita feita pelo app (seção seguinte):

```json
{ "totalSessoes": 1, "totalInteracoes": 8,
  "porTipoEvento": { "ABRIR_TELA": 3, "ABRIR_EVENTO": 1, "ABRIR_PERIODO": 1, "FILTRAR_BRASIL": 1, "BUSCAR": 1, "FILTRAR_EIXO": 1 },
  "porTela": { "linha-do-tempo": 3, "home": 1, "periodo": 1, "evento": 1, "busca": 1, "estatisticas": 1 } }
```

## Registros reais no banco

Em 04/12/2026, um navegador (Chromium, emulando um celular) visitou o app servido pelo build de produção, com a API ligada a um PostgreSQL 16 descartável: início → linha do tempo → filtro "Sistemas e plataformas" → "Mostrar só o que aconteceu no Brasil" → período Fundação → verbete do Unix → busca por "cobol" → página de uso. Consulta feita depois, direto no banco:

```text
SELECT id, dispositivo, iniciada_em FROM sessao;
                  id                  | dispositivo |        iniciada_em
--------------------------------------+-------------+----------------------------
 511640e5-08a3-4f4c-b4fd-4a3deb3b3af9 | mobile      | 2026-12-04 01:09:01.158787

SELECT id, tipo_evento, tela, alvo_tipo, alvo_id, ocorrido_em FROM interacao ORDER BY id;
 id |  tipo_evento   |      tela      | alvo_tipo |        alvo_id         |        ocorrido_em
----+----------------+----------------+-----------+------------------------+----------------------------
  4 | ABRIR_TELA     | home           |           |                        | 2026-12-04 01:09:01.258553
  5 | ABRIR_TELA     | linha-do-tempo |           |                        | 2026-12-04 01:09:01.944559
  6 | FILTRAR_EIXO   | linha-do-tempo | EIXO      | sistemas-e-plataformas | 2026-12-04 01:09:03.157901
  7 | FILTRAR_BRASIL | linha-do-tempo |           | true                   | 2026-12-04 01:09:03.651523
  8 | ABRIR_PERIODO  | periodo        | PERIODO   | fundacao               | 2026-12-04 01:09:04.224355
  9 | ABRIR_EVENTO   | evento         | EVENTO    | unix                   | 2026-12-04 01:09:05.29549
 10 | BUSCAR         | busca          | BUSCA     | cobol                  | 2026-12-04 01:09:06.914616
 11 | ABRIR_TELA     | estatisticas   |           |                        | 2026-12-04 01:09:08.132482
```

Os ids começam em 4 porque uma primeira tentativa do roteiro automatizado gravou 3 linhas e foi apagada antes da repetição. Saída completa em [evidencias/demonstracao-interacoes-2026-12-04.txt](evidencias/demonstracao-interacoes-2026-12-04.txt).

### Consultas possíveis para analytics

Cada linha tem sessão, horário, tipo de evento, tela e alvo, o que permite, por exemplo:

```sql
-- verbetes mais abertos
SELECT alvo_id, count(*) FROM interacao WHERE tipo_evento = 'ABRIR_EVENTO' GROUP BY alvo_id ORDER BY 2 DESC;
-- termos mais buscados
SELECT lower(alvo_id), count(*) FROM interacao WHERE tipo_evento = 'BUSCAR' GROUP BY 1 ORDER BY 2 DESC;
-- duração aproximada e tamanho de cada visita
SELECT sessao_id, min(ocorrido_em), max(ocorrido_em), count(*) FROM interacao GROUP BY sessao_id;
-- uso por tipo de aparelho
SELECT s.dispositivo, count(i.id) FROM sessao s JOIN interacao i ON i.sessao_id = s.id GROUP BY s.dispositivo;
```

Não há dado pessoal: a sessão é um identificador aleatório criado na primeira ação e guardado só na aba do navegador.
