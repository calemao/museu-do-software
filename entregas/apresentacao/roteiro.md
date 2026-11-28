# Roteiro da apresentação e da demonstração (07/12/2026)

Equipe: Christian Amsberg Janner, Lucca Lopes Araújo e Lucas Valadares.

Duração sugerida: 12 a 15 minutos de fala e demonstração, mais perguntas. Os slides estão em `apresentacao.pptx` (editável) e `apresentacao.pdf` (14 slides). As falas abaixo são sugestões. A coluna "Quem fala" deve ser preenchida pela equipe; a divisão não foi definida neste documento.

## Antes da apresentação (no dia, uma hora antes)

- [ ] Fazer o backup do banco com a API parada: `powershell -ExecutionPolicy Bypass -File .\scripts\backup-banco.ps1`.
- [ ] Subir a API: `cd api; mvn spring-boot:run`, e conferir `http://localhost:8080/api/eventos`.
- [ ] Gerar o build e servir o app: `cd app; npx ng build; cd ..` e depois `python scripts\servir-pwa.py --porta 4300 --api http://localhost:8080`.
- [ ] Abrir `http://localhost:4300` no navegador da apresentação e **visitar antes** as páginas da demonstração (lista abaixo). Assim o service worker guarda as respostas da API e o navegador guarda as fotos: se a internet cair, essas páginas continuam abrindo.
- [ ] Deixar o navegador em tela cheia (F11), com zoom de 110% ou 125% para o projetor, e o tema claro se o projetor for fraco.
- [ ] Ter o PDF dos slides aberto em outra janela. Ele tem capturas de todas as telas: é o plano B se o computador ou a rede falharem.
- [ ] Se for mostrar o celular: o teste com túnel HTTPS precisa ter sido feito antes (ver `docs/entrega.md`). Não dependa de instalar o app pela primeira vez durante a apresentação.
- [ ] Atualizar o slide 11 (PWA) com o resultado do teste no celular, se ele tiver sido feito.
- [ ] Rodar `scripts\verificar.ps1` e atualizar o slide 12 com o número real de testes da API (42 esperados) e a data da execução.

Páginas para visitar antes: `/`, `/linha-do-tempo`, `/periodo/expansao`, `/evento/turing-on-computable-numbers`, `/evento/pix`, `/evento/unix`, `/exposicoes`, `/busca?q=compilador`, `/uso`, `/sobre`.

## Sequência

| Tempo | Slide | Quem fala | O que fazer | Fala sugerida |
| --- | --- | --- | --- | --- |
| 0:00 | 1. Capa | (definir) | Apresentar os três integrantes | "Somos Christian, Lucca e Lucas. O Museu do Software é um museu web sobre a história do software, do século XIX à inteligência artificial, com o Brasil em destaque. É a Abordagem 1 do PI, eixo Software." |
| 0:45 | 2. Problema | (definir) | — | "Quem quer estudar essa história encontra conteúdo espalhado, muitas vezes sem fonte, e quase nada sobre o que foi feito aqui. Segundo a TIC Domicílios 2024, 60% dos usuários de internet no Brasil só acessam pelo celular. Então o museu precisava funcionar bem no celular." |
| 1:45 | 3. Objetivos | (definir) | — | "Quatro objetivos: contar a história em cinco períodos, com fonte em cada verbete; colocar o Brasil na mesma linha do tempo; explicar com interativos; e funcionar em qualquer aparelho, registrando o uso." |
| 2:30 | 4. Público | (definir) | — | "Pensamos em três perfis: estudante, professor e visitante. São personas provisórias, baseadas em dados públicos. Ainda não entrevistamos ninguém; o roteiro de entrevistas está pronto." |
| 3:15 | 5. Eixo | (definir) | — | "O PI define quatro eixos: Segurança, Hardware, Software e IA, e cada grupo fica com um. O nosso é Software. Para organizar o acervo, dividimos o eixo em quatro categorias, que viram filtros na linha do tempo. Essa divisão é nossa e pedimos a confirmação do professor." |
| 4:00 | 6. Acervo | (definir) | — | "São 71 verbetes, 84 imagens com crédito e licença conferidos e 52 verbetes com destaque brasileiro." |
| 4:45 | 7. Arquitetura | (definir) | — | "O conteúdo não é digitado no banco. Ele sai de uma planilha de pesquisa, passa por scripts que validam tudo e vira migração do Flyway. A API em Spring Boot entrega o acervo e grava cada interação; o Angular consome a mesma API no computador e no celular." |
| 5:45 | 8. Funcionalidades | (definir) | **Demonstração ao vivo** (roteiro abaixo) | "Agora vamos mostrar funcionando." |
| 10:30 | 9. Interativos | (definir) | (se não mostrou ao vivo) | "Os interativos ficam dentro dos verbetes e explicam como as coisas funcionam." |
| 11:00 | 10. Celular | (definir) | Opcional: mostrar no celular | "No celular, a mesma API com navegação própria: barra inferior, menu em folha e alvos de toque maiores. O teste automático, por emulação, não encontrou rolagem lateral em nenhuma das 86 páginas, de 320 a 1440 px." |
| 11:45 | 11. PWA | (definir) | — | "O museu pode ser instalado como aplicativo, sem loja. Sem internet, abre o que já foi visitado e diz com clareza o que não está disponível. Isso foi testado por emulação; no celular real, [resultado do teste ou: ainda está pendente]." |
| 12:30 | 12. Testes | (definir) | — | "[número da última execução] testes na API, 24 no front-end, auditoria de acessibilidade sem violações depois de duas correções, e as verificações de responsividade e do PWA. A cobertura de código ainda não foi medida, e não houve teste com usuários nem com leitor de tela." |
| 13:15 | 13. Limitações | (definir) | — | "O que ainda falta: teste com usuários, leitor de tela, celular real, protótipo anterior à implementação e a confirmação do professor sobre a versão PWA no lugar de React Native." |
| 14:00 | 14. Encerramento | (definir) | Abrir para perguntas | "Obrigado." |

