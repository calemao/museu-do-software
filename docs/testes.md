# Testes

Este documento registra o que foi testado, como e com qual resultado. Ele separa três coisas que não devem ser confundidas:

- **testes automatizados**: código que roda sozinho e falha se o comportamento mudar;
- **verificações por emulação**: Playwright com Chromium simulando tamanhos de tela, toque e falta de rede;
- **testes em aparelhos físicos**: celulares e tablets reais.

> **Situação em 05/12/2026:** as verificações principais foram repetidas no Windows 11, num computador da equipe, depois da reorganização do repositório: API, PWA, responsividade e acessibilidade passaram sem falhas (seção 1.1).
>
> **Situação em 03/12/2026:** a suíte da API (48 testes) e a do front-end (28 testes) passam, a cobertura da API foi medida e a API foi executada de verdade sobre PostgreSQL 16. A instalação do PWA, o uso sem internet e o aviso de nova versão **ainda não foram testados em aparelho físico**; o procedimento está em [mobile-pwa.md](mobile-pwa.md), seção 4. Não houve teste com usuários nem com leitor de tela.

## 1. Resumo

| Conjunto | Ferramenta | Onde e quando rodou | Resultado |
| --- | --- | --- | --- |
| API: unidade e integração | JUnit 5, Mockito, Spring Boot Test, MockMvc | Ambiente Linux em nuvem (nota 1), 03/12/2026 | **48 testes, 0 falhas** (BUILD SUCCESS) |
| Cobertura da API | JaCoCo 0.8.14 | Idem, mesma execução | Linhas 96,3% (360/374); desvios 88,3% (53/60); detalhes na seção 2.2 |
| API sobre PostgreSQL real | Spring Boot com o perfil `postgres` + PostgreSQL 16.15 | Idem, banco descartável | Migrações aplicadas pelo Flyway; 213 rotas GET e 11 POST com respostas idênticas às do H2 (seção 4.5) |
| Front-end: unidade | Vitest (builder `@angular/build:unit-test`, jsdom) | Idem | **28 testes em 5 arquivos, 0 falhas** |
| Integração ponta a ponta | PowerShell, `scripts/verificar-integracao.ps1` | Windows 11, com API e app rodando, 28/11/2026 | 41 verificações OK |
| Auditoria das páginas | Playwright (script retirado em 05/12/2026; ver seção 4.1) | Windows 11 (imagens reais) e Linux (imagens substituídas), 28/11/2026 | 71 verbetes × 4 contextos + páginas gerais, 0 falhas |
| Responsividade | Playwright, `scripts/testar-responsividade.mjs` | Linux, Chromium emulando toque, 03/12/2026 | 7 larguras × 86 páginas, 0 falhas |
| PWA | Playwright, `scripts/testar-pwa.mjs` | Linux, Chromium, 03/12/2026 | 11 verificações OK |
| Acessibilidade (axe-core) | axe-core 4.14.1 com Playwright, `scripts/auditar-acessibilidade.mjs` | Linux, Chromium, 03/12/2026 | 13 telas × 2 aparelhos × 2 temas: 0 regras violadas |
| Acessibilidade (revisão complementar) | Playwright, `scripts/revisar-acessibilidade.mjs` | Linux, Chromium, 03/12/2026 | 13 telas × 2 aparelhos: 3 problemas encontrados e corrigidos; depois, 0 (seção 4.4) |
| Migrações em PostgreSQL embutido | PGlite, `scripts/validar-migracoes-postgres.mjs` | Linux, 28/11/2026 | V1–V5 e repetíveis aplicadas, contagens conferidas |
| Leitor de tela (NVDA, TalkBack, VoiceOver) | — | — | **Não realizado** (roteiro em [pesquisa/leitor-de-tela.md](pesquisa/leitor-de-tela.md)) |
| Teste com usuários | — | — | **Não realizado** (roteiro em [pesquisa/teste-usabilidade.md](pesquisa/teste-usabilidade.md)) |
| Aparelhos físicos (PWA) | — | — | **Não realizado** |

