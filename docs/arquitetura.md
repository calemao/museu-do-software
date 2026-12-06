# Arquitetura

O Museu do Software é uma aplicação web em três camadas: um front-end Angular instalável como aplicativo (PWA), uma API REST em Spring Boot e um banco relacional versionado com Flyway. O conteúdo histórico não é digitado no banco: ele nasce numa planilha de pesquisa e é transformado em migrações SQL por scripts Python.

Os diagramas abaixo estão em Mermaid (o GitHub e o VS Code os desenham direto do Markdown).

## 1. Visão geral

```mermaid
flowchart LR
    subgraph Aparelho["Aparelho do visitante (celular, tablet ou computador)"]
        UI["App Angular<br/>(SPA, componentes standalone)"]
        SW["Service worker<br/>ngsw-worker.js"]
        CACHE[("Cache do navegador<br/>interface + respostas da API")]
        UI <--> SW
        SW <--> CACHE
    end
    subgraph Servidor["Servidor"]
        API["API REST<br/>Spring Boot 3.4 · Java 21"]
        DB[("H2 em arquivo<br/>(perfil PostgreSQL disponível)")]
        FW["Flyway<br/>V1–V5 + 2 repetíveis"]
        API <--> DB
        FW --> DB
    end
    IMG["Wikimedia Commons e<br/>outros acervos (imagens)"]
    SW <-- "HTTP/HTTPS /api/**" --> API
    UI -- "img src" --> IMG
```

- O app conversa só com `/api/**`. Em desenvolvimento, o `ng serve` encaminha `/api` para a porta 8080 (`app/proxy.conf.json`); em produção, o mesmo servidor entrega o app e encaminha `/api` (ver `scripts/servir-pwa.mjs` e a seção de implantação).
- As imagens dos verbetes são carregadas direto dos acervos de origem, com crédito e licença registrados na tabela `midia`.

## 2. Fluxo do conteúdo

```mermaid
flowchart LR
    P["Planilha de pesquisa<br/>(abas Eventos, Mídias...)"] --> CSV["CSV exportado"]
    CSV --> TXT["conteudo/*.txt<br/>midias.txt"]
    MD["conteudo/textos/&lt;slug&gt;.md<br/>(texto ampliado)"] --> GT
    TXT --> GA["scripts/gerar-migracoes.mjs"]
    TXT --> GT["scripts/gerar-migracoes.mjs"]
    GA --> R1["R__acervo_e_cronologia.sql"]
    GT --> R2["R__textos_e_midias.sql"]
    R1 --> FW["Flyway<br/>(reaplica quando o checksum muda)"]
    R2 --> FW
    FW --> DB[("Banco")]
    DB --> API["API"] --> APP["Angular"]
```

As migrações versionadas V1 a V5 não são editadas depois de aplicadas. Toda mudança de conteúdo entra pelas duas migrações repetíveis, que o Flyway reaplica sem apagar `api/data`. Os geradores validam o conteúdo antes de escrever o SQL: slugs, links internos, imagens, nomes de interativos e tamanhos de coluna.

## 3. Componentes

### API (`api/src/main/java/br/com/museudosoftware`)

```mermaid
flowchart TB
    subgraph controlador
        CC[CatalogoController]
        IC[InteracaoController]
        DC[DocumentacaoController]
        EH[ApiExceptionHandler]
    end
    subgraph servico
        CS[CatalogoService]
        IS[InteracaoService]
        CR[Cronologia]
        TX[Texto]
    end
    subgraph repositorio
        R["9 interfaces<br/>JpaRepository"]
    end
    subgraph dominio
        E["Entidades JPA<br/>Evento, Periodo, Eixo, Personagem,<br/>Tecnologia, Exposicao, Fonte, Midia,<br/>Sessao, Interacao"]
        EN["Enums<br/>TipoEvento, AlvoTipo, Precisao,<br/>Prioridade, TipoPersonagem"]
    end
    DTO["dto/Dtos.java<br/>(records)"]
    CC --> CS
    IC --> IS
    CS --> CR
    CS --> TX
    CS --> R
    IS --> R
    R --> E
    CS --> DTO
    IS --> DTO
    EH -. "404 / 400 em JSON" .-> CC
```

| Pacote | Papel |
| --- | --- |
| `controlador` | Rotas REST. Não tem regra de negócio; valida a entrada com Bean Validation (`@Valid`). `ApiExceptionHandler` converte exceções em respostas 400 e 404 padronizadas. |
| `servico` | Regras: ordem cronológica (`Cronologia.ORDEM`), busca sem acento (`Texto`), filtros, registro de interações com relógio injetável (`Clock`). |
| `repositorio` | Acesso a dados com Spring Data JPA. |
| `dominio` | Entidades com campos privados e construtores protegidos para o JPA. |
| `dto` | Records imutáveis que definem o contrato JSON. Entidades nunca saem pela API. |
| `config` | CORS, `Clock` e OpenAPI. |

### Front-end (`app/src/app`)

