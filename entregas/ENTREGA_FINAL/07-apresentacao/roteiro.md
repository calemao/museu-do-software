# Roteiro da apresentação e da demonstração (07/12/2026)

Equipe: Christian Amsberg Janner, Lucca Lopes Araújo e Lucas Valadares.

Duração: de 12 a 15 minutos de fala e demonstração, mais perguntas. Slides em `apresentacao.pptx` (editável) e `apresentacao.pdf` (16 slides). As falas são sugestões; adaptem ao jeito de cada um.

## Divisão das falas (proposta)

A divisão abaixo equilibra o tempo entre os três. É uma **sugestão** de quem apresenta cada parte; ela não indica quem fez cada atividade do projeto, e a equipe pode trocar os nomes livremente. Nas falas, usem "nós" ou "a equipe", e não "eu fiz", a não ser que a equipe tenha combinado o contrário.

| Parte | Slides | Tempo | Quem apresenta (sugestão) |
| --- | --- | --- | --- |
| 1. Introdução e justificativa | 1–2 | 1:30 | Lucca Lopes Araújo |
| 2. Objetivos e proposta do museu | 3–4 | 1:30 | Lucca Lopes Araújo |
| 3. Eixo temático e acervo | 5–6 | 1:15 | Lucas Valadares |
| 4. Arquitetura e tecnologias | 7 | 1:00 | Lucas Valadares |
| 5. Demonstração do sistema | 8–11 | 4:30 | Christian Amsberg Janner, operando o computador onde o sistema roda |
| 6. Testes e resultados | 12 | 1:15 | Lucas Valadares |
| 7. Os seis produtos das disciplinas | 13 | 1:00 | Lucas Valadares |
| 8. O museu como produto (Empreendedorismo) | 14 | 1:00 | Christian Amsberg Janner |
| 9. Limitações, uso de IA e conclusão | 15–16 | 1:45 | Lucca Lopes Araújo |
| **Total** | | **14:45** | Lucca 4:45 · Lucas 4:30 · Christian 5:30 |

Se a demonstração atrasar, cortem primeiro o item 9 da demonstração (tema) e o slide 9 (interativos já mostrados ao vivo).

## Antes da apresentação (no dia, uma hora antes)

- [ ] Backup do banco com a API parada: `powershell -ExecutionPolicy Bypass -File .\scripts\backup-banco.ps1`.
- [ ] Subir a API: `cd api; mvn spring-boot:run`, e conferir `http://localhost:8080/api/eventos`.
- [ ] Gerar o build e servir o app: `cd app; npx ng build; cd ..` e depois `python scripts\servir-pwa.py`.
- [ ] Abrir `http://localhost:4300` no navegador da apresentação e **visitar antes todas as páginas da demonstração** (lista abaixo). Assim o service worker guarda as respostas da API e o navegador guarda as fotos: se a internet cair, essas páginas continuam abrindo.
- [ ] Navegador em tela cheia (F11), com zoom de 110% ou 125% para o projetor; tema claro se o projetor for fraco.
- [ ] PDF dos slides aberto em outra janela: tem capturas de todas as telas e é o plano B.
- [ ] Celular (opcional): só se o teste em aparelho físico já tiver sido feito ([../../docs/mobile-pwa.md](../../docs/mobile-pwa.md), seção 4). Não instalem o app pela primeira vez durante a apresentação.
- [ ] Se o teste no celular tiver sido feito, atualizar o slide 11 com o resultado registrado em `docs/testes.md`, seção 6.

Páginas para visitar antes: `/`, `/linha-do-tempo`, `/periodo/expansao`, `/evento/turing-on-computable-numbers`, `/evento/pix`, `/evento/unix`, `/exposicoes`, `/exposicao/da-ideia-ao-algoritmo`, `/busca?q=compilador`, `/uso`, `/sobre`.

## Sequência