**Nota 1.** "Linux" e "ambiente Linux em nuvem" indicam o ambiente da ferramenta de inteligência artificial usada no desenvolvimento (Intel Xeon de 2 núcleos, OpenJDK 21.0.13, Maven 3.9.11, Node 22), e não um computador dos integrantes. Nesse ambiente o Maven Central é bloqueado; os testes da API rodaram em modo offline, com as dependências copiadas do cache Maven do computador de Christian Amsberg Janner. O JaCoCo não estava nesse cache, então foi usado o agente oficial da versão 0.8.14 (pacote de lançamento publicado pelo projeto JaCoCo no GitHub) diretamente no `argLine` do Surefire, em vez do perfil `cobertura` do `pom.xml`. O resultado é o mesmo instrumento; no Windows, `scripts\verificar.ps1 -Cobertura` usa o perfil e baixa o plugin normalmente.

**Nota 2.** A execução de 28/11/2026 no Windows (41 testes) foi substituída pela de 03/12/2026. Ela era anterior à troca de lista por `HashSet` na busca, ao teste de 404 por HTTP e aos testes novos desta rodada.

### 1.1 Execução no Windows (05/12/2026)

Depois da reorganização do repositório (scripts de verificação reescritos de Python para Node.js, seção 4), as verificações principais foram executadas no computador de Christian Amsberg Janner, em 05/12/2026, para confirmar que o projeto continua funcionando fora do ambiente em nuvem e que os scripts novos dão o mesmo resultado dos anteriores.

**Ambiente**

| Item | Versão ou configuração |
| --- | --- |
| Sistema | Windows 11, PowerShell 5.1 |
| Java e Maven | OpenJDK 21 (Temurin), Maven 3.9.11 |
| Node.js | 24.16.0 |
| Navegador dos testes | Chrome for Testing 153 (Playwright 1.63, Chromium sem interface) |
| API | `mvn spring-boot:run`, perfil padrão (H2 em arquivo, `api/data`), porta 8080 |
| Front-end | Build de produção (`npx ng build`) servido por `node scripts/servir-pwa.mjs` na porta 4300, com `/api` encaminhado para a 8080 |

**Resultados**

| Verificação | Comando | Resultado |
| --- | --- | --- |
| API: unidade e integração | `scripts\verificar.ps1` | **48 testes, 0 falhas** (BUILD SUCCESS) |
| Build de produção do front-end | `npx ng build` | Concluído sem erros |
| PWA | `node scripts\testar-pwa.mjs` | **10 de 10 verificações OK**: critérios de instalação do Chrome, manifesto, ícones de 192 e 512 px (inclusive mascaráveis), ícone do iOS, página controlada pelo service worker, página já visitada abrindo sem internet, aviso de falta de conexão, explicação para página nunca visitada, interface abrindo offline em qualquer rota e aviso de conexão restabelecida |
| Responsividade | `node scripts\testar-responsividade.mjs http://localhost:4300` | **0 falhas** em 86 páginas nas 7 larguras (320, 375, 390, 430, 768, 1024 e 1440 px): sem rolagem horizontal, alvos de toque de pelo menos 44 px e barra inferior no celular |
| Acessibilidade (axe-core) | `node scripts\auditar-acessibilidade.mjs http://localhost:4300` | **0 regras violadas** (WCAG 2.0, 2.1 e 2.2, níveis A e AA) em 13 telas, no computador e no celular, nos temas claro e escuro; foco visível em todas as páginas |

**Não repetido nesta execução:** cobertura (JaCoCo), testes do front-end (Vitest), revisão complementar de acessibilidade, simulação de nova versão (`testar-pwa.mjs --atualizacao`), API sobre PostgreSQL e integração com `verificar-integracao.ps1`. Os resultados dessas verificações continuam sendo os de 03/12/2026, no ambiente em nuvem (tabela acima). Todas as verificações do Playwright são por emulação no Chromium; o teste em aparelhos físicos continua pendente (seção 6).

## 2. API (JUnit 5)

Comando no Windows: `powershell -ExecutionPolicy Bypass -File .\scripts\verificar.ps1` (roda `mvn test`; com `-Cobertura`, mede a cobertura). Os testes de integração sobem a aplicação com um H2 em memória e aplicam todas as migrações do Flyway, então também conferem o SQL gerado a partir da planilha.