```mermaid
flowchart TB
    AppC["App (casca)<br/>topo, menu, rodapé"] --> RT["Rotas com carregamento sob demanda<br/>(15 rotas)"]
    AppC --> BA["BarraApp<br/>(navegação inferior no celular)"]
    AppC --> AV["AvisosPwa<br/>(sem conexão, nova versão)"]
    AppC --> BG["BuscaGlobal (Ctrl+K)"]
    RT --> PG["Páginas<br/>home, linha-do-tempo, periodo, evento,<br/>personagens, tecnologias, exposicoes,<br/>busca, fontes, estatisticas, sobre"]
    PG --> TR["TextoRico<br/>(parser + renderizador)"]
    TR --> INT["Interativos<br/>(máquina de Turing, JVM, Pix, CPF,<br/>atenção, diagramas configuráveis...)"]
    PG --> SV
    subgraph core["core (serviços)"]
        SV[ApiService]
        IS2[InteracaoService]
        PS[PwaService]
        TS[TemaService]
        ES["estado.ts<br/>(carregando / erro / dados)"]
    end
    SV --> HTTP["HttpClient → /api/**"]
    IS2 --> HTTP
```

Cada página converte a chamada HTTP em um estado `{ carregando, erro, dados }` (`comEstado` em `core/estado.ts`) e o expõe como signal com `toSignal`. O template mostra carregamento, erro ou conteúdo sem lógica imperativa.

## 4. Sequência: abrir um verbete

```mermaid
sequenceDiagram
    actor V as Visitante
    participant A as Angular (EventoPage)
    participant W as Service worker
    participant API as API Spring
    participant DB as Banco
    V->>A: toca em um evento da linha do tempo
    A->>W: GET /api/eventos/{slug}
    alt com conexão
        W->>API: repassa (estratégia freshness, limite de 6 s)
        API->>DB: SELECT evento + relações
        DB-->>API: linhas
        API-->>W: 200 EventoDetalheDto (JSON)
        W->>W: guarda a resposta no cache
        W-->>A: 200
    else sem conexão e já visitado
        W-->>A: 200 (resposta do cache)
    else sem conexão e nunca visitado
        W-->>A: 504
        A-->>V: mensagem "esta página ainda não foi aberta neste aparelho"
    end
    A-->>V: verbete com imagens, fontes e interativos
    A-)API: POST /api/interacoes (ABRIR_EVENTO, tela, alvo)
    Note over A,API: o registro é assíncrono e falhas são ignoradas,<br/>para nunca atrapalhar a navegação
```

## 5. Sequência: registro de uso

```mermaid
sequenceDiagram
    participant A as InteracaoService (Angular)
    participant S as sessionStorage
    participant API as InteracaoController
    participant IS as InteracaoService (Java)
    participant DB as Banco
    A->>S: lê museu.sessao
    alt primeira ação da visita
        A->>API: POST /api/sessoes {dispositivo}
        API->>IS: iniciarSessao
        IS->>DB: INSERT sessao (UUID, data e hora)
        API-->>A: 201 {id}
        A->>S: grava museu.sessao
    end
    A->>API: POST /api/interacoes {sessaoId, tipoEvento, tela, alvoTipo, alvoId}
    API->>IS: registrar (após @Valid)
    IS->>DB: existe a sessão?
    alt sessão inexistente
        IS-->>API: RecursoNaoEncontradoException → 404
    else ok
        IS->>DB: INSERT interacao (ocorrido_em = Clock)
        API-->>A: 201
    end
```

## 6. Implantação

```mermaid
flowchart LR
    subgraph Dev["Desenvolvimento (Windows)"]
        NG["ng serve :4200<br/>proxy /api → :8080"]
        SB["mvn spring-boot:run :8080"]
        H2[("api/data/museu.mv.db")]
        NG --> SB --> H2
    end
    subgraph Demo["Demonstração do PWA"]
        BUILD["ng build<br/>dist/app/browser + ngsw"]
        SP["scripts/servir-pwa.mjs :4300<br/>arquivos + proxy /api"]
        SB2["API :8080"]
        BUILD --> SP --> SB2
        LOC["Android: USB + adb reverse (localhost)<br/>iPhone: HTTPS local com mkcert"] --> SP
        CEL["Celular"] --> LOC
    end
    subgraph Prod["Produção (proposta)"]
        RP["Servidor HTTPS<br/>(Nginx ou similar)<br/>arquivos do build + proxy /api"]
        API3["API Spring (jar)"]
        PG[("PostgreSQL<br/>perfil postgres")]
        RP --> API3 --> PG
    end
```

- O service worker só funciona em HTTPS ou em `localhost`. Para instalar no celular, o Android acessa `localhost` pelo cabo USB (`adb reverse`) e o iPhone usa HTTPS na rede local com certificado do mkcert; nenhum dos dois expõe o computador à internet (detalhes em [mobile-pwa.md](mobile-pwa.md), seção 4).
- O perfil `postgres` (`application-postgres.yml`) existe para uma implantação real; o PI usa H2 em arquivo. A API foi executada com esse perfil sobre PostgreSQL 16 em 03/12/2026, com respostas idênticas às do H2 ([testes.md](testes.md), seção 4.5).
- O ambiente de produção é uma proposta: não há servidor público configurado.

