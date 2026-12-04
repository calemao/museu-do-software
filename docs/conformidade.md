# Matriz de conformidade com o enunciado do PI

**Equipe:** Christian Amsberg Janner, Lucca Lopes Araújo e Lucas Valadares. **Professora líder do PI:** Carmen Cecilia Centeno.

**Situação em:** 03/12/2026 (revisão anterior: 28/11/2026).

## Fontes consultadas

| Fonte | O que contém | Situação |
| --- | --- | --- |
| `PI2026-2_ENG6.pdf` (documento do Projeto Integrador, 9 páginas) | Problema, requisitos 3.1 e 3.2, produtos de entrega por disciplina (seção 4), critérios de avaliação (seção 5), cronograma e instruções | Única fonte escrita disponível. As referências abaixo indicam página e item desse PDF |
| Orientações detalhadas de cada disciplina | O PDF manda procurar os professores para receber os detalhes de cada entrega (p. 9, instrução 1) | **Não encontradas** no repositório nem nos arquivos recebidos. Não há resposta escrita de professor registrada |
| Respostas dos professores às mensagens de `entrega.md`, seção 7 | Decisão sobre React Native, "progresso nos desafios" e eixos | React Native: **resolvido** (a professora autorizou o Angular + PWA, registro da equipe em 03/12/2026). Eixos e "progresso nos desafios": **sem resposta registrada** |

Inconsistências do próprio PDF (p. 9, cronograma): o ponto de controle aparece como "26/12/2026 e 03/12/2026", e a apresentação final como "07/12/2025". As instruções da mesma página dizem 05/12/2026 até 23h59 para a entrega e 07/12/2026 para as apresentações. Este documento usa as datas das instruções. A data do primeiro ponto de controle deve ser confirmada com a professora líder.

## Legenda

**Atendido** · **Parcialmente atendido** · **Não atendido** · **Pendente de validação do professor** · **Pendente de teste externo** (depende de execução no Windows, em celular real ou com pessoas) · **Não foi possível verificar**

## 1. Requisitos gerais do museu (seção 3.1)

| Requisito | Fonte original | Evidência | Situação | O que falta |
| --- | --- | --- | --- | --- |
| Organizar por cinco períodos | p. 3, item 3.1.1 | Linha do tempo e páginas `/periodo/...`; teste `ConteudoSeedTest` (5 períodos) e `CronologiaTest` | Atendido | — |
| Informações relacionadas aos quatro eixos | p. 3, item 3.1.2; p. 1 ("Ambas as abordagens deverão contemplar quatro eixos"); p. 3 ("Cada grupo ficará responsável por um dos quatro eixos") | O grupo trata o eixo Software. Verbetes de hardware aparecem só como contexto (5 verbetes na categoria "Contexto de hardware") | Pendente de validação do professor | Confirmar se tratar um eixo atende ao 3.1.2 (mensagem 7.3 de `entrega.md`) |
| Relacionar o internacional ao brasileiro | p. 3, item 3.1.3 | Filtro "Software no Brasil" e destaque brasileiro em 52 dos 71 verbetes | Atendido | — |
| Informações com referências e fontes | p. 3, item 3.1.4 | Fontes em cada verbete; `VerbetesAmpliadosTest` exige fontes; `auditoria-verbetes.md` | Atendido | — |
| Navegação entre períodos, tecnologias e acontecimentos | p. 3, item 3.1.5 | Rotas de período, evento, personagem e tecnologia; anterior e próximo; links entre verbetes; busca | Atendido | — |

## 2. Abordagem 1 — Museu Web Responsivo (seção 3.2)