| Classe | Tipo | Testes | O que garante |
| --- | --- | --- | --- |
| `servico/InteracaoServiceTest` | Unidade (Mockito) | 2 | Data e hora da interação vêm do relógio; sessão inexistente é recusada e nada é gravado |
| `servico/TextoTest` | Unidade | 3 | Busca ignora acentos e maiúsculas; marcações internas do texto não entram na busca |
| `controlador/ApiIntegracaoTest` | Integração (MockMvc) | 8 | Rotas respondem 200, 201, 400 e 404 nos casos certos (inclusive interação com sessão inexistente, via HTTP); busca exige ao menos dois caracteres |
| `controlador/BuscaFiltrosEInteracoesTest` | Integração | 6 | Filtros por Brasil e por eixo devolvem só o que pedem e somam o total; busca por relevância sem repetição e com título ou resumo antes do texto ampliado; interação gravada no banco com tipo, tela, alvo e horário do servidor; corpo inválido vira 400; fontes, personagens e tecnologias em ordem alfabética fixa |
| `controlador/ConteudoSeedTest` | Integração | 5 | Os cinco períodos e os eventos da planilha estão no banco, com fontes, personagens, tecnologias e relações |
| `controlador/CronologiaTest` | Integração | 9 | Todas as listas seguem a ordem cronológica; cada ano cai na faixa do seu período; anterior e próximo seguem a linha do tempo |
| `controlador/VerbetesAmpliadosTest` | Integração | 12 | Todo verbete tem texto ampliado, fontes e imagem ou interativo; links, imagens e interativos apontam para algo que existe; datas corrigidas |
| `controlador/DocumentacaoTest` | Integração | 3 | Swagger UI e a descrição OpenAPI respondem |
| **Total** | | **48** | |

### 2.1 Os dois testes de unidade pedidos em Teste de Software

O PDF pede dois testes de unidade. Os escolhidos estão em `InteracaoServiceTest`, porque cobrem a regra central do requisito de Construção de Software II: gravar cada interação com data e hora, tipo, tela e sessão.

O serviço recebe um `Clock` pelo construtor em vez de chamar `LocalDateTime.now()` direto. No teste, o relógio é fixo, então a data gravada é previsível. Os repositórios são substituídos por mocks do Mockito, e nenhum banco é usado.

```java
@BeforeEach
void preparar() {
    Clock relogioFixo = Clock.fixed(Instant.parse("2026-12-01T15:00:00Z"), ZoneId.of("UTC"));
    servico = new InteracaoService(sessoes, interacoes, relogioFixo);
}
```

**Teste 1: `registraInteracaoComDataEHoraDoRelogio`**

```java
@Test
void registraInteracaoComDataEHoraDoRelogio() {
    // Arrange: a sessão existe e o repositório devolve o que recebeu
    when(sessoes.existsById("sessao-1")).thenReturn(true);
    when(interacoes.save(any(Interacao.class))).thenAnswer(chamada -> chamada.getArgument(0));

    // Act
    InteracaoResponse resposta = servico.registrar(new InteracaoRequest(
            "sessao-1", TipoEvento.ABRIR_PERIODO, "periodo", AlvoTipo.PERIODO, "internet"));

    // Assert: captura o objeto salvo e confere a data do relógio fixo
    ArgumentCaptor<Interacao> capturado = ArgumentCaptor.forClass(Interacao.class);
    verify(interacoes).save(capturado.capture());
    assertEquals(LocalDateTime.of(2026, 12, 1, 15, 0), capturado.getValue().getOcorridoEm());
    assertEquals(TipoEvento.ABRIR_PERIODO, resposta.tipoEvento());
    assertEquals("internet", resposta.alvoId());
}
```

- **Objetivo:** garantir que a interação é gravada com a data e a hora do relógio da aplicação e que os campos do pedido chegam à resposta.
- **Técnica:** padrão Arrange-Act-Assert; `ArgumentCaptor` para inspecionar o objeto passado ao repositório.
- **Se falhar:** a data passou a vir de outro lugar (por exemplo, do cliente) ou algum campo deixou de ser copiado.

**Teste 2: `rejeitaInteracaoDeSessaoInexistente`**

```java
@Test
void rejeitaInteracaoDeSessaoInexistente() {
    when(sessoes.existsById("fantasma")).thenReturn(false);

    assertThrows(RecursoNaoEncontradoException.class, () -> servico.registrar(new InteracaoRequest(
            "fantasma", TipoEvento.ABRIR_TELA, "inicio", null, null)));

    verify(interacoes, never()).save(any(Interacao.class));
}
```

