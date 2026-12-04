# Documentação do Museu do Software

Índice dos documentos e de onde cada requisito do PDF do Projeto Integrador 2026/2 é atendido. A seção 3.4 do PDF (integração entre grupos) ficou fora do escopo por decisão da equipe, que documenta só o próprio produto; a situação item a item está em [conformidade.md](conformidade.md), seção 12.

## Documentos

| Documento | Conteúdo |
| --- | --- |
| [conformidade.md](conformidade.md) | Matriz de conformidade com o PDF do PI: requisito, fonte (página e item), evidência, situação e o que falta |
| [declaracao-uso-ia.md](declaracao-uso-ia.md) | Registro do uso de inteligência artificial no projeto (sem declaração formal, que não foi pedida) |
| [evidencias/](evidencias/) | Resumo da cobertura da API (CSV), comparação entre a API em PostgreSQL e em H2 (03/12/2026) e demonstração das interações gravadas no banco (04/12/2026) |
| [api.md](api.md) | Referência dos endpoints, com respostas reais e consultas SQL para análise |
| [escopo.md](escopo.md) | Requisitos funcionais e não funcionais tirados do PDF, camadas de entrega, pendências |
| [decisoes.md](decisoes.md) | Registro datado das decisões de projeto |
| [arquitetura.md](arquitetura.md) | Diagramas de arquitetura, componentes, sequência, implantação e entidade-relacionamento; endpoints |
| [modelo-de-dados.md](modelo-de-dados.md) | Tabelas, campos, valores permitidos e migrações |
| [testes.md](testes.md) | Testes automatizados, verificações por emulação e manuais, com resultados reais |
| [ihc.md](ihc.md) | ISO 9241-11, público-alvo, heurísticas de Nielsen, avaliação heurística e melhorias |
| [analise-algoritmos.md](analise-algoritmos.md) | Algoritmos do sistema e sua complexidade; roteiro do relatório técnico |
| [paradigmas-programacao.md](paradigmas-programacao.md) | Os 10 critérios de Paradigmas, com trechos reais do código e avaliação de cada um |
| [business-model-canvas.md](business-model-canvas.md) | Os nove blocos do modelo de negócio |
| [identidade-visual.md](identidade-visual.md) | Marca, ícones, cores, tipografia, temas e adaptação ao celular |
| [personas.md](personas.md) | Personas (hipóteses) e dados públicos de contexto |
| [mobile-pwa.md](mobile-pwa.md) | Decisão pelo PWA, recursos, limites sem internet, HTTPS, iOS |
| [auditoria-verbetes.md](auditoria-verbetes.md) | Auditoria gerada dos 71 verbetes (texto, fontes, imagens, licenças) |
| [lacunas-de-conteudo.md](lacunas-de-conteudo.md) | O que falta no acervo e por quê |
| [licencas-imagens.md](licencas-imagens.md) | Condições de uso de cada licença das 84 imagens (gerado) |
| [entrega.md](entrega.md) | Guia de entrega: comandos no Windows, backup, teste no celular, PostgreSQL, acesso do professor, hospedagem, mensagens aos professores e checklist por prazo |
| [pesquisa/](pesquisa/) | Roteiros e fichas para teste de usabilidade, leitor de tela e entrevistas (revisados em 03/12/2026; ainda não aplicados) |
| [../entregas/](../entregas/) | Uma pasta por disciplina, com os documentos de entrega em DOCX e PDF; slides e roteiro da apresentação |

## Requisitos do PDF por disciplina

Resumo. A matriz completa, com fontes e situação item a item, está em [conformidade.md](conformidade.md).

| Disciplina | Pedido | Onde está | Situação |
| --- | --- | --- | --- |
| Construção de Software II | Documento com os 10 critérios e evidências | `entregas/construcao-software/construcao-de-software-ii.pdf` | Pronto; **falta preencher o nome do professor** |
| | API Spring que grava interações (data e hora, tipo, tela, sessão) | `api/`, [arquitetura.md](arquitetura.md) seções 5 e 8, [api.md](api.md) | Feito |
| | README com execução, endpoints e modelo de dados | [../README.md](../README.md), [modelo-de-dados.md](modelo-de-dados.md) | Feito |
| | App em React Native + TypeScript com hooks | App em Angular + PWA; equivalência em [paradigmas-programacao.md](paradigmas-programacao.md) | Feito com **autorização da professora** para Angular + PWA |
| | Design responsivo | [mobile-pwa.md](mobile-pwa.md), [testes.md](testes.md) seção 4.2 | Feito (testado por emulação) |
| | "Respostas e progresso nos desafios" | Só navegação é registrada; sem desafios na Abordagem 1 | **Confirmar com o professor** |
| | Eixos temáticos (3.1.2 e 3.2.3) | Eixo Software, com quatro categorias propostas pela equipe | **Confirmar com o professor** |
| | Versionamento e tipagem | Histórico do Git; TypeScript com `strict` e `strictTemplates` (desde 04/12/2026) | Feito |
| Teste de Software | 2 testes de unidade, entregues em PDF com código e explicação | `entregas/teste-de-software/testes-de-unidade.pdf` | Pronto, com a execução de 03/12/2026 (48 testes); **falta preencher o nome do professor** |
| IHC | Documento consolidado do projeto de interação | `entregas/ihc/projeto-de-interacao.pdf` | Pronto; **falta preencher o nome do professor** |
| | Público-alvo | [ihc.md](ihc.md) seção 2 | Feito |
| | Protótipo antes da implementação | [ihc.md](ihc.md) seção 3 | **Não existe registro anterior à implementação**; há documentação retrospectiva das telas |
| | Heurísticas de Nielsen e avaliação heurística com melhorias | [ihc.md](ihc.md) seções 4 e 5 | Feito |
| Análise e Projeto de Algoritmos | Relatório técnico em PDF (ABNT) sobre a evolução da computação e a complexidade | `entregas/analise-algoritmos/relatorio-tecnico.pdf` | Pronto, com experimento medido; **falta preencher o nome do professor** |
| Paradigmas de Programação | Onde cada paradigma é aplicado | [paradigmas-programacao.md](paradigmas-programacao.md); entrega em `entregas/paradigmas-programacao/` | Feito |
| Empreendedorismo | Business Model Canvas | `entregas/empreendedorismo/bmc.pptx` e `bmc.pdf`; [business-model-canvas.md](business-model-canvas.md) | Feito (hipóteses) |
| | Marca (nome e logotipo) | `entregas/empreendedorismo/marca/`; manual em `empreendedorismo.pdf`; [identidade-visual.md](identidade-visual.md) | Feito |
| | Persona baseada em estudos de mercado | `entregas/empreendedorismo/persona.pptx` e `persona.pdf`; [personas.md](personas.md) | Hipóteses com dados públicos e metodologia descrita; **sem pesquisa própria** (roteiro pronto) |
| Todas | Apresentação | `entregas/apresentacao/` | Slides (PPTX e PDF) e roteiro prontos |