## 7. Modelo entidade-relacionamento

```mermaid
erDiagram
    PERIODO ||--o{ EVENTO : agrupa
    EIXO ||--o{ EVENTO : classifica
    EVENTO }o--o{ EVENTO : "evento_relacao"
    EVENTO }o--o{ PERSONAGEM : "evento_personagem"
    EVENTO }o--o{ TECNOLOGIA : "evento_tecnologia"
    EVENTO }o--o{ FONTE : "evento_fonte"
    PERSONAGEM }o--o{ FONTE : "personagem_fonte"
    TECNOLOGIA }o--o{ FONTE : "tecnologia_fonte"
    EXPOSICAO }o--o{ EVENTO : "exposicao_evento"
    EVENTO ||--o{ MIDIA : ilustra
    PERSONAGEM ||--o{ MIDIA : ilustra
    TECNOLOGIA ||--o{ MIDIA : ilustra
    SESSAO ||--o{ INTERACAO : registra

    PERIODO {
        bigint id PK
        varchar slug
        varchar nome
        int ano_inicio
        int ano_fim
        int ordem
    }
    EIXO {
        bigint id PK
        varchar slug
        varchar nome
    }
    EVENTO {
        bigint id PK
        varchar slug
        varchar titulo
        text resumo
        text texto
        varchar data_exibicao
        int ano
        int mes
        int dia
        int ano_fim
        boolean data_aproximada
        varchar precisao
        boolean brasil
        varchar categoria
        varchar prioridade
    }
    PERSONAGEM {
        bigint id PK
        varchar slug
        varchar nome
        varchar tipo
    }
    TECNOLOGIA {
        bigint id PK
        varchar slug
        varchar nome
        int ano_criacao
    }
    FONTE {
        bigint id PK
        varchar titulo
        varchar url
    }
    EXPOSICAO {
        bigint id PK
        varchar slug
        varchar titulo
        int ordem
    }
    MIDIA {
        bigint id PK
        varchar url
        varchar legenda
        varchar texto_alternativo
        varchar fonte_url
        varchar credito
        varchar licenca
        boolean provisoria
    }
    SESSAO {
        varchar id PK "UUID"
        timestamp iniciada_em
        varchar dispositivo
    }
    INTERACAO {
        bigint id PK
        varchar sessao_id FK
        varchar tipo_evento "CHECK, 10 valores"
        varchar tela
        varchar alvo_tipo "CHECK, 7 valores"
        varchar alvo_id "sem FK"
        timestamp ocorrido_em
    }
```

O dicionário de campos e as restrições estão em [modelo-de-dados.md](modelo-de-dados.md). `interacao.alvo_id` não tem chave estrangeira porque pode apontar para tabelas diferentes (o tipo está em `alvo_tipo`) ou para um termo de busca.

## 8. Endpoints

| Método | Rota | Resposta |
| --- | --- | --- |
| GET | `/api/eixos` | Eixos temáticos |
| GET | `/api/periodos` | Os cinco períodos, em ordem |
| GET | `/api/periodos/{slug}/eventos` | Eventos do período, em ordem cronológica |
| GET | `/api/eventos?brasil=&eixo=` | Eventos filtrados por Brasil e por eixo |
| GET | `/api/eventos/{slug}` | Verbete completo: texto, imagens, fontes, relações |
| GET | `/api/personagens`, `/api/personagens/{slug}` | Pessoas e organizações |
| GET | `/api/tecnologias`, `/api/tecnologias/{slug}` | Tecnologias |
| GET | `/api/exposicoes`, `/api/exposicoes/{slug}` | Percursos guiados |
| GET | `/api/fontes` | Referências |
| GET | `/api/busca?q=&ordem=` | Busca sem acento em eventos, personagens e tecnologias (`ordem=relevancia` ou `cronologica`) |
| POST | `/api/sessoes` | Abre uma sessão anônima (201) |
| POST | `/api/interacoes` | Grava uma interação (201; 400 se inválida; 404 se a sessão não existe) |
| GET | `/api/estatisticas` | Totais de sessões e interações, por tipo de evento e por tela |
| GET | `/swagger-ui.html` | Documentação OpenAPI interativa (springdoc) |

## 9. Decisões de arquitetura

As decisões e as datas estão em [decisoes.md](decisoes.md). As principais:

- **Angular em vez de React Native.** O projeto começou previsto em Expo e foi implementado em Angular, a stack que a equipe domina. A versão para celular é um PWA do mesmo código ([mobile-pwa.md](mobile-pwa.md)). A arquitetura foi autorizada pela professora líder do PI e pelo professor de Construção de Software II.
- **Conteúdo como código.** Planilha → scripts → migrações repetíveis. Assim o conteúdo tem histórico no Git, revisão e validação automática.
- **DTOs como records.** O contrato da API fica explícito e imutável; as entidades JPA ficam internas.
- **Ordem cronológica numérica.** `Cronologia.chave` evita comparar datas como texto, e o front recebe a chave pronta para ordenar listas combinadas.
- **Registro de uso tolerante a falhas.** O envio das interações é assíncrono e ignora erros, para nunca bloquear a navegação.