- **Objetivo:** garantir que uma interação de uma sessão que não existe é recusada (a API responde 404) e que nada é gravado.
- **Técnica:** `assertThrows` para o caso de erro; `verify(..., never())` para provar que o repositório não foi chamado.
- **Se falhar:** o banco passaria a aceitar interações órfãs, e as estatísticas da apresentação ficariam erradas.

Um terceiro exemplo, sem mocks, é `TextoTest`: funções puras de normalização de texto testadas só com entradas e saídas.

### 2.2 Cobertura (JaCoCo)

Medida em 03/12/2026 sobre as 48 classes do código principal da API (`api/src/main/java`), com os 48 testes. O relatório HTML fica em `api/target/site/jacoco/index.html` (pasta ignorada pelo Git); o resumo por classe está em [evidencias/cobertura-api-2026-12-03.csv](evidencias/cobertura-api-2026-12-03.csv).

| Medida | Cobertos / total | Percentual |
| --- | --- | --- |
| Instruções | 2.182 / 2.235 | 97,6% |
| Linhas | 360 / 374 | 96,3% |
| Desvios (`if`, operadores lógicos) | 53 / 60 | 88,3% |
| Métodos | 206 / 219 | 94,1% |

| Pacote | Linhas | Desvios |
| --- | --- | --- |
| `controlador` | 100% (37/37) | 100% (2/2) |
| `servico` | 99,1% (115/116) | 90% (45/50) |
| `dto` | 100% (71/71) | 75% (6/8) |
| `config` | 100% (7/7) | — |
| `dominio` | 92,1% (129/140) | — |
| raiz (`MuseuApiApplication`) | 33,3% (1/3) | — |

Com a suíte anterior (42 testes), a mesma medição dava 95,8% das linhas e 80,0% dos desvios. Os 6 testes novos (classe `BuscaFiltrosEInteracoesTest`) cobriram desvios que nenhum teste exercitava: o filtro por eixo, o filtro por Brasil com `false`, e o corpo de requisição ilegível.

**Como ler esse número.** A cobertura é alta porque os testes de integração sobem a aplicação inteira e passam por quase todo o código. Cobertura mostra o que foi **executado**, não o que foi **verificado**: um teste que só confere o código HTTP também "cobre" as linhas. Por isso a suíte foi revisada (seção 2.3) e os testes novos foram conferidos com mutações manuais: cada regra foi quebrada de propósito, o teste correspondente falhou, e o código foi restaurado.

**O que continua sem teste:**

- `MuseuApiApplication.main` e os construtores vazios exigidos pelo JPA nas entidades (`dominio`): sem regra a testar.
- `CatalogoService.buscar(String)`: sobrecarga sem uso no código; a busca usada pela API é a que recebe a ordem.
- Dois desvios de `Cronologia` (datas sem mês ou dia em ambos os lados da comparação) e o caso de exposição sem verbetes em `ExposicaoResumoDto`, que não existe no acervo atual.
- O caso de `POST /api/sessoes` sem corpo (o app sempre envia o tipo de aparelho).
- Concorrência (muitas interações simultâneas) e desempenho da API: não testados.

### 2.3 Revisão da suíte (03/12/2026)

| Achado | Onde | O que foi feito |
| --- | --- | --- |
| Filtro `?brasil=true` era testado só pelo código 200, sem conferir o conteúdo; filtro por eixo não tinha teste | `ApiIntegracaoTest` | Teste novo confere que cada item atende ao filtro e que as partes somam o total |
| A troca de lista por `HashSet` na busca não tinha teste que pegasse repetição ou quebra da ordem por relevância | `CronologiaTest` conferia só o primeiro item | Teste novo confere ausência de repetição e o agrupamento em três termos; uma mutação que removia o `HashSet` fez o teste falhar |
| Nenhum teste conferia a linha gravada no banco | Integração | Teste novo lê a tabela `interacao` e confere tipo, tela, alvo e que o horário vem do servidor, mesmo se o cliente mandar outro |
| `HttpMessageNotReadableException` (tipo de evento inexistente, JSON quebrado) sem teste | `ApiExceptionHandler` | Teste novo confere 400 e a mensagem |
| **Defeito real:** a ordem das fontes, dos personagens e das tecnologias de um verbete dependia do banco | Tabelas de ligação sem coluna de ordem | Achado ao comparar H2 e PostgreSQL (seção 4.5). A ordem passou a ser alfabética em português, feita em Java (classe `dto/Ordem`), para não depender da collation do banco; teste de regressão novo |
| **Front-end:** o serviço que cria a sessão e envia as interações não tinha nenhum teste | `core/interacao.service.ts` | 4 testes novos (seção 3) |

