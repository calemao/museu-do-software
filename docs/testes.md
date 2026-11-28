# Testes

Este documento registra o que foi testado, como e com qual resultado. Ele separa três coisas que não devem ser confundidas:

- **testes automatizados**: código que roda sozinho e falha se o comportamento mudar;
- **verificações por emulação**: Playwright com Chromium simulando tamanhos de tela, toque e falta de rede;
- **testes em aparelhos físicos**: celulares e tablets reais.

> **Situação em 28/11/2026:** a instalação do PWA, o uso sem internet e o aviso de nova versão **ainda não foram testados em aparelho físico**. Tudo isso foi verificado por emulação no Chromium. A equipe abriu o museu em celulares pela rede local (`http://`, sem HTTPS), o que permite ver o layout, mas não ativa o service worker; esse acesso não foi registrado com modelo e versão. A seção 6 traz o procedimento e a ficha de registro.

**Cobertura de código:** o projeto tem um perfil JaCoCo (`scripts\verificar.ps1 -Cobertura`), mas a cobertura **ainda não foi medida**, porque o Maven não consegue baixar dependências no ambiente Linux em nuvem usado nesta rodada. Quando for medida no Windows, registre o percentual aqui.

## 1. Resumo

| Conjunto | Ferramenta | Onde rodou | Resultado |
| --- | --- | --- | --- |
| API: unidade e integração | JUnit 5, Mockito, Spring Boot Test, MockMvc | Windows 11 (computador de Christian Amsberg Janner), `scripts/verificar.ps1`, 28/11/2026 às 15h13 | 41 testes, 0 falhas (BUILD SUCCESS). **Atenção:** essa execução é anterior à troca de lista por `HashSet` na busca (commit `a10f02e`) e à inclusão do teste de 404 para sessão inexistente; a suíte precisa ser executada de novo (42 testes esperados) |
| Front-end: unidade | Vitest (builder `@angular/build:unit-test`, jsdom) | Ambiente Linux em nuvem (ver nota abaixo da tabela) | 24 testes em 4 arquivos, 0 falhas |
| Integração ponta a ponta | PowerShell, `scripts/verificar-integracao.ps1` | Windows 11, com API e app rodando | 41 verificações OK |
| Auditoria das páginas | Playwright, `scripts/auditoria-paginas.py` | Windows 11 (imagens reais) e Linux (imagens substituídas) | 71 verbetes × 4 contextos + páginas gerais, 0 falhas |
| Responsividade | Playwright, `scripts/testar-responsividade.py` | Linux, Chromium emulando toque | 7 larguras × 86 páginas, 0 falhas |
| PWA | Playwright, `scripts/testar-pwa.py` | Linux, Chromium | 11 verificações OK; atualização de versão OK com `--atualizacao` |
| Acessibilidade | axe-core 4.14 com Playwright, `scripts/auditar-acessibilidade.py` | Linux, Chromium | 13 telas × 2 aparelhos × 2 temas: 2 regras violadas antes, 0 depois das correções |
| Migrações em PostgreSQL | PGlite (PostgreSQL embutido), `scripts/validar-migracoes-postgres.mjs` | Linux | V1–V5 e repetíveis aplicadas (repetíveis duas vezes), contagens conferidas, restrição de tipo de evento ativa |
| API com o perfil PostgreSQL | Spring Boot + PostgreSQL real | — | **Não realizado** (roteiro em [entrega.md](entrega.md)) |
| Cobertura de código | JaCoCo | — | **Não medida** |
| Aparelhos físicos (PWA) | — | — | **Não realizado** |

Nota: nas linhas marcadas "Linux", a execução ocorreu em um ambiente Linux em nuvem da ferramenta de IA usada no desenvolvimento (Chromium do Playwright), não em computador dos integrantes. Ver [declaracao-uso-ia.md](declaracao-uso-ia.md).

## 2. API (JUnit 5)

Comando: `powershell -ExecutionPolicy Bypass -File .\scripts\verificar.ps1` (roda `mvn test`; instala o Maven em `C:\Dev\tools` se faltar). Os testes de integração sobem a aplicação com um H2 em memória e aplicam todas as migrações do Flyway, então também conferem o SQL gerado a partir da planilha.