| Requisito | Fonte original | Evidência | Situação | O que falta |
| --- | --- | --- | --- | --- |
| Página inicial com identificação e acesso às exposições | p. 3, item 3.2.1 | Rota `/` | Atendido | — |
| Linha do tempo interativa | p. 4, item 3.2.2 | Rota `/linha-do-tempo`, com filtros | Atendido | — |
| Organizar por eixo temático e período | p. 4, item 3.2.3 | Filtros por categoria do eixo e por período | Parcialmente atendido | As quatro categorias são subdivisões criadas pela equipe dentro do eixo Software, não os quatro eixos do PDF. Depende da resposta à mensagem 7.3 |
| Espaços expositivos com textos, imagens e multimídia | p. 4, item 3.2.4 | 84 imagens com crédito; interativos (máquina de Turing, JVM, recursão, atenção e outros); percursos em `/exposicoes` | Atendido | Não há vídeo; o PDF não o exige como item obrigatório |
| Informações detalhadas sobre acontecimentos, tecnologias e personagens | p. 4, item 3.2.5 | Páginas de evento, tecnologia e personagem | Atendido | — |
| Destaque brasileiro em cada período | p. 4, item 3.2.6 | Filtro e selo brasileiro por verbete | Atendido | — |
| Interface responsiva | p. 4, item 3.2.7 | `testar-responsividade`: 0 falhas, 86 páginas × 7 larguras (320 a 1440 px), por emulação no Chromium | Pendente de teste externo | Conferir em celular real (`entrega.md`, seção 3) |
| Usabilidade e acessibilidade | p. 4, item 3.2.8 | Heurísticas de Nielsen em `ihc.md`; axe-core com 0 violações (03/12/2026); revisão complementar com 3 problemas corrigidos e 0 restantes (títulos, contraste do item selecionado, nome dos links de período); `testes.md`, seção 4.4 | Parcialmente atendido | Sem teste com usuários e sem leitor de tela (roteiros prontos em `docs/pesquisa/`) |

## 3. Construção de Software II (seção 4.1 e critérios 5.1)

| Requisito | Fonte original | Evidência | Situação | O que falta |
| --- | --- | --- | --- | --- |
| Aplicação em React Native com TypeScript | p. 6, "O que fazer?" | O app é Angular 22 com TypeScript, responsivo e instalável como PWA | **Atendido com autorização da professora** (arquitetura Angular + PWA no lugar de React Native; registro da equipe em 03/12/2026) | Guardar a mensagem da professora com a entrega, se tiver sido por escrito |
| API Spring Boot própria que grava interações | p. 6 | `POST /api/sessoes` e `POST /api/interacoes`; tabela `interacao` | Atendido | — |
| Registrar períodos e eixos acessados e conteúdos abertos | p. 6 | Eventos `ABRIR_PERIODO`, `FILTRAR_EIXO`, `ABRIR_EVENTO`, `ABRIR_PERSONAGEM`, `ABRIR_TECNOLOGIA`, `ABRIR_EXPOSICAO`, `ABRIR_FONTE`, `BUSCAR`, `ABRIR_TELA` | Atendido | — |
| Registrar "respostas e progresso nos desafios" | p. 6 | Não há desafios na Abordagem 1; não há tela de progresso para o visitante | Pendente de validação do professor | Resposta à mensagem 7.2 |
| Data e hora, tipo de evento, tela e sessão | p. 6; p. 7, critério 4 | Data e hora do servidor; `InteracaoServiceTest`; `modelo-de-dados.md` | Atendido | — |
| Link dos repositórios do app e da API | p. 6, "O que entregar?" | Um repositório com `app/` e `api/` (privado) | Pendente de validação do professor | Confirmar se um repositório com as duas pastas basta; dar acesso ao professor (`entrega.md`, seção 5) |
| README com execução, endpoints e modelo de dados | p. 6; p. 8, critério 9 | `README.md`, `docs/arquitetura.md`, `docs/modelo-de-dados.md`, Swagger UI | Atendido | — |
| Validação de entrada e códigos HTTP | p. 7, critério 3 | `ApiIntegracaoTest` e `BuscaFiltrosEInteracoesTest` (200, 201, 400, 404, corpo ilegível) | Atendido (48 testes, 0 falhas em 03/12/2026) | — |
| Estrutura de código | p. 7, critério 5 | `app/src/app/core`, `pages`, `shared`; `api/.../controlador`, `servico`, `repositorio`, `dominio`, `dto` | Atendido | — |
| Hooks `useState`/`useEffect` com carregamento e erro | p. 7, critério 6 | Equivalentes em Angular (signals e efeitos), com estados de carregamento e erro (`paradigmas.md`, seção 3) | Atendido por equivalência, dentro da autorização para Angular + PWA | — |
| Design responsivo | p. 7, critério 7 | Ver 3.2.7 | Pendente de teste externo | Celular real |
| TypeScript, nomes e histórico Git | p. 7, critério 8 | Histórico de commits; TypeScript com tipos dos dados da API (`core/models.ts`). O modo `strict` do compilador **não** está ativado no `tsconfig.json` | Parcialmente atendido | Avaliar ativar `strict` (pode exigir ajustes) e fazer o `git push` com autorização da equipe |
| Demonstração mostrando interações no banco | p. 8, critério 10 | `/uso`, `/api/estatisticas`; teste automatizado lê a tabela `interacao` (03/12/2026); `scripts/verificar-integracao.ps1 -Banco` (com a API parada) | Pendente de ensaio | Ensaiar a demonstração (`entregas/apresentacao/roteiro.md`, item 8) |