## 3. Front-end (Vitest)

Comando: `cd app; npx ng test --watch=false`.

| Arquivo | Testes | O que garante |
| --- | --- | --- |
| `core/interacao.spec.ts` | 4 | Uma única sessão mesmo com cliques simultâneos; tipo, tela, alvo e sessão enviados à API; sessão guardada na aba é reaproveitada; API fora do ar não quebra a navegação e a sessão é tentada de novo; limites de 60 e 120 caracteres |
| `core/rotulos.spec.ts` | 4 | Ordem cronológica numérica, desempate estável, lista original intacta, datas aproximadas e intervalos |
| `core/pwa.spec.ts` | 5 | Eventos de conexão; o convite de instalação só abre quando o visitante pede; detecção de app instalado; mensagem honesta sem internet |
| `shared/texto-rico.parser.spec.ts` | 5 | O parser do texto ampliado reconhece seções, listas, destaques, marcos, imagens, código, links e interativos |
| `shared/interativos.spec.ts` | 10 | Cada interativo monta e responde: camadas GNU/Linux, JVM, Pix, LLM, dígitos do CPF, recursão, atenção e diagramas |
| **Total** | **28** | |

Resultado em 03/12/2026: 28 aprovados, 0 falhas. `ng build` de produção sem avisos (orçamentos de tamanho respeitados). Os testes de `interacao.spec.ts` foram conferidos com mutações manuais (sessão criada duas vezes; tela sem corte de tamanho): os dois casos fizeram o teste falhar.

**Sem teste automatizado no front-end:** os componentes de página (linha do tempo com filtros, verbete, busca) e a navegação entre rotas. Eles são exercitados pelas verificações com Playwright da seção 4, que abrem todas as páginas, mas não há asserções sobre o resultado de cada filtro na tela.

## 4. Verificações automatizadas com Playwright

Os scripts abaixo usam Node.js e Playwright (`npm install --prefix scripts` e `npx --prefix scripts playwright install chromium`). Os scripts de verificação foram reescritos de Python para Node.js em 05/12/2026, com a mesma lógica; os resultados datados até 04/12/2026 foram obtidos com as versões em Python, que continuam no histórico do Git.

### 4.1 Auditoria das páginas

Abre os 71 verbetes em quatro contextos (computador e celular, tema claro e escuro) e as páginas gerais. Confere erros no console, imagens quebradas, links internos, rolagem horizontal e se a API respondeu. O resultado alimentou `docs/auditoria-verbetes.md`. Os dois scripts dessa auditoria (`auditoria-paginas.py` e `gerar_auditoria.py`) foram retirados em 05/12/2026: a responsividade e a acessibilidade de todas as páginas continuam cobertas pelas seções 4.2 e 4.4, e o inventário fica como registro.

- Windows 11, com imagens reais da internet: 0 falhas (rodada anterior, executada no Windows de Christian Amsberg Janner).
- Linux, contra o build de produção com service worker (`http://localhost:4300`), com as imagens externas trocadas por uma imagem local (`--stub-imagens`): 0 falhas em 28/11/2026. Não foi repetida em 03/12/2026.

### 4.2 Responsividade (`scripts/testar-responsividade.mjs`)

Abre 86 páginas (todas as rotas e os 71 verbetes) em sete larguras: 320, 375, 390 e 430 px (celulares), 768 px (tablet), 1024 px (notebook) e 1440 px (desktop). Em cada uma, mede:

- rolagem horizontal involuntária (`scrollWidth` maior que a largura da janela);
- alvos de toque menores que 44 × 44 px, nas larguras até 1024 px, com toque emulado (critério WCAG 2.5.5);
- nos celulares, presença da barra de navegação inferior e cabeçalho em uma linha só.

As imagens externas são trocadas por uma imagem gerada de 1600 × 900 px, para que as figuras ocupem o espaço que ocupariam com a foto real. O service worker é bloqueado nesse teste, porque as requisições feitas por ele escapariam da troca de imagens.