| Classe | Tipo | Testes | O que garante |
| --- | --- | --- | --- |
| `servico/InteracaoServiceTest` | Unidade (Mockito) | 2 | Data e hora da interação vêm do relógio; sessão inexistente é recusada e nada é gravado |
| `servico/TextoTest` | Unidade | 3 | Busca ignora acentos e maiúsculas; marcações internas do texto não entram na busca |
| `controlador/ApiIntegracaoTest` | Integração (MockMvc) | 8 | Rotas respondem 200, 201, 400 e 404 nos casos certos (inclusive interação com sessão inexistente, via HTTP); busca exige ao menos dois caracteres |
| `controlador/ConteudoSeedTest` | Integração | 5 | Os cinco períodos e os eventos da planilha estão no banco, com fontes, personagens, tecnologias e relações |
| `controlador/CronologiaTest` | Integração | 9 | Todas as listas seguem a ordem cronológica; cada ano cai na faixa do seu período; anterior e próximo seguem a linha do tempo |
| `controlador/VerbetesAmpliadosTest` | Integração | 12 | Todo verbete tem texto ampliado, fontes e imagem ou interativo; links, imagens e interativos apontam para algo que existe; datas corrigidas |
| `controlador/DocumentacaoTest` | Integração | 3 | Swagger UI e a descrição OpenAPI respondem |
| **Total** | | **42** | |

A execução de 28/11/2026 (15h13) teve 41 testes. O 42º, `retorna404ParaInteracaoDeSessaoInexistente`, foi escrito depois e **ainda não foi executado**: ele confirma pela rota HTTP o que o teste de unidade do serviço só mostra pela exceção. Até a próxima execução no Windows, não há resultado para ele.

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

## 3. Front-end (Vitest)

Comando: `cd app; npx ng test --watch=false`.

| Arquivo | Testes | O que garante |
| --- | --- | --- |
| `core/rotulos.spec.ts` | 4 | Ordem cronológica numérica, desempate estável, lista original intacta, datas aproximadas e intervalos |
| `core/pwa.spec.ts` | 5 | Eventos de conexão; o convite de instalação só abre quando o visitante pede; detecção de app instalado; mensagem honesta sem internet |
| `shared/texto-rico.parser.spec.ts` | 5 | O parser do texto ampliado reconhece seções, listas, destaques, marcos, imagens, código, links e interativos |
| `shared/interativos.spec.ts` | 10 | Cada interativo monta e responde: camadas GNU/Linux, JVM, Pix, LLM, dígitos do CPF, recursão, atenção e diagramas |
| **Total** | **24** | |

Resultado em 28/11/2026: 24 aprovados, 0 falhas. `ng build` de produção sem avisos (orçamentos de tamanho respeitados).

## 4. Verificações automatizadas com Playwright

Os três scripts abaixo usam Python 3 e Playwright (`pip install playwright` e `python -m playwright install chromium`).

### 4.1 Auditoria das páginas (`scripts/auditoria-paginas.py`)

Abre os 71 verbetes em quatro contextos (computador e celular, tema claro e escuro) e as páginas gerais. Confere erros no console, imagens quebradas, links internos, rolagem horizontal e se a API respondeu. O resultado alimenta `docs/auditoria-verbetes.md` (via `scripts/gerar_auditoria.py`).

- Windows 11, com imagens reais da internet: 0 falhas (rodada anterior, executada no Windows de Christian Amsberg Janner).
- Linux, contra o build de produção com service worker (`http://localhost:4300`), com as imagens externas trocadas por uma imagem local (`--stub-imagens`): 0 falhas em 28/11/2026.

### 4.2 Responsividade (`scripts/testar-responsividade.py`)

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

### 4.3 PWA (`scripts/testar-pwa.py`)

Roda contra o build de produção servido por `scripts/servir-pwa.py`. Confere:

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

Resultado em 28/11/2026: todos OK, no Chromium (emulação de rede desligada pelo próprio Playwright).

### 4.4 Acessibilidade (`scripts/auditar-acessibilidade.py`)

Roda o axe-core com as regras WCAG 2.0, 2.1 e 2.2 (níveis A e AA) em 13 telas, no computador e no celular, nos temas claro e escuro, e percorre cada tela com a tecla Tab conferindo se o foco fica visível. Resultado e correções em [ihc.md](ihc.md), seção 6. Requer `npm i axe-core` e o caminho do `axe.min.js` como argumento.

### 4.5 Migrações em PostgreSQL (`scripts/validar-migracoes-postgres.mjs`)

Aplica todas as migrações do Flyway num PostgreSQL embutido (PGlite 0.6.1, que executa o PostgreSQL compilado para WebAssembly), reaplica as repetíveis e confere as contagens: 5 períodos, 71 eventos com texto, 84 imagens, nenhuma provisória. Também confere que a restrição `CHECK` de `tipo_evento` aceita um valor válido e recusa um inválido. Isso valida o SQL no PostgreSQL, mas **não** substitui subir a API com `--spring.profiles.active=postgres`, que testa o mapeamento do JPA e a conexão.

