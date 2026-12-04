# Escopo do projeto

Museu do Software, Abordagem 1 (Museu Web Responsivo), eixo Software, cinco períodos. Documento baseado no PDF do Projeto Integrador 2026/2 (seções 3.1, 3.2 e 5).

## Requisitos funcionais

### Conteúdo (seção 3.1)
1. Organizar os conteúdos nos cinco períodos: Primórdios, Fundação, Expansão, Internet e Era Digital/IA.
2. Apresentar informações dos eixos temáticos.
3. Relacionar acontecimentos internacionais às contribuições brasileiras.
4. Mostrar referências e fontes em cada item.
5. Permitir navegar entre períodos, tecnologias e acontecimentos.

### Museu web (seção 3.2)
1. Página inicial com identificação do museu e acesso às exposições.
2. Linha do tempo interativa por período.
3. Conteúdos organizados por eixo e período.
4. Páginas de exposição com texto, imagens e outros recursos.
5. Detalhe de acontecimentos, tecnologias e personagens.
6. Destaque dos acontecimentos brasileiros.
7. Interface responsiva (computador, tablet e smartphone).
8. Usabilidade e acessibilidade básicas.

### Interações (seção 5, Construção de Software II)
- O app envia as ações do visitante à API, que as grava com data e hora, tipo de evento, tela e sessão.
- A rota `/api/estatisticas` permite mostrar os registros na apresentação.
- O PDF cita "respostas e progresso nos desafios". No museu web, "progresso" será entendido como períodos e eventos já visitados. A confirmar com o professor.

## Requisitos não funcionais
- Front end: Angular com TypeScript (componentes standalone e signals), com tratamento de carregamento e erro. Previsto inicialmente em React Native/Expo; a mudança está em `decisoes.md`.
- Celular: PWA instalável do mesmo app, com layout próprio para telas pequenas e cache das páginas visitadas (`mobile-pwa.md`).
- Back end: Java 21, Spring Boot, validação de entrada (Bean Validation), códigos HTTP adequados, tratamento central de erros.
- Banco: H2 em arquivo, com perfil PostgreSQL. Migrações com Flyway.
- Testes: ao menos 2 testes de unidade (JUnit 5 e Mockito). Situação real em `testes.md`.
- Documentação: README com execução do app e da API, endpoints e modelo de dados.
- Versionamento: histórico de commits no Git, com mensagens descritivas.

## Camadas de entrega
- **Mínimo (03/12):** API com eixos, períodos, eventos e interações; app com início, linha do tempo, página de período e detalhe de evento; seed com os eventos de prioridade Núcleo e as fontes; interações gravadas no banco.
- **Meta (05/12):** personagens, tecnologias, exposições, busca e relações; destaque do Brasil; responsividade e acessibilidade; 2 testes de unidade; README completo; seed com os eventos de prioridade Reserva.
- **Depois:** refinamentos visuais e pendências de verificação da planilha de pesquisa.

## Regras de conteúdo
- Apenas a história da criação de software. Hardware aparece só como "Contexto (hardware)", com prioridade Reserva.
- Todo item tem pelo menos uma fonte consultável, e divergências entre fontes ficam registradas.
- Fonte única do conteúdo: a planilha de pesquisa. Um script gera o SQL do Flyway a partir de um CSV exportado dela.

## Fora do escopo
- Painel administrativo, autenticação de visitantes, jogos e desafios (Abordagem 2).

## Fora do escopo (decisão de 28/11/2026)
- Seção 3.4 do PDF (integração e padronização entre grupos): a equipe documenta só o próprio produto.

## Pendências
- Perguntar ao professor sobre "respostas e progresso nos desafios" no museu web.
- PWA em Angular no lugar do app React Native: autorizado pela professora líder do PI e pelo professor de Construção de Software II.
- Testar o PWA em aparelhos físicos (roteiro em `testes.md`).
- Preencher o nome dos professores nos documentos de `entregas/` (relatório de APA e testes de unidade já gerados em PDF e DOCX).
- Anexar o protótipo, se houver (ver `ihc.md`).
- Aplicar os roteiros de `docs/pesquisa/` (usabilidade, leitor de tela, entrevistas). Checklist completo por prazo em `entrega.md`.

Paleta e layout já definidos (`identidade-visual.md`); IHC, BMC, marca e personas documentados em `docs/`.