| Largura | Antes das correções | Depois |
| --- | --- | --- |
| 320–430 px | Sem rolagem horizontal; alvos pequenos no sumário lateral, nas fichas, no botão de alternar, nos botões da máquina de Turing, nas abas dos diagramas e nas palavras do interativo de atenção | 0 falhas |
| 768 e 1024 px | Mesmos alvos pequenos | 0 falhas |
| 1440 px | — (sem toque) | 0 falhas |

Em 03/12/2026, as repetições tiveram falhas intermitentes nos botões "Ampliar imagem", sempre em larguras e verbetes diferentes. A causa estava no script, não no app: as figuras do texto ampliado entram na página depois do título, e o script trocava as imagens para carregamento imediato antes de elas existirem; a figura que chegava depois ficava com 2 px de altura até a imagem carregar. Medidos de novo depois do carregamento, em todos os 71 verbetes, nenhum botão ficou abaixo de 44 px. O script passou a esperar a rede ficar ociosa, a reaplicar o carregamento imediato a cada verificação, a esperar a decodificação (`img.decode()`) e a confirmar até três vezes.

### 4.3 PWA (`scripts/testar-pwa.mjs`)

Roda contra o build de produção servido por `scripts/servir-pwa.mjs`. Confere:

1. critérios de instalação do Chrome (`Page.getInstallabilityErrors` sem erros);
2. manifesto com nome curto e modo `standalone`;
3. ícones de 192 e 512 px, inclusive máscaráveis;
4. ícone da Tela de Início do iOS (`apple-touch-icon`);
5. página controlada pelo service worker;
6. página já visitada abre sem internet;
7. aviso discreto de falta de conexão;
8. página nunca visitada explica o motivo, sem prometer conteúdo;
9. a interface (shell) abre sem internet em qualquer rota;
10. aviso de conexão restabelecida;
11. com `--atualizacao`: uma nova versão publicada faz aparecer o aviso "Há uma versão nova do museu", e o botão Atualizar carrega a versão nova.

Resultado em 28/11/2026 e de novo em 03/12/2026: todos OK, no Chromium (rede desligada pelo próprio Playwright).

### 4.4 Acessibilidade

**axe-core** (`scripts/auditar-acessibilidade.mjs`): regras WCAG 2.0, 2.1 e 2.2, níveis A e AA, em 13 telas, no computador e no celular, nos temas claro e escuro, e percurso com Tab conferindo o foco visível. Em 28/11/2026, 2 regras violadas foram corrigidas ([ihc.md](ihc.md), seção 6). Em 03/12/2026: 0 regras violadas e foco visível em todas as telas.

**Revisão complementar** (`scripts/revisar-acessibilidade.mjs`, criado em 03/12/2026), no que o axe não cobre ou deixa "para revisar":

| Verificação | Resultado antes | Correção | Resultado depois |
| --- | --- | --- | --- |
| Idioma `pt-BR`, um único `h1` por tela, marcos `header`, `nav`, `main` e `footer` | OK em 26 combinações (13 telas × 2 aparelhos) | — | OK |
| Níveis de título sem saltos | `/tecnologias` e `/exposicoes` passavam de `h1` para `h3` | Título de seção `h2` só para leitores de tela ("Lista de tecnologias", "Lista de percursos") | OK |
| Link "Pular para o conteúdo": primeiro Tab e foco no conteúdo principal | OK | — | OK |
| Percurso completo com Tab: sem armadilha, sem foco em elemento invisível, com destaque visível | OK (de 4 a 64 paradas por tela) | — | OK |
| Alvos de toque de pelo menos 24 × 24 px no celular (WCAG 2.2, critério 2.5.8), com as exceções do critério (link dentro de frase, espaçamento, rótulo do checkbox, cartão clicável inteiro) | OK | — | OK; o teste de responsividade continua exigindo 44 px nos controles |
| Contraste que o axe marca como "incompleto" (sobre pseudo-elementos e camadas) | Tema claro: o item selecionado da faixa de períodos da página inicial tinha 4,19:1 e 4,23:1 (mínimo AA: 4,5:1) | Textos pequenos escurecidos só nesse estado | 4,8:1 ou mais; nenhum caso abaixo de 4,5:1 |
| Brilho do cartão ao passar o mouse (gradiente sob o texto) | Calculado pelas cores dos tokens | — | Pior ponto: 5,0:1 nos dois temas |
| Barra inferior do celular (camada translúcida) | Calculado pelas cores reais compostas | — | 8,1:1 no escuro e 5,1:1 no claro |
| Nome acessível dos links de período na página inicial | No celular eram anunciados só pelo ano ("1950") | O nome do período fica fora da tela, mas dentro do link | "1950 Fundação" |

