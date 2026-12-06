# Interação Humano-Computador

Este documento cobre os itens de IHC pedidos no PDF do PI: público-alvo, protótipo, aplicação das heurísticas de Nielsen, avaliação heurística com os problemas encontrados e as melhorias aplicadas. A ISO 9241-11 é usada como referência para definir usabilidade.

## 1. Usabilidade segundo a ISO 9241-11

A ISO 9241-11 define usabilidade como o quanto um produto pode ser usado por usuários específicos, para alcançar objetivos específicos, com **eficácia**, **eficiência** e **satisfação**, num **contexto de uso** específico.

| Componente | No Museu do Software | Como pode ser medido |
| --- | --- | --- |
| Usuários | Estudantes de computação, professores e visitantes curiosos (seção 2) | — |
| Objetivos | Encontrar um acontecimento, entender sua importância, seguir para assuntos relacionados, descobrir as contribuições brasileiras | — |
| Contexto de uso | Sala de aula com projetor, computador em casa, celular no deslocamento, celular com internet instável | — |
| Eficácia | O visitante encontra o verbete pedido e responde a uma pergunta sobre ele | Taxa de tarefas concluídas |
| Eficiência | Poucos toques até o conteúdo; busca tolerante a acentos | Tempo e número de toques por tarefa; registros de `/api/interacoes` |
| Satisfação | Leitura confortável nos dois temas; interativos que explicam | Questionário curto (por exemplo, SUS) após a tarefa |

> **Limite honesto:** até 03/12/2026 não foi feito teste com usuários. As medidas acima são o plano de medição. Os registros de interação da API (`/api/estatisticas`) mostram o uso real do museu, mas não substituem um teste de usabilidade com tarefas definidas.

O roteiro do teste, revisado em 03/12/2026, está em [pesquisa/teste-usabilidade.md](pesquisa/teste-usabilidade.md): objetivo, perfil e quantidade de participantes (5 sugeridos, no mínimo 3), dez tarefas reais do museu, perguntas pós-uso, questionário SUS, critérios definidos antes da aplicação e modelo de apresentação dos resultados. Quando o teste for aplicado, o resumo deve ser registrado aqui.

## 2. Público-alvo

| Grupo | Necessidade principal | Consequência no projeto |
| --- | --- | --- |
| Estudantes de computação (graduação e técnico) | Contexto histórico para conceitos que veem nas disciplinas | Verbetes ligam conceito, pessoa e tecnologia; interativos explicam o funcionamento (máquina de Turing, JVM, recursão, atenção) |
| Professores | Material confiável para mostrar em aula | Fontes em cada verbete, referências em ABNT, percursos guiados, modo projetor (tema claro) |
| Visitantes curiosos | Navegar sem saber por onde começar | Linha do tempo por períodos, destaques brasileiros, busca global |

As personas que detalham esses grupos estão em [personas.md](personas.md). Elas são hipóteses de projeto, não resultado de pesquisa com usuários.

## 3. Protótipo

O PDF pede um protótipo antes da implementação. **Não há protótipo anterior à implementação registrado.** Em 28/11/2026 e de novo em 03/12/2026, o repositório (inclusive todo o histórico de commits) e a pasta de projetos foram revistos em busca de esboços, wireframes ou arquivos de ferramentas de design (Figma, XD, Excalidraw, draw.io), e nada foi encontrado. A ausência fica registrada; nenhum protótipo foi criado depois para parecer anterior. A estrutura de telas foi definida no escopo ([escopo.md](escopo.md), seção "Museu web") e evoluiu direto no código. Se houver esboços em papel, eles devem ser fotografados e anexados aqui antes da entrega.

### Documentação retrospectiva das telas

Para registrar a solução, foram feitas capturas das telas **atuais**, em 28/11/2026. Elas **não são um protótipo** e não foram produzidas antes da implementação: documentam o resultado final. As fotos dos verbetes aparecem como blocos cinza porque as imagens externas foram substituídas por um marcador nas capturas.