### 4.6 Experimento de desempenho

O experimento de ordenação do relatório de Análise e Projeto de Algoritmos está em `entregas/analise-algoritmos/experimento/` (código, dados medidos e gráfico). Não é um teste do sistema.

### 4.7 Compatibilidade com Windows

Os scripts Python e Node usam caminhos com `pathlib`/`path` e gravam arquivos com quebra de linha LF, e funcionam no Windows com Python 3 e Node instalados. Os resultados das seções 3 e 4 foram obtidos em um ambiente Linux em nuvem da ferramenta de IA usada no desenvolvimento, não em computador dos integrantes ([declaracao-uso-ia.md](declaracao-uso-ia.md)); a sequência para repeti-los no Windows está em [entrega.md](entrega.md).

## 5. Verificações manuais

| Verificação | Como | Resultado |
| --- | --- | --- |
| Aparência no celular (390 px) nos temas claro e escuro, menu em folha inferior, sumário recolhível | Capturas de tela do Chromium emulado | Aprovado |
| Celular estreito (320 px) | Capturas de tela emuladas | Aprovado |
| Tablet (768 px): menu suspenso com véu | Capturas de tela emuladas | Aprovado |
| Desktop (1440 px): layout inalterado em relação à versão anterior | Capturas de tela | Aprovado |
| Swagger UI escuro e claro | Navegador no Windows | Aprovado (rodadas anteriores) |

## 6. Pendente: teste em aparelhos físicos

Validar no navegador do computador **não** conta como validação no celular. O procedimento completo, com comandos, está em [entrega.md](entrega.md), seção "Teste do PWA no celular", e em [mobile-pwa.md](mobile-pwa.md), seção 4. Resumo:

1. Gerar o build de produção e subir a API e `scripts/servir-pwa.py`.
2. Abrir um túnel HTTPS temporário até a porta 4300 (só com autorização do dono do computador; o túnel expõe o museu na internet enquanto estiver aberto).
3. Abrir o endereço `https://` do túnel no celular e navegar por três verbetes.
4. Instalar: Android (menu Mais → "Instalar o aplicativo") ou iPhone (Safari → Compartilhar → "Adicionar à Tela de Início").
5. Ligar o modo avião, abrir o app pelo ícone, reabrir os três verbetes (devem abrir) e um quarto nunca visitado (deve mostrar a mensagem de sem conexão).
6. Desligar o modo avião (deve aparecer "Conexão restabelecida").
7. Para o aviso de nova versão: no computador, rodar `python scripts\testar-pwa.py http://localhost:4300 --atualizacao` (gera uma versão de teste), reabrir o app no celular e conferir o aviso "Há uma versão nova do museu"; depois rodar `cd app; npx ng build` para voltar à versão normal.
8. Preencher a ficha abaixo, um bloco por aparelho.

### Ficha de registro

Campos marcados com *(preencher)* dependem do teste real. Não preencha com dados presumidos.

| Campo | Aparelho 1 | Aparelho 2 |
| --- | --- | --- |
| Data e hora | *(preencher)* | *(preencher)* |
| Modelo do aparelho | *(preencher)* | *(preencher)* |
| Sistema operacional e versão | *(preencher)* | *(preencher)* |
| Navegador e versão | *(preencher)* | *(preencher)* |
| Tipo de conexão (Wi-Fi, 4G, 5G) | *(preencher)* | *(preencher)* |
| Endereço usado (túnel HTTPS ou outro) | *(preencher)* | *(preencher)* |
| Instalação: convite apareceu? instalou? abre em tela cheia pelo ícone? | *(preencher)* | *(preencher)* |
| Sem internet: verbetes visitados abriram? | *(preencher)* | *(preencher)* |
| Sem internet: página não visitada mostrou a mensagem certa? | *(preencher)* | *(preencher)* |
| Aviso de conexão restabelecida apareceu? | *(preencher)* | *(preencher)* |
| Aviso de nova versão apareceu e o botão Atualizar funcionou? | *(preencher)* | *(preencher)* |
| Toque: barra inferior, menu Mais, sumário, galerias e interativos sem erro de toque? | *(preencher)* | *(preencher)* |
| Legibilidade na tela pequena e com fonte grande do sistema | *(preencher)* | *(preencher)* |
| Resultado geral e observações | *(preencher)* | *(preencher)* |