| Tempo | Slide | Quem (sugestão) | O que fazer | Fala sugerida |
| --- | --- | --- | --- | --- |
| 0:00 | 1. Capa | Lucca | Apresentar os três integrantes | "Somos Christian, Lucca e Lucas. O Museu do Software é um museu web sobre a história do software, do século XIX à inteligência artificial, com o Brasil em destaque. É a Abordagem 1 do Projeto Integrador, no eixo Software." |
| 0:45 | 2. Problema | Lucca | — | "Quem quer estudar essa história encontra conteúdo espalhado, muitas vezes sem fonte, e quase nada sobre o que foi feito aqui. E, segundo a TIC Domicílios 2025, 65% dos usuários de internet no Brasil acessaram a rede só pelo celular. Então o museu precisava funcionar bem no celular." |
| 1:30 | 3. Objetivos | Lucca | — | "Nossos objetivos: contar a história em cinco períodos, com fonte em cada verbete; colocar o Brasil na mesma linha do tempo; explicar com interativos; e funcionar em qualquer aparelho, registrando o uso." |
| 2:15 | 4. Público | Lucca | — | "Pensamos em três perfis: estudante, professor e visitante. São personas provisórias, baseadas em dados públicos. Ainda não fizemos entrevistas; o roteiro está pronto." |
| 3:00 | 5. Eixo | Lucas | — | "O PI define quatro eixos: Segurança, Hardware, Software e Inteligência Artificial, e cada grupo fica com um. O nosso é Software. Para organizar o acervo, dividimos o eixo em quatro categorias, que viram filtros na linha do tempo. Essa divisão é uma proposta nossa." |
| 3:40 | 6. Acervo | Lucas | — | "São 71 verbetes, 84 imagens com crédito e licença conferidos e 52 verbetes com destaque brasileiro." |
| 4:15 | 7. Arquitetura | Lucas | — | "O conteúdo não é digitado direto no banco: sai de uma planilha de pesquisa, passa por scripts que validam tudo e vira migração do Flyway. A API em Spring Boot entrega o acervo e grava cada interação; o Angular consome a mesma API no computador e no celular. A versão móvel é um PWA, e não um app em React Native: essa arquitetura foi autorizada pela professora Carmen, líder do PI, e pelo professor Jonatas, de Construção de Software II." |
| 5:15 | 8. Funcionalidades | Christian | **Demonstração ao vivo** (roteiro abaixo) | "Agora vamos mostrar funcionando." |
| 9:15 | 9. Interativos | Christian | Pular se já mostrou ao vivo | "Os interativos ficam dentro dos verbetes e explicam como as coisas funcionam." |
| 9:30 | 10. Celular | Christian | Opcional: mostrar no celular | "No celular, a mesma API com navegação própria: barra inferior, menu em folha e alvos de toque maiores. O teste automático, por emulação, não encontrou rolagem lateral em nenhuma das 86 páginas, de 320 a 1440 px." |
| 9:40 | 11. PWA | Christian | — | "O museu pode ser instalado como aplicativo, sem loja. Sem internet, abre o que já foi visitado e diz com clareza o que não está disponível. Isso foi verificado por emulação; no celular real, [resultado do teste, ou: o teste ainda está pendente]." |
| 9:45 | 12. Testes | Lucas | — | "São 48 testes na API e 28 no front-end, todos passando. A cobertura da API é de 96% das linhas, mas cobertura só mostra o que os testes executam; por isso também revisamos o que cada teste confere. A API foi executada sobre PostgreSQL e respondeu igual ao H2 em 224 requisições. Essa comparação achou um defeito real, a ordem das fontes mudava conforme o banco, e ele foi corrigido. Acessibilidade: zero violações no axe-core, e uma revisão complementar encontrou e corrigiu três problemas. Ainda não houve teste com usuários, com leitor de tela nem em celular físico." |
| 11:00 | 13. Seis produtos | Lucas | — | "Cada disciplina do PI tem o seu produto. Construção de Software II é o próprio sistema, com a documentação. Em Teste de Software, entregamos dois testes de unidade do serviço que grava as interações. Em IHC, o projeto de interação com a avaliação heurística: 12 problemas, todos corrigidos. Em Algoritmos, o relatório sobre a evolução da computação e a complexidade, com um experimento de ordenação. Em Paradigmas, onde cada paradigma aparece no código." |
| 12:00 | 14. Produto | Christian | — | "Em Empreendedorismo, tratamos o museu como produto: gratuito para quem visita, pago por instituições de ensino, que recebem percursos e relatórios de uso, e por editais. A marca junta o museu e o código. A persona usa dados públicos, como os 65% que acessam a internet só pelo celular, mas ainda não fizemos entrevistas: o Canvas e a persona são hipóteses." |
| 13:00 | 15. Limitações | Lucca | Trecho sobre IA (abaixo) | "O que ainda falta: teste com pessoas, leitor de tela, celular real, e não fizemos um protótipo antes de implementar." Em seguida, o trecho sobre o uso de IA. |
| 14:15 | 16. Encerramento | Lucca | Abrir para perguntas | "Software tem história, e ela cabe no bolso. Obrigado; ficamos à disposição para perguntas." |

### Trecho sobre o uso de inteligência artificial (slide 15, cerca de 30 segundos)

> "Queremos ser transparentes sobre um ponto: usamos ferramentas de inteligência artificial como apoio durante o projeto, para escrever e revisar trechos de código, organizar a documentação, revisar textos e conferir referências e licenças, e para rodar parte das verificações automatizadas. As decisões do projeto, a escolha do que entra no acervo e a revisão do que foi produzido ficaram com a equipe, e nós respondemos pelo que estamos entregando. Os resultados de testes que mostramos são os que de fato foram obtidos, e as limitações que citamos continuam valendo."

