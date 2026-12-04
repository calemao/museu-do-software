# Museu do Software

Museu web responsivo sobre a história do software, do século XIX à inteligência artificial, com destaque para as contribuições brasileiras. Funciona no computador, no tablet e no celular, e pode ser instalado como aplicativo (PWA).

Projeto Integrador 2026/2 · Engenharia de Software, 6º período · Faculdade SENAI FATESG · Abordagem 1 (Museu Web Responsivo), eixo Software.

**Equipe:** Christian Amsberg Janner, Lucca Lopes Araújo e Lucas Valadares. Professora líder do PI: Carmen Cecilia Centeno da Silva.

## Sumário

- [Visão geral](#visão-geral)
- [Funcionalidades](#funcionalidades)
- [Tecnologias](#tecnologias)
- [Estrutura do repositório](#estrutura-do-repositório)
- [Como executar](#como-executar)
- [Aplicativo no celular (PWA)](#aplicativo-no-celular-pwa)
- [API](#api)
- [Registro de interações](#registro-de-interações)
- [Conteúdo](#conteúdo)
- [Testes e verificações](#testes-e-verificações)
- [Documentação](#documentação)
- [Prazos](#prazos)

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
| Testes | JUnit 5, Mockito, MockMvc, Vitest, Playwright |
| Conteúdo | Planilha de pesquisa e scripts Python que geram as migrações |

## Estrutura do repositório

```text
museu-do-software/
├── api/          API REST Spring Boot (porta 8080); banco H2 em api/data
├── app/          Front-end Angular e PWA (porta 4200 em desenvolvimento)
├── conteudo/     Exportações da planilha (*.txt) e textos ampliados (textos/<slug>.md)
├── scripts/      Geradores de migração e dos documentos de entrega, verificações, testes com Playwright e backup do banco
├── docs/         Documentação técnica e acadêmica (índice em docs/README.md)
└── entregas/     Uma pasta por disciplina (DOCX e PDF) e a apresentação de 07/12
```

> **Não apague `api/data`.** É o banco local. O Flyway atualiza o conteúdo sozinho quando as migrações repetíveis mudam.

## Como executar

Pré-requisitos: Java 21, Node.js 22.22 ou mais recente (exigência do Angular 22) e Python 3 para os scripts. Se o Maven não estiver instalado, `scripts/verificar.ps1` baixa a versão 3.9.11 para `C:\Dev\tools`; nesse caso, troque `mvn` por `C:\Dev\tools\apache-maven-3.9.11\bin\mvn.cmd` nos comandos abaixo.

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

# com a API parada: consulta o banco (somente leitura)
powershell -ExecutionPolicy Bypass -File .\scripts\verificar-integracao.ps1 -Banco
```

## Aplicativo no celular (PWA)

O service worker só é ativado no build de produção e só funciona em HTTPS ou em `localhost`.

```powershell
cd app; npx ng build; cd ..
python scripts\servir-pwa.py --porta 4300 --api http://localhost:8080
# abra http://localhost:4300
```

Para instalar num celular sem expor o computador à internet: no Android, ligue o celular pelo cabo USB, rode `adb reverse tcp:4300 tcp:4300` e abra `http://localhost:4300` no Chrome do celular (menu Mais → "Instalar o aplicativo"); no iPhone, sirva por HTTPS na rede local com um certificado do mkcert (`python scripts\servir-pwa.py --rede --https certificado.pem chave.pem`) e instale pelo Safari (Compartilhar → "Adicionar à Tela de Início"). Passo a passo em [docs/mobile-pwa.md](docs/mobile-pwa.md), seção 4.

Sem internet, abrem a interface e as páginas já visitadas. Busca, registro de interações e fotos de outros sites precisam de conexão. Detalhes em [docs/mobile-pwa.md](docs/mobile-pwa.md).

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

Todas as listas seguem `Cronologia.ORDEM`: período e depois ano, mês e dia comparados como números, nunca como texto. Cada evento traz `chaveCronologica` para o front ordenar listas combinadas. Diagramas e detalhes em [docs/arquitetura.md](docs/arquitetura.md).

## Registro de interações

O app grava as ações do visitante para acompanhamento de uso, sem dados pessoais:

```http
POST /api/sessoes      {"dispositivo": "mobile"}
                       → 201 {"id": "<uuid>", "iniciadaEm": "2026-12-07T10:00:00"}

POST /api/interacoes   {"sessaoId": "<uuid>", "tipoEvento": "ABRIR_EVENTO",
                        "tela": "evento", "alvoTipo": "EVENTO", "alvoId": "unix"}
                       → 201
```

| Campo | Regras |
| --- | --- |
| `sessaoId` | Obrigatório, até 36 caracteres; a sessão precisa existir (senão 404) |
| `tipoEvento` | Obrigatório: `ABRIR_TELA`, `ABRIR_PERIODO`, `ABRIR_EVENTO`, `ABRIR_PERSONAGEM`, `ABRIR_TECNOLOGIA`, `ABRIR_EXPOSICAO`, `ABRIR_FONTE`, `FILTRAR_EIXO`, `FILTRAR_BRASIL`, `BUSCAR` |
| `tela` | Obrigatório, até 60 caracteres |
| `alvoTipo` | Opcional: `PERIODO`, `EIXO`, `EVENTO`, `PERSONAGEM`, `TECNOLOGIA`, `EXPOSICAO`, `BUSCA` |
| `alvoId` | Opcional, até 120 caracteres (slug ou termo buscado) |
| `ocorrido_em` | Definido pelo servidor, com o relógio da aplicação |

O envio é assíncrono e as falhas são ignoradas, para nunca atrapalhar a navegação. Modelo completo em [docs/modelo-de-dados.md](docs/modelo-de-dados.md); registros reais gravados pelo app e consultas de exemplo para analytics em [docs/api.md](docs/api.md).

## Conteúdo

A planilha de pesquisa é a fonte única do conteúdo:

```text
Planilha → CSV → conteudo/*.txt e conteudo/midias.txt → scripts/gerar_acervo.py e gerar_textos.py
         → migrações repetíveis do Flyway (R__*.sql) → banco → API → Angular
```

- `python scripts/planilha_csv_para_txt.py Eventos caminho/Eventos.csv` e `python scripts/midias_csv_para_txt.py Midias.csv` convertem as abas exportadas.
- `python scripts/gerar_acervo.py` e `python scripts/gerar_textos.py` validam o conteúdo e geram `R__acervo_e_cronologia.sql` e `R__textos_e_midias.sql`.
- Não edite à mão os arquivos gerados nem as migrações V1 a V5.
- Textos ampliados em `conteudo/textos/<slug>.md`, com marcações próprias: `## Seção`, `- lista`, `> **Rótulo.** destaque`, `:: data | marco`, `[[imagem N]]`, `[[comparar N M]]`, `[[interativo nome]]`, blocos de código e links internos `[texto](/evento/slug)`.
- Interativos: componentes registrados no `@switch` de `app/src/app/shared/texto-rico.ts` e ilustrações configuráveis em `app/src/app/shared/diagramas.ts`. O gerador recusa nomes desconhecidos.
- Imagens com `provisoria = Sim` são de uso acadêmico interno e devem ser trocadas antes de qualquer publicação (`SELECT url, fonte_url FROM midia WHERE provisoria = TRUE`). Hoje não há nenhuma.

Regras de conteúdo: apenas história do software (hardware só como contexto); toda afirmação com fonte consultável; divergências entre fontes registradas; referências em ABNT.

## Testes e verificações

| Comando | O que faz |
| --- | --- |
| `scripts\verificar.ps1` | 48 testes da API (unidade e integração) |
| `cd app; npx ng test --watch=false` | 28 testes do front-end |
| `scripts\verificar-integracao.ps1` | Integração, com a API e o app rodando |
| `python scripts\auditoria-paginas.py http://localhost:4200` | Os 71 verbetes no computador e no celular, temas claro e escuro |
| `python scripts\gerar_auditoria.py auditoria-paginas.json` | Atualiza `docs/auditoria-verbetes.md` |
| `python scripts\testar-responsividade.py http://localhost:4300` | 7 larguras, 86 páginas: rolagem horizontal e alvos de toque |
| `python scripts\testar-pwa.py http://localhost:4300` | Instalação, service worker e comportamento sem internet |
| `python scripts\auditar-acessibilidade.py http://localhost:4300 <axe.min.js>` | Regras WCAG A e AA com axe-core em 13 telas, temas e aparelhos, e foco do teclado |
| `python scripts\revisar-acessibilidade.py http://localhost:4300 <axe.min.js>` | Títulos, marcos, link de pular, percurso completo com Tab, alvos de 24 px e contraste que o axe não decide |
| `node scripts\validar-migracoes-postgres.mjs` | Aplica as migrações num PostgreSQL embutido (PGlite) e confere o acervo |
| `scripts\verificar.ps1 -Cobertura` | Testes da API com relatório de cobertura (JaCoCo) em `api\target\site\jacoco\index.html` |
| `python scripts\comparar-h2-postgres.py <api-postgres> <api-h2>` | Compara rota por rota a API em PostgreSQL com a API em H2 |
| `scripts\backup-banco.ps1` | Backup conferido de `api/data` (com a API parada); `-Restaurar <pasta>` restaura |
| `python scripts\auditar_licencas.py` | Gera `docs/licencas-imagens.md` com as condições de cada licença |

Os scripts Python precisam de `pip install playwright` e `python -m playwright install chromium`. Resultados, e o que foi testado por emulação ou em aparelho físico, em [docs/testes.md](docs/testes.md). Última execução completa: 03/12/2026, com 48 testes na API (cobertura de 96,3% das linhas), 28 no front-end, 0 violações de acessibilidade e a API validada também sobre PostgreSQL 16.

## Documentação

Índice completo em [docs/README.md](docs/README.md): arquitetura, modelo de dados, testes, IHC, análise de algoritmos, paradigmas, Business Model Canvas, identidade visual, personas, mobile/PWA, decisões, licenças das imagens e materiais de pesquisa.

O que falta até a apresentação, com comandos e mensagens prontas: [docs/entrega.md](docs/entrega.md). Documentos de entrega das disciplinas (PDF e DOCX) e slides: [entregas/](entregas/).

## Prazos

- Ponto de controle: 03/12/2026
- Entrega: 05/12/2026, 23h59
- Apresentação: 07/12/2026