## 4. Teste de Software

| Requisito | Fonte original | Evidência | Situação | O que falta |
| --- | --- | --- | --- | --- |
| 2 testes de unidade | p. 6, item 2 | `InteracaoServiceTest` (2 testes, Mockito) | Atendido | — |
| PDF com o código documentado e explicado | p. 6, item 2 | `entregas/teste-de-software/testes-de-unidade.pdf` | Atendido, com pendência | Preencher o nome do professor; reexecutar a suíte e atualizar a seção de evidência |
| Evidência de execução válida para o código atual | Boa prática; não está no PDF | Suíte completa executada em 03/12/2026: 48 testes, 0 falhas, depois da troca para `HashSet` e com o teste de 404 por HTTP; cobertura de 96,3% das linhas | Atendido | Se a suíte for rodada de novo no Windows, registrar a data no documento de Teste de Software |

## 5. Interação Humano-Computador

| Requisito | Fonte original | Evidência | Situação | O que falta |
| --- | --- | --- | --- | --- |
| Público-alvo descrito | p. 8, critério 1 | `ihc.md`, seção 2; `personas.md` | Atendido | — |
| Protótipo criado antes da implementação | p. 8, critério 2 | Nenhum protótipo anterior foi encontrado; só capturas retrospectivas, identificadas como tal | **Não atendido** | Anexar esboços se existirem; caso contrário, assumir a lacuna |
| Heurísticas de Nielsen | p. 8, critério 3 | `ihc.md`, seção 4 | Atendido | — |
| Navegação, consistência visual, feedback, tamanho de alvos, contraste | p. 8, critérios 4 a 8 | `ihc.md`; `identidade-visual.md`; auditorias de responsividade e acessibilidade | Atendido por inspeção e automação | Sem teste com usuários |
| Avaliação heurística com problemas e heurísticas violadas | p. 8, critério 9 | `ihc.md`, seção 5 | Atendido | Confirmar quais integrantes conduziram e revisaram |
| Melhorias aplicadas | p. 8, critério 10 | `ihc.md`, seção 5, coluna de melhoria | Atendido | — |

## 6. Análise e Projeto de Algoritmos

| Requisito | Fonte original | Evidência | Situação | O que falta |
| --- | --- | --- | --- | --- |
| Estrutura mínima (introdução, contexto histórico, complexidade, conclusão, referências ABNT) | p. 6–7 | `entregas/analise-algoritmos/relatorio-tecnico.pdf` | Atendido | — |
| Distinguir desempenho de complexidade assintótica | p. 6, item 3 | Seção de complexidade e experimento | Atendido | — |
| Fundamentação teórica, estudo de caso, análise de complexidade | p. 7, "Entrega" | Estudo de caso explícito: experimento em Java com dados, gráfico e razões | Atendido | — |
| Reprodutibilidade e transparência do experimento | Boa prática | `experimento/` com código, CSV, razões, gráfico e `ambiente.txt`. Executado em ambiente Linux em nuvem da ferramenta de IA, não em computador dos integrantes | Atendido | Opcional: repetir no Windows de um integrante e registrar como segunda execução, sem substituir a primeira |
| Identificação | — | Três integrantes na capa | Atendido, com pendência | Preencher o nome do professor |

## 7. Paradigmas de Linguagem de Programação