Os itens restantes que o axe deixa como "incompletos" (cerca de 1.200) são, na maior parte, setas e ícones decorativos com `aria-hidden` (626) e textos sobre os pseudo-elementos dos cartões, que foram conferidos pelos cálculos acima.

**Árvore de acessibilidade do Chromium** (o que o navegador entrega a um leitor de tela) foi gerada para a página inicial, a linha do tempo e o verbete do Unix: nomes e papéis de links, botões, regiões e títulos conferidos. Isso **não** é teste com leitor de tela: ninguém ouviu a fala. Nenhum leitor de tela estava disponível no ambiente em nuvem. O roteiro para NVDA, TalkBack e VoiceOver está em [pesquisa/leitor-de-tela.md](pesquisa/leitor-de-tela.md).

### 4.5 PostgreSQL

Duas validações diferentes, que não devem ser confundidas:

| Validação | O que prova | Situação |
| --- | --- | --- |
| **Migrações** num PostgreSQL embutido (PGlite 0.6.1, `scripts/validar-migracoes-postgres.mjs`) | O SQL das migrações V1–V5 e das repetíveis roda no PostgreSQL; contagens e a restrição `CHECK` de `tipo_evento` conferem | Feita em 28/11/2026 |
| **API executada** com `--spring.profiles.active=postgres` contra um PostgreSQL de verdade | Conexão, Flyway, mapeamento do JPA (`ddl-auto: validate`), consultas, gravação e as respostas da API | **Feita em 03/12/2026** |

Como foi feita a segunda: no ambiente Linux em nuvem (nota 1), foi criado um PostgreSQL 16.15 **descartável**, em pasta temporária, ouvindo só em `localhost`, com um banco vazio (`museu_teste`) e um usuário próprio. Nenhum dado real foi usado. A API subiu com o perfil `postgres` e as variáveis `MUSEU_DB_URL`, `MUSEU_DB_USER` e `MUSEU_DB_PASSWORD`; ao mesmo tempo, uma segunda instância subiu com H2 em memória. O script `scripts/comparar-h2-postgres.mjs` chamou as duas e comparou as respostas:

- 213 rotas GET: todas as listas, todos os 71 verbetes, personagens, tecnologias e percursos, os eventos de cada período e de cada eixo, os filtros e 7 termos de busca nas duas ordens, além das respostas 400 e 404;
- 11 POST: criação de sessão, 5 interações de tipos diferentes e 5 erros (sessão inexistente, campo obrigatório ausente, tipo inexistente, tela longa demais e JSON quebrado);
- estatísticas depois das interações.

Resultado: na primeira comparação, as fontes e os personagens de vários verbetes vieram em **ordem diferente** no PostgreSQL. Era um defeito real: a ordem dependia do banco (seção 2.3). Depois da correção, **nenhuma diferença** entre PostgreSQL e H2 ([evidencias/comparacao-h2-postgres-2026-12-03.txt](evidencias/comparacao-h2-postgres-2026-12-03.txt)). Conferido também direto no PostgreSQL: 7 migrações com sucesso no histórico do Flyway, 71 eventos, 439 fontes, 84 imagens, 1 sessão e as 5 interações gravadas com tipo, tela, alvo e horário. A API foi reiniciada sobre o mesmo banco: o Flyway encontrou o esquema atualizado, e as interações continuavam lá.

**Limites:** PostgreSQL 16 no Linux, com collation `C.UTF-8`. Um PostgreSQL instalado no Windows com collation `pt_BR` ordenaria textos de outro jeito, e por isso as listas são ordenadas em Java, sem depender do banco. Os testes JUnit continuam usando H2; a suíte não roda contra PostgreSQL.

Para repetir no Windows com Docker (banco descartável):