## Demonstração (cerca de 5 minutos)

Ordem pensada para não depender de nada instável. Tudo já foi visitado antes.

1. **Início** (`/`): mostrar a proposta e a régua dos cinco períodos.
2. **Linha do tempo** (`/linha-do-tempo`): marcar o filtro "Software no Brasil" e mostrar como a lista muda.
3. **Período Expansão** (`/periodo/expansao`): os cartões, a cor do período, anterior e próximo.
4. **Verbete da máquina de Turing** (`/evento/turing-on-computable-numbers`): o sumário, as fontes no fim e o interativo (clicar em "Próximo passo" três ou quatro vezes).
5. **Verbete do Pix** (`/evento/pix`): o fluxo em seis etapas e as imagens com crédito e licença.
6. **Busca**: Ctrl+K, digitar `compilador` (sem acento também funciona) e abrir um resultado.
7. **Percursos** (`/exposicoes`): abrir um percurso e avançar um item.
8. **Interações gravadas no banco** (critério 10 de Construção de Software II): abrir `/uso` e mostrar que as visitas desta própria demonstração aparecem nas estatísticas, por tipo de evento e por tela. Se quiser mostrar o dado bruto, abrir `http://localhost:8080/api/estatisticas` em outra aba. A consulta direta à tabela (`scripts\verificar-integracao.ps1 -Banco`) só funciona com a API parada, por isso deve ser feita depois da demonstração, ou mostrada por captura feita no ensaio.
9. **Tema**: alternar claro e escuro.
10. **Celular** (opcional, só se testado antes): abrir o app instalado e mostrar a barra inferior.

O que **não** fazer ao vivo: instalar o PWA pela primeira vez, desligar a internet para testar o modo sem conexão sem ter ensaiado, ou abrir verbetes que não foram visitados antes (as fotos vêm de sites externos).

## Plano B

| Problema | O que fazer |
| --- | --- |
| Internet caiu | As páginas visitadas antes continuam abrindo. Fotos não visitadas não aparecem; siga a demonstração e explique que vêm do Wikimedia Commons. |
| API não sobe | Mostrar as telas pelos slides 8 a 11 (capturas reais) e explicar a arquitetura pelo slide 7. |
| Projetor com pouco contraste | Mudar para o tema claro (botão do sol no cabeçalho). |
| Computador travou | Apresentar só com o PDF dos slides. |

## Perguntas prováveis

- **Por que Angular e não React Native?** É a stack que a equipe domina e permitiu entregar o museu completo. O PWA cobre o uso no celular com o mesmo código. Se o professor exigir React Native, um app Expo pode consumir a mesma API sem mudar o back-end. *(Resposta do professor: preencher.)*
- **Como as interações são gravadas?** Na primeira ação, o app cria uma sessão anônima (`POST /api/sessoes`). Cada ação gera um `POST /api/interacoes` com tipo de evento, tela e alvo; a data e a hora vêm do servidor.
- **De onde vêm os dados?** De uma planilha de pesquisa com fonte para cada afirmação. Scripts validam o conteúdo e geram migrações do Flyway.
- **As imagens podem ser usadas?** Cada uma tem autor, licença e página de origem registrados e conferidos; a maioria é do Wikimedia Commons, com licenças livres. Os detalhes estão em `docs/licencas-imagens.md`.
- **Funciona sem internet?** Abre a interface e as páginas já visitadas. Busca, registro de uso e fotos não visitadas precisam de conexão.
- **Como testou?** JUnit e Mockito na API, Vitest no front-end, Playwright para responsividade, PWA e auditoria das páginas, e axe-core para acessibilidade. Ainda falta teste com pessoas e em celular real.
- **Por que o eixo foi dividido em quatro categorias?** Para organizar 71 verbetes e permitir filtros. O enunciado não pede essa divisão; é uma proposta da equipe.