| Tela | Computador | Celular |
| --- | --- | --- |
| Início | [escuro](img/telas/desktop-inicio-escuro.png), [claro](img/telas/desktop-inicio-claro.png) | [escuro](img/telas/celular-inicio-escuro.png), [menu aberto](img/telas/celular-menu-escuro.png) |
| Linha do tempo | [escuro](img/telas/desktop-linha-do-tempo-escuro.png) | [claro](img/telas/celular-linha-do-tempo-claro.png) |
| Período | [escuro](img/telas/desktop-periodo-escuro.png) | — |
| Verbete com interativo | [máquina de Turing](img/telas/desktop-verbete-interativo-escuro.png), [Pix, claro](img/telas/desktop-verbete-pix-claro.png) | [Unix](img/telas/celular-verbete-escuro.png) |
| Busca, percursos, uso | [busca](img/telas/desktop-busca-escuro.png), [percursos](img/telas/desktop-percursos-escuro.png), [uso](img/telas/desktop-uso-escuro.png) | [instalação](img/telas/celular-instalar-escuro.png) |

Mapa de telas implementado (equivale à arquitetura de informação do protótipo):

```mermaid
flowchart TB
    H[Início] --> LT[Linha do tempo]
    H --> EX[Percursos guiados]
    H --> BR[Software no Brasil]
    LT --> P[Período] --> E[Verbete]
    EX --> X[Percurso] --> E
    E --> E2[Verbete relacionado]
    E --> PE[Personagem] --> E
    E --> TE[Tecnologia] --> E
    H -.-> B[Busca] --> E
    H -.-> F[Referências]
    H -.-> U[Uso do museu]
    H -.-> S[Sobre e instalação]
```

## 4. Heurísticas de Nielsen aplicadas

| # | Heurística | Onde aparece no museu |
| --- | --- | --- |
| H1 | Visibilidade do estado do sistema | Mensagem "Carregando…" (anunciada a leitores de tela) em todas as páginas; avisos de sem conexão, conexão restabelecida e nova versão; item ativo marcado no menu e na barra inferior |
| H2 | Correspondência com o mundo real | Linguagem de museu (períodos, percursos, verbetes, acervo); datas como os historiadores escrevem ("cerca de 1843", "1942–1945") |
| H3 | Controle e liberdade | Voltar do navegador funciona em todas as telas; menu fecha com Esc, com toque fora (véu) ou com o próprio botão; tema alternável a qualquer momento |
| H4 | Consistência e padrões | Mesmo cartão de evento em todas as listas; cores fixas por período; barra inferior no padrão dos apps de celular |
| H5 | Prevenção de erros | Busca ignora acentos e maiúsculas; endereços inexistentes levam a uma página com caminho de volta ao início; alvos de toque com pelo menos 44 px |
| H6 | Reconhecer em vez de lembrar | Anterior e próximo no fim de cada verbete; relacionados, personagens e tecnologias visíveis na ficha; sumário com as seções |
| H7 | Flexibilidade e eficiência | Busca global com Ctrl+K; atalhos do app instalado (Linha do tempo, Software no Brasil, Percursos); links diretos para cada seção |
| H8 | Estética e design minimalista | Cabeçalho de uma linha no celular; menu secundário recolhido em "Mais"; texto em colunas de leitura confortável |
| H9 | Ajudar a reconhecer, diagnosticar e corrigir erros | Mensagens que dizem o que houve e o que fazer: sem conexão, servidor fora do ar, conteúdo não encontrado |
| H10 | Ajuda e documentação | Página Sobre com instruções de instalação para Android e iPhone e com o que funciona sem internet; Swagger para quem usa a API |

## 5. Avaliação heurística