Se alguém perguntar mais: os testes e o experimento de Análise de Algoritmos rodaram, em parte, num ambiente em nuvem da ferramenta, e isso está registrado em `docs/testes.md` e no relatório técnico.

## Demonstração (cerca de 4 minutos e meio)

Funcionalidades estáveis, já testadas e visitadas antes; funciona mesmo se a internet cair, porque a API e o app rodam no próprio computador e as páginas visitadas ficam no cache.

1. **Início** (`/`): a proposta e a régua dos cinco períodos.
2. **Linha do tempo** (`/linha-do-tempo`): marcar "Mostrar só o que aconteceu no Brasil" e mostrar como a lista muda; depois filtrar por uma categoria do eixo.
3. **Período Expansão** (`/periodo/expansao`): os cartões, a cor do período, anterior e próximo.
4. **Verbete da máquina de Turing** (`/evento/turing-on-computable-numbers`): o sumário "Nesta página", as fontes no fim e o interativo (três ou quatro cliques em "Próximo passo").
5. **Verbete do Pix** (`/evento/pix`): o fluxo em seis etapas e as imagens com crédito e licença.
6. **Busca**: Ctrl+K, digitar `compilador` (sem acento também funciona) e abrir um resultado.
7. **Percursos** (`/exposicoes`): abrir "Da ideia ao algoritmo" e avançar um item.
8. **Interações gravadas no banco** (critério 10 de Construção de Software II): abrir `/uso` e mostrar que as visitas desta própria demonstração aparecem nas estatísticas, por tipo de evento e por tela. Para o dado bruto, abrir `http://localhost:8080/api/estatisticas`. A consulta direta à tabela (`scripts\verificar-integracao.ps1 -Banco`) só funciona com a API parada; se quiserem mostrá-la, usem uma captura feita no ensaio.
9. **Tema**: alternar claro e escuro.
10. **Celular** (opcional, só se testado antes): abrir o app instalado e mostrar a barra inferior.

O que **não** fazer ao vivo: instalar o PWA pela primeira vez; desligar a internet sem ter ensaiado; abrir verbetes que não foram visitados antes (as fotos vêm de sites externos).

## Plano B

| Problema | O que fazer |
| --- | --- |
| Internet caiu | API e app estão no computador e continuam funcionando. Fotos não visitadas não aparecem; seguir e explicar que vêm do Wikimedia Commons. |
| API não sobe | Mostrar as telas pelos slides 8 a 11 (capturas reais) e explicar a arquitetura pelo slide 7. |
| Projetor com pouco contraste | Mudar para o tema claro (botão no cabeçalho). |
| Computador travou | Apresentar só com o PDF dos slides. |

## Perguntas prováveis

- **Por que Angular e não React Native?** É a stack que a equipe domina e permitiu entregar o museu completo; o PWA cobre o uso no celular com o mesmo código e a mesma API. A arquitetura foi autorizada pela professora líder do Projeto Integrador, Carmen Cecilia Centeno da Silva, e pelo professor de Construção de Software II, Jonatas Edward Dias De Oliveira. Os recursos pedidos para o React Native, como os hooks, têm equivalentes no Angular, explicados no documento de Construção de Software II.
- **Como as interações são gravadas?** Na primeira ação, o app cria uma sessão anônima (`POST /api/sessoes`). Cada ação gera um `POST /api/interacoes` com tipo de evento, tela e alvo; a data e a hora vêm do servidor, mesmo que o cliente mande outra.
- **De onde vêm os dados?** De uma planilha de pesquisa com fonte para cada afirmação. Scripts validam o conteúdo e geram as migrações do Flyway.
- **As imagens podem ser usadas?** Cada uma tem autor, licença e página de origem registrados e conferidos; a maioria é do Wikimedia Commons, com licenças livres. Detalhes em `docs/licencas-imagens.md`.
- **Funciona sem internet?** Abre a interface e as páginas já visitadas. Busca, registro de uso e fotos não visitadas precisam de conexão.
- **96% de cobertura quer dizer que não há defeitos?** Não. Mostra que os testes passam por quase todo o código. Por isso revisamos o que cada teste verifica e quebramos regras de propósito para confirmar que os testes falham.
- **Funciona com PostgreSQL?** Sim: a API foi executada com o perfil `postgres` num PostgreSQL 16 descartável e comparada rota a rota com o H2. No dia a dia do projeto usamos H2.
- **Por que o eixo foi dividido em quatro categorias?** Para organizar 71 verbetes e permitir filtros. O enunciado não pede essa divisão; é uma proposta da equipe.
- **Usaram inteligência artificial?** Sim, como apoio; ver o trecho acima.