```powershell
docker run --rm -d --name museu-pg-teste -e POSTGRES_DB=museu_teste -e POSTGRES_USER=museu -e POSTGRES_PASSWORD=troque-esta-senha -p 127.0.0.1:55432:5432 postgres:16
$env:MUSEU_DB_URL = "jdbc:postgresql://localhost:55432/museu_teste"; $env:MUSEU_DB_USER = "museu"; $env:MUSEU_DB_PASSWORD = "troque-esta-senha"
cd api; mvn spring-boot:run "-Dspring-boot.run.arguments=--spring.profiles.active=postgres --server.port=18080"
# em outro terminal, a API com H2 em memoria na porta 18081, e depois:
node scripts\comparar-h2-postgres.mjs http://localhost:18080 http://localhost:18081
docker stop museu-pg-teste   # o --rm apaga o container e os dados
```

### 4.6 Experimento de desempenho

O experimento de ordenação do relatório de Análise e Projeto de Algoritmos está em `entregas/analise-algoritmos/experimento/` (código, dados medidos e gráfico). Não é um teste do sistema.

### 4.7 Compatibilidade com Windows

Os scripts Node usam caminhos com `path` e gravam arquivos com quebra de linha LF, e funcionam no Windows com o Node instalado. Os resultados das seções 3 e 4 foram obtidos, até 03/12/2026, em um ambiente Linux em nuvem da ferramenta de IA usada no desenvolvimento, não em computador dos integrantes ([declaracao-uso-ia.md](declaracao-uso-ia.md)). Em 05/12/2026, a API, a PWA, a responsividade e a acessibilidade foram repetidas no Windows 11 com os scripts em Node.js, com o mesmo resultado (seção 1.1). Os comandos estão no [README](../README.md#testes-e-verificações).

## 5. Verificações manuais

| Verificação | Como | Resultado |
| --- | --- | --- |
| Aparência no celular (390 px) nos temas claro e escuro, menu em folha inferior, sumário recolhível | Capturas de tela do Chromium emulado | Aprovado |
| Celular estreito (320 px) | Capturas de tela emuladas | Aprovado |
| Tablet (768 px): menu suspenso com véu | Capturas de tela emuladas | Aprovado |
| Desktop (1440 px): layout inalterado em relação à versão anterior | Capturas de tela | Aprovado |
| Swagger UI escuro e claro | Navegador no Windows | Aprovado (rodadas anteriores) |

## 6. Pendente: teste em aparelhos físicos

Validar no navegador do computador **não** conta como validação no celular. O procedimento completo está em [mobile-pwa.md](mobile-pwa.md), seção 4: explica o que é o teste, separa o que a emulação já cobriu do que só o aparelho mostra e traz o passo a passo para Android (cabo USB, `adb reverse`, sem certificado) e para iPhone (HTTPS na rede local com mkcert), sem expor o computador à internet. Preencha a ficha abaixo, um bloco por aparelho.

### Ficha de registro

Campos marcados com *(preencher)* dependem do teste real. Não preencha com dados presumidos.

| Campo | Aparelho 1 | Aparelho 2 |
| --- | --- | --- |
| Data e hora | *(preencher)* | *(preencher)* |
| Modelo do aparelho | *(preencher)* | *(preencher)* |
| Sistema operacional e versão | *(preencher)* | *(preencher)* |
| Navegador e versão | *(preencher)* | *(preencher)* |
| Tipo de conexão (Wi-Fi, 4G, 5G) | *(preencher)* | *(preencher)* |
| Caminho usado (USB com `adb reverse`, ou HTTPS local com mkcert) | *(preencher)* | *(preencher)* |
| Instalação: convite apareceu? instalou? abre em tela cheia pelo ícone? | *(preencher)* | *(preencher)* |
| Sem internet: verbetes visitados abriram? | *(preencher)* | *(preencher)* |
| Sem internet: página não visitada mostrou a mensagem certa? | *(preencher)* | *(preencher)* |
| Aviso de conexão restabelecida apareceu? | *(preencher)* | *(preencher)* |
| Aviso de nova versão apareceu e o botão Atualizar funcionou? | *(preencher)* | *(preencher)* |
| Toque: barra inferior, menu Mais, sumário, galerias e interativos sem erro de toque? | *(preencher)* | *(preencher)* |
| Legibilidade na tela pequena e com fonte grande do sistema | *(preencher)* | *(preencher)* |
| Resultado geral e observações | *(preencher)* | *(preencher)* |
