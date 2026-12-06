# Museu do Software

Museu web responsivo sobre a história do software, do século XIX à inteligência artificial, com destaque para as contribuições brasileiras. Funciona no computador, no tablet e no celular, e pode ser instalado como aplicativo (PWA).

Projeto Integrador 2026/2 · Engenharia de Software, 6º período · Faculdade SENAI FATESG · Abordagem 1 (Museu Web Responsivo), eixo Software.

**Equipe:** Christian Amsberg Janner, Lucca Lopes Araújo e Lucas Valadares. Professora líder do PI: Carmen Cecilia Centeno da Silva.

## Sumário

- [Visão geral](#visão-geral)
- [Funcionalidades](#funcionalidades)
- [Tecnologias](#tecnologias)
- [Arquitetura](#arquitetura)
- [Estrutura do repositório](#estrutura-do-repositório)
- [Como executar](#como-executar)
- [Banco de dados](#banco-de-dados)
- [Aplicativo no celular (PWA)](#aplicativo-no-celular-pwa)
- [API](#api)
- [Registro de interações](#registro-de-interações)
- [Conteúdo](#conteúdo)
- [Testes e verificações](#testes-e-verificações)
- [Documentação](#documentação)
- [Entregas acadêmicas](#entregas-acadêmicas)

## Visão geral

O acervo tem 71 acontecimentos organizados em cinco períodos e quatro eixos temáticos, com 50 personagens, 42 tecnologias e 7 percursos guiados. Cada verbete tem resumo, texto ampliado, fontes consultáveis e imagem com crédito e licença ou uma ilustração interativa. 52 verbetes têm destaque brasileiro.

| Período | Faixa | Verbetes |
| --- | --- | --- |
| Primórdios | antes de 1950 | 5 |
| Fundação | 1950–1970 | 14 |
| Expansão | 1970–1990 | 19 |
| Internet | 1990–2010 | 21 |
| Era Digital e IA | 2010–hoje | 12 |

## Funcionalidades

- Linha do tempo por período, com filtro "Software no Brasil".
- Verbetes com texto ampliado, galeria de imagens, sumário, fontes em ABNT, relacionados, anterior e próximo.
- Interativos que explicam o funcionamento: máquina de Turing, programa armazenado, JVM, recursão, dígitos do CPF, Pix, atenção e geração de texto em modelos de linguagem, entre outros.
- Personagens, tecnologias e percursos guiados.
- Busca global (Ctrl+K) que ignora acentos e maiúsculas.
- Temas claro e escuro.
- Registro anônimo de uso e página de estatísticas.
- No celular: barra de navegação inferior, menu em folha, alvos de toque de 44 px, instalação na Tela de Início, páginas visitadas disponíveis sem internet e aviso de nova versão.

## Tecnologias

| Camada | Tecnologias |
| --- | --- |
| Front-end | Angular 22 (componentes standalone, signals, rotas sob demanda), TypeScript, RxJS, SCSS, `@angular/service-worker` |
| Back-end | Java 21, Spring Boot 3.4 (Web, Data JPA, Validation), springdoc-openapi |
| Banco | H2 em arquivo (perfil PostgreSQL disponível), Flyway |
| Testes | JUnit 5, Mockito, MockMvc, Vitest, Playwright, axe-core |
| Conteúdo e ferramentas | Planilha de pesquisa e scripts Node.js que geram as migrações; PowerShell para verificação e backup no Windows |

## Arquitetura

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

A API é organizada em camadas (controlador, serviço, repositório, domínio e DTOs) e todas as listas seguem a mesma ordem cronológica (`Cronologia.ORDEM`). O app conversa só com `/api/**`: em desenvolvimento, o `ng serve` encaminha `/api` para a porta 8080 (`app/proxy.conf.json`). Diagramas de componentes, sequência, implantação e entidade-relacionamento em [docs/arquitetura.md](docs/arquitetura.md).

## Estrutura do repositório

```text
museu-do-software/
├── api/          API REST Spring Boot (porta 8080); banco H2 local em api/data (não versionado)
├── app/          Front-end Angular e PWA (porta 4200 em desenvolvimento)
├── conteudo/     Exportações da planilha (*.txt) e textos ampliados (textos/<slug>.md)
├── docs/         Documentação técnica: arquitetura, API, dados, testes, IHC, PWA, evidências e pesquisa
├── entregas/     Uma pasta por disciplina, com PDF e DOCX entregues, e a apresentação
├── scripts/      Geração das migrações, verificações (Playwright, axe-core, PGlite), servidor da PWA e backup
└── README.md
```

> **Não apague `api/data`.** É o banco local. O Flyway atualiza o conteúdo sozinho quando as migrações repetíveis mudam.

## Como executar

Pré-requisitos: Java 21, Maven 3.9 e Node.js 22.22 ou mais recente (exigência do Angular 22). No Windows, se o Maven não estiver instalado, `scripts\verificar.ps1` baixa a versão 3.9.11 para `C:\Dev\tools`; nesse caso, troque `mvn` por `C:\Dev\tools\apache-maven-3.9.11\bin\mvn.cmd` nos comandos abaixo.

Comandos para Windows (PowerShell), a partir da raiz do repositório:

```powershell
# 1. testes da API
powershell -ExecutionPolicy Bypass -File .\scripts\verificar.ps1

# 2. API em http://localhost:8080 (documentação em /swagger-ui.html)
cd api; mvn spring-boot:run

# 3. em outro terminal: front-end em http://localhost:4200 (encaminha /api para a 8080)
cd app; npm install; npm start

# 4. em outro terminal, com os dois rodando: confere a integração
powershell -ExecutionPolicy Bypass -File .\scripts\verificar-integracao.ps1
```

Em Linux ou macOS, os mesmos passos sem os scripts PowerShell: `cd api && mvn test`, `cd api && mvn spring-boot:run` e `cd app && npm install && npm start`.

## Banco de dados

| Perfil | Banco | Configuração |
| --- | --- | --- |
| padrão | H2 em arquivo, modo PostgreSQL, em `api/data/museu` | `api/src/main/resources/application.yml` |
| `postgres` | PostgreSQL 16 | `api/src/main/resources/application-postgres.yml`; endereço, usuário e senha por variáveis de ambiente |

```powershell
# API sobre PostgreSQL (use um banco próprio para o museu; a senha vem só de variável de ambiente)
$env:MUSEU_DB_URL = "jdbc:postgresql://localhost:5432/museu"
$env:MUSEU_DB_USER = "museu"
$env:MUSEU_DB_PASSWORD = "<senha>"
cd api; mvn spring-boot:run "-Dspring-boot.run.profiles=postgres"
```

As tabelas são criadas pelo Flyway: V1 a V5 (estrutura e conteúdo inicial, que não podem mudar) e duas migrações repetíveis com o acervo atual (`R__acervo_e_cronologia.sql` e `R__textos_e_midias.sql`). `scripts\backup-banco.ps1` faz o backup conferido de `api/data` com a API parada; `-Restaurar <pasta>` restaura. Tabelas, campos e valores permitidos em [docs/modelo-de-dados.md](docs/modelo-de-dados.md).

## Aplicativo no celular (PWA)

O service worker só é ativado no build de produção e só funciona em HTTPS ou em `localhost`.

```powershell
cd app; npx ng build; cd ..
node scripts\servir-pwa.mjs --porta 4300 --api http://localhost:8080
# abra http://localhost:4300
```

Para instalar num celular sem expor o computador à internet: no Android, ligue o celular pelo cabo USB, rode `adb reverse tcp:4300 tcp:4300` e abra `http://localhost:4300` no Chrome do celular (menu Mais → "Instalar o aplicativo"); no iPhone, sirva por HTTPS na rede local com um certificado do mkcert (`node scripts\servir-pwa.mjs --rede --https certificado.pem chave.pem`) e instale pelo Safari (Compartilhar → "Adicionar à Tela de Início"). Passo a passo em [docs/mobile-pwa.md](docs/mobile-pwa.md), seção 4.

Sem internet, abrem a interface e as páginas já visitadas. Busca, registro de interações e fotos de outros sites precisam de conexão.

## API

Base: `http://localhost:8080/api`. Documentação interativa: `/swagger-ui.html`.

| Método | Rota | Descrição |
| --- | --- | --- |
| GET | `/eixos` | Eixos temáticos |
| GET | `/periodos` | Períodos em ordem |
| GET | `/periodos/{slug}/eventos` | Eventos do período |
| GET | `/eventos?brasil=&eixo=` | Eventos com filtros |
| GET | `/eventos/{slug}` | Verbete completo |
| GET | `/personagens`, `/personagens/{slug}` | Personagens |
| GET | `/tecnologias`, `/tecnologias/{slug}` | Tecnologias |
| GET | `/exposicoes`, `/exposicoes/{slug}` | Percursos guiados |
| GET | `/fontes` | Referências |
| GET | `/busca?q=&ordem=` | Busca com no mínimo 2 caracteres; `ordem` é `relevancia` (padrão) ou `cronologica` |
| POST | `/sessoes` | Abre uma sessão anônima |
| POST | `/interacoes` | Registra uma interação |
| GET | `/estatisticas` | Totais por tipo de evento e por tela |

Erros seguem um formato único em JSON (Problem Details): 400 para pedido inválido e 404 para recurso inexistente. Parâmetros, exemplos de resposta reais e códigos de status de cada rota estão em [docs/api.md](docs/api.md).

## Registro de interações

O app grava as ações do visitante para acompanhamento de uso, sem dados pessoais:

```http
POST /api/sessoes      {"dispositivo": "mobile"}
                       → 201 {"id": "<uuid>", "iniciadaEm": "2026-12-07T10:00:00"}

POST /api/interacoes   {"sessaoId": "<uuid>", "tipoEvento": "ABRIR_EVENTO",
                        "tela": "evento", "alvoTipo": "EVENTO", "alvoId": "unix"}
                       → 201
```

| Tabela | Campos |
| --- | --- |
| `sessao` | `id`, `iniciada_em`, `dispositivo` |
| `interacao` | `id`, `sessao_id`, `tipo_evento`, `tela`, `alvo_tipo`, `alvo_id`, `ocorrido_em` |

| Campo | Regras |
| --- | --- |
| `sessaoId` | Obrigatório, até 36 caracteres; a sessão precisa existir (senão 404) |
| `tipoEvento` | Obrigatório: `ABRIR_TELA`, `ABRIR_PERIODO`, `ABRIR_EVENTO`, `ABRIR_PERSONAGEM`, `ABRIR_TECNOLOGIA`, `ABRIR_EXPOSICAO`, `ABRIR_FONTE`, `FILTRAR_EIXO`, `FILTRAR_BRASIL`, `BUSCAR` |
| `tela` | Obrigatório, até 60 caracteres |
| `alvoTipo` | Opcional: `PERIODO`, `EIXO`, `EVENTO`, `PERSONAGEM`, `TECNOLOGIA`, `EXPOSICAO`, `BUSCA` |
| `alvoId` | Opcional, até 120 caracteres (slug ou termo buscado) |
| `ocorrido_em` | Definido pelo servidor, com o relógio da aplicação |

O envio é assíncrono e as falhas são ignoradas, para nunca atrapalhar a navegação. Registros reais gravados pelo app e consultas de exemplo para analytics em [docs/api.md](docs/api.md); a demonstração de 04/12/2026 está em [docs/evidencias/](docs/evidencias/).

## Conteúdo

A planilha de pesquisa é a fonte única do conteúdo:

```mermaid
flowchart LR
    P["Planilha de pesquisa"] --> CSV["CSV exportado"]
    CSV -- "planilha-para-txt.mjs" --> TXT["conteudo/*.txt"]
    MD["conteudo/textos/&lt;slug&gt;.md"] --> GM
    TXT --> GM["gerar-migracoes.mjs"]
    GM --> R["R__acervo_e_cronologia.sql<br/>R__textos_e_midias.sql"]
    R --> FW["Flyway"] --> DB[("Banco")] --> API["API"] --> APP["Angular"]
```

- `node scripts/planilha-para-txt.mjs Eventos caminho/Eventos.csv` converte uma aba exportada (Eventos, Personagens, Tecnologias, Exposicoes, Relacoes ou Midias).
- `node scripts/gerar-migracoes.mjs` valida o conteúdo e gera as duas migrações repetíveis; `node scripts/auditar-licencas.mjs` atualiza [docs/licencas-imagens.md](docs/licencas-imagens.md).
- Não edite à mão os arquivos gerados nem as migrações V1 a V5.
- Textos ampliados em `conteudo/textos/<slug>.md`, com marcações próprias: `## Seção`, `- lista`, `> **Rótulo.** destaque`, `:: data | marco`, `[[imagem N]]`, `[[comparar N M]]`, `[[interativo nome]]`, blocos de código e links internos `[texto](/evento/slug)`.
- Interativos: componentes registrados no `@switch` de `app/src/app/shared/texto-rico.ts` e ilustrações configuráveis em `app/src/app/shared/diagramas.ts`. O gerador recusa nomes desconhecidos.

Regras de conteúdo: apenas história do software (hardware só como contexto); toda afirmação com fonte consultável; divergências entre fontes registradas; referências em ABNT. As imagens são carregadas dos acervos de origem, com crédito, licença e link (condições em [docs/licencas-imagens.md](docs/licencas-imagens.md)).

## Testes e verificações

As ferramentas de verificação em Node.js são instaladas uma vez:

```powershell
npm install --prefix scripts
npx --prefix scripts playwright install chromium
```

| Comando | O que faz |
| --- | --- |
| `scripts\verificar.ps1` | 48 testes da API (unidade e integração) |
| `scripts\verificar.ps1 -Cobertura` | Testes da API com relatório de cobertura (JaCoCo) em `api\target\site\jacoco\index.html` |
| `cd app; npx ng test --watch=false` | 28 testes do front-end |
| `scripts\verificar-integracao.ps1` | Integração, com a API e o app rodando; `-Banco` consulta o banco com a API parada |
| `node scripts\testar-responsividade.mjs http://localhost:4300` | 7 larguras, 86 páginas: rolagem horizontal e alvos de toque |
| `node scripts\testar-pwa.mjs http://localhost:4300` | Instalação, service worker e comportamento sem internet; `--atualizacao` simula uma versão nova |
| `node scripts\auditar-acessibilidade.mjs http://localhost:4300` | Regras WCAG A e AA com axe-core em 13 telas, temas e aparelhos, e foco do teclado |
| `node scripts\revisar-acessibilidade.mjs http://localhost:4300` | Títulos, marcos, link de pular, percurso completo com Tab, alvos de 24 px e contraste que o axe não decide |
| `node scripts\validar-migracoes-postgres.mjs` | Aplica as migrações num PostgreSQL embutido (PGlite) e confere o acervo |
| `node scripts\comparar-h2-postgres.mjs <api-postgres> <api-h2>` | Compara rota por rota a API em PostgreSQL com a API em H2 |

Resultados, e o que foi testado por emulação ou em aparelho físico, em [docs/testes.md](docs/testes.md). Última execução completa: 03/12/2026, com 48 testes na API (cobertura de 96,3% das linhas), 28 no front-end, 0 violações de acessibilidade e a API validada também sobre PostgreSQL 16. Em 05/12/2026, a API, a PWA, a responsividade e a acessibilidade foram repetidas no Windows 11, sem falhas ([docs/testes.md](docs/testes.md#11-execução-no-windows-05122026)).

## Documentação

Índice completo em [docs/README.md](docs/README.md).

| Documento | Conteúdo |
| --- | --- |
| [arquitetura.md](docs/arquitetura.md) | Diagramas de arquitetura, componentes, sequência, implantação e entidade-relacionamento |
| [api.md](docs/api.md) | Endpoints com respostas reais e consultas SQL para análise |
| [modelo-de-dados.md](docs/modelo-de-dados.md) | Tabelas, campos, valores permitidos e migrações |
| [testes.md](docs/testes.md) | Testes automatizados, verificações por emulação e manuais, com resultados |
| [mobile-pwa.md](docs/mobile-pwa.md) | Decisão pelo PWA, recursos, limites sem internet, HTTPS e iOS |
| [ihc.md](docs/ihc.md) | Público-alvo, heurísticas de Nielsen, avaliação heurística e acessibilidade |
| [decisoes.md](docs/decisoes.md) | Registro datado das decisões de projeto |

## Entregas acadêmicas

Os arquivos entregues de cada disciplina estão em [entregas/](entregas/). O PDF é a versão de leitura; o DOCX ou PPTX é a versão editável do mesmo conteúdo.

| Disciplina | Professor | Documento |
| --- | --- | --- |
| Construção de Software II | Jonatas Edward Dias De Oliveira | [construcao-de-software-ii.pdf](entregas/construcao-software/construcao-de-software-ii.pdf) |
| Teste de Software | Reinaldo de Souza Junior | [testes-de-unidade.pdf](entregas/teste-de-software/testes-de-unidade.pdf) |
| Interação Humano-Computador | Jonatas Edward Dias De Oliveira | [projeto-de-interacao.pdf](entregas/ihc/projeto-de-interacao.pdf) |
| Análise e Projeto de Algoritmos | Carmen Cecilia Centeno da Silva | [relatorio-tecnico.pdf](entregas/analise-algoritmos/relatorio-tecnico.pdf) e [experimento](entregas/analise-algoritmos/experimento/) |
| Paradigmas de Linguagem de Programação | Allan da Silva Braga | [paradigmas-de-programacao.pdf](entregas/paradigmas-programacao/paradigmas-de-programacao.pdf) |
| Empreendedorismo | Wellington Ribeiro Lopes | [empreendedorismo.pdf](entregas/empreendedorismo/empreendedorismo.pdf), [Canvas](entregas/empreendedorismo/bmc.pdf), [persona](entregas/empreendedorismo/persona.pdf), [manual da marca](entregas/empreendedorismo/manual-da-marca.pdf) e [arquivos da marca](entregas/empreendedorismo/marca/) |
| Apresentação final | Todos | [slides](entregas/apresentacao/apresentacao.pdf) e [roteiro](entregas/apresentacao/roteiro.pdf) |