| Requisito | Fonte original | Evidência | Situação | O que falta |
| --- | --- | --- | --- | --- |
| Critérios 1 a 10 (orientação a objetos, estado reativo, funcional, arquitetura, documentação) | p. 8 | `docs/paradigmas.md` | Atendido conforme documentado | O PDF não descreve o produto de entrega desta disciplina (p. 7, item 5 vazio): confirmar o formato com o professor. O critério 6 fala em "widgets"; o app usa componentes Angular |

## 8. Empreendedorismo

| Requisito | Fonte original | Evidência | Situação | O que falta |
| --- | --- | --- | --- | --- |
| BMC com os nove blocos | p. 7; p. 8, critério 1 | `docs/business-model-canvas.md` | Atendido como hipótese | Validação com entrevistas (`docs/pesquisa/entrevistas-bmc.md`) |
| Marca do produto | p. 7; p. 8, critério 2 | `docs/identidade-visual.md`, logotipo no app | Atendido | — |
| Persona com embasamento em estudos reais | p. 7; p. 8, critério 3 | `personas.md`, com dados públicos (TIC Domicílios 2024) | Parcialmente atendido | Sem pesquisa própria; aplicar o roteiro de entrevistas |

## 9. Regras gerais

| Requisito | Fonte original | Evidência | Situação | O que falta |
| --- | --- | --- | --- | --- |
| Grupo de 3 a 5 alunos | p. 9, instrução 5 | Equipe de três integrantes | Atendido | — |
| Um único corpo de documentos por grupo | p. 9, instrução 6 | Documentos com os três nomes | Atendido | — |
| Entrega até 05/12/2026, 23h59, na pasta da professora líder | p. 9, instrução 9 | — | Pendente | Enviar os arquivos; `git push` com autorização da equipe |
| Apresentação em 07/12/2026 | p. 9, instrução 8 | `entregas/apresentacao/` (14 slides e roteiro) | Pendente | Definir as falas e ensaiar |
| Uso de inteligência artificial | Não há regra no PDF | Os professores não pediram declaração formal; menção oral na apresentação (trecho no roteiro); registro em `docs/declaracao-uso-ia.md` | Atendido conforme a orientação recebida | — |

## 10. Imagens com ponto de atenção (13 de 84)

Classificação feita a partir de `licencas-imagens.md`. Não é parecer jurídico: indica as precauções antes de cada tipo de uso.

| Grupo | Imagens | Apresentação acadêmica, com crédito | Antes de publicação pública |
| --- | --- | --- | --- |
| Domínio público pela marcação do Wikimedia Commons | Urna UE2020, marca do .br, Prológica e o CP-500, tela do SISNE Plus, Portal Rede Governo (2002), portal gov.br (2025) | Adequada, mantendo crédito e link | Conferir na página de origem a base da marcação. Obras de órgãos públicos brasileiros não são automaticamente de domínio público |
| Permissão específica do autor | Tux (Larry Ewing) | Adequada, com a atribuição pedida | Manter a atribuição exata |
| Política de uso de terceiro | Patinho Feio (Jornal da USP) | Adequada, citando o jornal e o autor | Conferir se a política continua vigente na data da publicação |
| Marcas registradas | Logotipos do UOL, da TOTVS, da TLPP e do Submarino, e a recriação do logotipo do SOX | Adequada para identificar a empresa ou o produto | Usar só para identificação, sem sugerir apoio ou parceria; o logotipo do Submarino também tem a marcação de domínio público a conferir |

## 11. Evidências de banco de dados

| Verificação | Situação |
| --- | --- |
| API com H2 em arquivo (uso normal) | Atendido |
| Migrações V1–V5 e repetíveis em PostgreSQL embutido (PGlite, PostgreSQL compilado para WebAssembly) | Atendido |
| API rodando sobre PostgreSQL real (`--spring.profiles.active=postgres`) | **Atendido em 03/12/2026:** PostgreSQL 16 descartável; 224 requisições com respostas idênticas às do H2, depois da correção de um defeito de ordenação encontrado na comparação (`testes.md`, seção 4.5) |
| Backup válido do banco H2 | **Não realizado**; rodar `scripts\backup-banco.ps1` com a API parada |
| Cobertura de código (JaCoCo) | **Medida em 03/12/2026:** linhas 96,3% (360/374), desvios 88,3% (53/60); lacunas listadas em `testes.md`, seção 2.2 |