Avaliação registrada em 28/11/2026, percorrendo o museu em emulação de celular (320 a 430 px), tablet (768 px) e desktop (1440 px), com apoio dos scripts de verificação e de ferramenta de inteligência artificial ([declaracao-uso-ia.md](declaracao-uso-ia.md)). Quais integrantes conduziram e revisaram a avaliação deve ser confirmado pela equipe antes da entrega. Gravidade na escala de Nielsen: 0 (não é problema) a 4 (catástrofe).

| # | Problema encontrado | Heurística violada | Gravidade | Melhoria aplicada |
| --- | --- | --- | --- | --- |
| 1 | No celular, o cabeçalho quebrava em duas linhas (marca, busca, tema e menu disputando 320 px), empurrando o conteúdo para baixo | H8, H4 | 3 | Barra de navegação inferior com Início, Linha do tempo, Buscar, Percursos e Mais; cabeçalho de uma linha |
| 2 | O sumário do verbete aparecia no fim da página no celular, depois do texto que ele deveria resumir | H6, H7 | 3 | Sumário recolhível "Nesta página" no topo do verbete; fecha sozinho ao escolher uma seção |
| 3 | Vários alvos de toque menores que 44 px: links do sumário, chips da ficha, botão de alternar, botões da máquina de Turing (40 px), abas dos diagramas (37 px), palavras do interativo de atenção (33 px de largura) | H5 | 2 | Altura e largura mínimas de 2,75 rem quando o ponteiro é de toque (`@media (pointer: coarse)`), sem mudar o desktop |
| 4 | "Uso do museu" e "Referências" só apareciam no rodapé | H6 | 2 | Itens no menu "Mais" |
| 5 | Sem internet, a mensagem era "Não foi possível falar com o servidor", que culpa o servidor e não diz o que fazer | H9, H1 | 3 | Mensagem própria para falta de conexão, explicando que as páginas já visitadas continuam disponíveis; aviso discreto de sem conexão e de conexão restabelecida |
| 6 | O menu aberto no celular não tinha como ser fechado tocando fora nem pela tecla Esc | H3 | 2 | Véu escuro que fecha ao toque; Esc fecha o menu |
| 7 | Uma versão nova publicada só aparecia se o visitante recarregasse por conta própria | H1 | 1 | Aviso "Há uma versão nova do museu" com botão Atualizar |
| 8 | No iPhone não existe convite automático de instalação, e o visitante não teria como descobrir que o museu pode virar app | H10 | 2 | Item "Instalar no iPhone" no menu e passo a passo na página Sobre |
| 9 | Efeitos de passar o mouse (hover) não têm equivalente no toque | H4 | 1 | Estados de foco e de toque visíveis; nada depende só de hover |
| 10 | No tema claro, o ano do período Primórdios, na régua da página inicial, tinha contraste abaixo de 4,5:1 (WCAG 1.4.3), encontrado pelo axe-core | H8 (legibilidade) | 2 | Cor do período escurecida para `#7f5f33` no tema claro (4,7:1 ou mais sobre os fundos claros) |
| 11 | O nome acessível do botão de busca ("Buscar no museu") e dos botões das etapas do Pix não continha o texto visível (WCAG 2.5.3): quem usa comando de voz diz o que vê e o comando falha | H4 | 2 | Nome acessível passou a começar pelo texto visível; atalho anunciado com `aria-keyshortcuts` |
| 12 | Links para uma seção (`#instalar`, por exemplo) paravam com o título escondido atrás do cabeçalho fixo | H1 | 1 | Deslocamento de 88 px na rolagem para âncoras |

Problemas 1 a 9 foram verificados novamente depois das correções pelo script de responsividade (0 falhas) e por capturas de tela. Uma nova rodada, idealmente com usuários reais (seção 1), deve confirmar se as correções resolveram os problemas na prática.

## 6. Acessibilidade

### Revisão automática (28/11/2026, repetida em 03/12/2026)

O script `scripts/auditar-acessibilidade.mjs` roda o axe-core 4.14 com as regras WCAG 2.0, 2.1 e 2.2, níveis A e AA, em 13 telas (início, linha do tempo, período, dois verbetes, personagens, tecnologias, percursos, busca, referências, uso, sobre e página inexistente), no computador e no celular, nos temas claro e escuro: 52 combinações.

| Rodada | Resultado |
| --- | --- |
| Antes das correções | 2 regras violadas: contraste do ano de Primórdios no tema claro (página inicial) e nome acessível diferente do texto visível no botão de busca e nas etapas do Pix (problemas 10 e 11 da seção 5) |
| Depois das correções | **0 violações** nas 52 combinações (confirmado de novo em 03/12/2026) |

O mesmo script percorre os 12 primeiros elementos com a tecla Tab em cada tela e confere se o foco tem destaque visível: nenhum problema encontrado. Uma rodada extra com as regras de boas práticas do axe-core, em seis telas, também não apontou problemas.

### Revisão complementar (03/12/2026)

O script `scripts/revisar-acessibilidade.mjs` confere o que o axe-core não cobre ou deixa "para revisar", nas mesmas 13 telas, no computador e no celular. Encontrou 3 problemas, todos corrigidos:

| # | Problema | Critério WCAG | Correção |
| --- | --- | --- | --- |
| 13 | `/tecnologias` e `/exposicoes` saltavam de `h1` para `h3` | 1.3.1 Informações e relações | Título de seção `h2` visível só para leitores de tela |
| 14 | Tema claro: no item selecionado da faixa de períodos da página inicial, o ano e a contagem tinham contraste de 4,19:1 e 4,23:1 | 1.4.3 Contraste mínimo (4,5:1) | Cores escurecidas só nesse estado: 4,8:1 ou mais |
| 15 | No celular, os links de período da página inicial eram anunciados só pelo ano ("1950") | 2.4.4 Finalidade do link | O nome do período sai da tela, mas fica dentro do link ("1950 Fundação") |

Também conferidos, sem problemas: idioma, um `h1` por tela, marcos de página, link de pular funcionando, percurso completo com Tab sem armadilha e com foco visível, alvos de toque de 24 px (critério 2.5.8, com as exceções previstas), contraste da barra inferior e do brilho dos cartões. Detalhes em [testes.md](testes.md), seção 4.4.

Ferramentas automáticas encontram só parte das barreiras. Os resultados acima **não substituem** teste com pessoas nem verificação com leitor de tela real.

### O que está implementado

- Idioma da página declarado (`lang="pt-BR"`), título próprio em cada tela e um único título principal (`h1`) por página.
- Link "Pular para o conteúdo" como primeiro item da página.
- Contraste: os dois temas atendem ao mínimo de 4,5:1 para texto (conferido pelo axe-core e pela revisão complementar); o tema claro também serve para projetor.
- Navegação por teclado: foco visível em todos os controles (`:focus-visible` com contorno de 3 px); menu e busca operáveis só com teclado; Esc fecha o menu.
- Leitores de tela: imagens com texto alternativo vindo da planilha; ícones decorativos ocultos (`aria-hidden`); avisos com `role="status"` e `aria-live="polite"`; botão do menu com `aria-expanded`; links externos avisam que abrem em nova aba.
- Movimento: animações respeitam `prefers-reduced-motion`.
- Toque: alvos de pelo menos 44 × 44 px em telas de toque (WCAG 2.5.5), conferidos por `scripts/testar-responsividade.mjs`.

### Pendente (depende de execução externa)

- **Verificação com leitor de tela real** (NVDA, TalkBack ou VoiceOver): não realizada. Nenhum leitor de tela estava disponível no ambiente usado nas verificações automáticas. A árvore de acessibilidade do Chromium (nomes e papéis entregues aos leitores) foi conferida, mas ninguém ouviu a fala. Roteiro e checklist prontos em [pesquisa/leitor-de-tela.md](pesquisa/leitor-de-tela.md).
- **Teste com zoom de 200%** e com fonte grande do sistema no celular: incluído no mesmo checklist (item 17).
