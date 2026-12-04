::: {custom-style="Capa"}
**FACULDADE SENAI FATESG**

**CURSO DE ENGENHARIA DE SOFTWARE**

**INTERAÇÃO HUMANO-COMPUTADOR**

&nbsp;

&nbsp;

CHRISTIAN AMSBERG JANNER

LUCCA LOPES ARAÚJO

LUCAS VALADARES

&nbsp;

**MUSEU DO SOFTWARE: PROJETO DE INTERAÇÃO**

Do público-alvo às melhorias feitas a partir da avaliação heurística

&nbsp;

&nbsp;

&nbsp;

&nbsp;

&nbsp;

&nbsp;

Goiânia

2026
:::

```{=openxml}
<w:p><w:r><w:br w:type="page"/></w:r></w:p>
```

::: {custom-style="Capa"}
CHRISTIAN AMSBERG JANNER

LUCCA LOPES ARAÚJO

LUCAS VALADARES

&nbsp;

**MUSEU DO SOFTWARE: PROJETO DE INTERAÇÃO**

Do público-alvo às melhorias feitas a partir da avaliação heurística

&nbsp;
:::

::: {custom-style="Natureza"}
Trabalho apresentado à disciplina de Interação Humano-Computador do curso de Engenharia de Software da Faculdade SENAI FATESG, como parte do Projeto Integrador 2026/2.

Professor da disciplina: Jonatas Edward Dias De Oliveira

Professora líder do Projeto Integrador: Carmen Cecilia Centeno da Silva
:::

::: {custom-style="Capa"}
&nbsp;

&nbsp;

&nbsp;

Goiânia

2026
:::

```{=openxml}
<w:p><w:r><w:br w:type="page"/></w:r></w:p>
```

```{=openxml}
<w:p><w:pPr><w:jc w:val="center"/></w:pPr><w:r><w:rPr><w:b/></w:rPr><w:t>SUMÁRIO</w:t></w:r></w:p>
<w:p><w:r><w:fldChar w:fldCharType="begin" w:dirty="true"/></w:r><w:r><w:instrText xml:space="preserve"> TOC \o "1-2" \h \z \u </w:instrText></w:r><w:r><w:fldChar w:fldCharType="separate"/></w:r><w:r><w:t>Atualize este campo para gerar o sumário.</w:t></w:r><w:r><w:fldChar w:fldCharType="end"/></w:r></w:p>
```

```{=openxml}
<w:p><w:r><w:br w:type="page"/></w:r></w:p>
```

# Introdução

O enunciado pede que o grupo documente o projeto de interação da solução, da definição do público-alvo até as melhorias feitas a partir da avaliação heurística. A solução da equipe é a Abordagem 1, Museu Web Responsivo: o Museu do Software, um museu virtual sobre a história do software, com linha do tempo por períodos, verbetes com fontes, percursos guiados, destaques brasileiros e interativos que mostram como algumas tecnologias funcionam. O mesmo aplicativo funciona no navegador do computador e pode ser instalado no celular como PWA.

Este documento reúne o que está espalhado pela documentação do repositório (`docs/ihc.md`, `docs/identidade-visual.md`, `docs/personas.md` e `docs/testes.md`) e liga cada parte aos dez critérios de avaliação da disciplina (seção 11). A usabilidade é entendida como na ISO 9241-11: o quanto usuários específicos alcançam objetivos específicos com eficácia, eficiência e satisfação, num contexto de uso específico.

Três avisos valem para o documento inteiro:

- **Não houve teste com usuários** até a data deste documento. Nenhum resultado aqui vem de participantes.
- **Não há protótipo anterior à implementação.** A ausência está registrada na seção 4; nada foi criado depois para parecer anterior.
- As capturas de tela mostram **o aplicativo atual**, não um protótipo.

# Público-alvo

| Grupo | Necessidade principal | Contexto de uso | Consequência no projeto |
| --- | --- | --- | --- |
| Estudantes de computação (graduação e técnico) | Entender a origem dos conceitos que veem nas disciplinas | Celular, no deslocamento ou entre aulas; computador em casa | Verbetes ligam conceito, pessoa e tecnologia; interativos explicam o funcionamento (máquina de Turing, JVM, recursão, atenção) |
| Professores | Material confiável para mostrar em aula | Projetor da sala; computador | Fontes em cada verbete, referências em ABNT, percursos guiados, tema claro que funciona no projetor |
| Visitantes curiosos | Navegar sem saber por onde começar | Celular, às vezes com internet instável | Linha do tempo por períodos, destaques brasileiros, busca global, páginas já visitadas disponíveis sem internet |

Os grupos foram detalhados em três proto-personas (`docs/personas.md`): uma estudante, um professor e um visitante mais velho. Elas são **hipóteses de projeto**, apoiadas em dados públicos sobre acesso à internet no Brasil (por exemplo, a pesquisa TIC Domicílios 2025 indica que 65% dos usuários de internet acessaram a rede apenas pelo celular), mas **não foram validadas com entrevistas**. O roteiro das entrevistas está pronto em `docs/pesquisa/entrevistas-personas.md` e ainda não foi aplicado.

O dado sobre o celular pesou na decisão de projetar primeiro para telas pequenas e de fazer o museu funcionar como aplicativo instalável.

# Requisitos de interação

Requisitos definidos pela equipe a partir dos objetivos do museu e do público-alvo. Cada um aparece depois como decisão de interface (seção 5) e foi conferido por verificação automática (seção 7).

| # | Requisito | Motivo |
| --- | -------------------- | -------------- |
| RI1 | Chegar a qualquer verbete em poucos toques, por três caminhos: linha do tempo, percursos e busca | Visitantes que não sabem por onde começar e estudantes que procuram um assunto |
| RI2 | Mostrar sempre onde o visitante está e o que o sistema está fazendo (carregando, sem conexão, versão nova) | Internet instável no celular |
| RI3 | Permitir voltar e sair de qualquer estado (menu aberto, busca, interativo) | Liberdade de exploração sem medo de se perder |
| RI4 | Funcionar sem rolagem horizontal de 320 px a 1440 px | Celulares pequenos até monitores de sala |
| RI5 | Alvos de toque de pelo menos 44 × 44 px em telas de toque | Uso com o dedo, inclusive por pessoas com menos precisão motora |
| RI6 | Texto com contraste mínimo de 4,5:1 nos dois temas | Leitura no celular sob luz forte e no projetor |
| RI7 | Uso completo pelo teclado, com foco visível | Acessibilidade e uso em aula no computador |
| RI8 | Mensagens de erro que digam o que aconteceu e o que fazer | Não deixar o visitante sem saída |
| RI9 | Mesmos componentes e cores com o mesmo significado em todas as telas | Aprender uma tela e reconhecer as outras |

# Protótipo

O critério 2 pede um protótipo de interface, em papel ou digital, criado antes da implementação. **Esse protótipo não existe.** Em 28/11/2026 e de novo em 03/12/2026, o repositório (inclusive todo o histórico de commits) e a pasta de projetos foram revistos em busca de esboços, wireframes ou arquivos de ferramentas de design, e nada foi encontrado. A estrutura de telas foi definida por escrito no escopo (`docs/escopo.md`) e evoluiu direto no código.

A equipe decidiu não criar um protótipo agora: ele não seria anterior à implementação e apresentá-lo assim seria falso. Se algum integrante tiver esboços em papel da fase inicial, eles podem ser fotografados e anexados.

Para registrar a solução, a estrutura de telas implementada está descrita abaixo, junto com capturas das telas atuais (seção 5).

| Tela | Chega-se por | Leva a |
| --- | --- | --- |
| Início | Abertura do site ou do app | Linha do tempo, períodos, percursos, destaques brasileiros, busca |
| Linha do tempo | Início, barra inferior, atalho do app | Período, verbete |
| Período | Início, linha do tempo | Verbete |
| Percursos guiados | Início, barra inferior | Percurso, verbete |
| Verbete | Linha do tempo, período, percurso, busca, outro verbete | Verbete anterior e próximo, relacionados, personagens, tecnologias |
| Personagem e tecnologia | Ficha do verbete | Verbetes ligados |
| Busca | Botão no cabeçalho ou barra inferior, Ctrl+K | Verbete, personagem, tecnologia |
| Referências, Uso do museu, Sobre | Menu "Mais" e rodapé | Início |

# Decisões de interface

## Navegação

No computador e no tablet, o cabeçalho tem o menu completo. No celular, o cabeçalho tem uma linha só (marca, busca, tema) e a navegação principal vai para uma barra fixa na parte de baixo da tela, no padrão dos aplicativos de celular: Início, Linha do tempo, Buscar, Percursos e Mais. O item atual fica marcado. O menu "Mais" sobe da barra inferior com um véu escuro atrás e fecha com toque fora, com Esc ou com o próprio botão.

Cada verbete termina com links para o anterior e o próximo da linha do tempo, e a ficha lateral mostra relacionados, personagens e tecnologias. No celular, a ficha vira um sumário recolhível no topo ("Nesta página").

![Página inicial no celular (390 px), tema escuro, com a barra de navegação inferior. Captura do aplicativo atual, feita em 28/11/2026.](img/celular-inicio-escuro.png){width=32%}

![Menu "Mais" aberto no celular, com o véu escuro que fecha o menu ao toque. Captura do aplicativo atual.](img/celular-menu-escuro.png){width=32%}

## Consistência visual

Cores, fontes e componentes são definidos uma única vez em `app/src/styles/_tokens.scss` e usados em todas as telas.

- **Cores:** dois temas com a mesma estrutura. O escuro ("arquivo digital") usa fundo `#0a0e13`, texto `#e8eef2` e acento verde-água `#65dcc5`. O claro ("museu editorial") usa fundo `#f3f0ea`, texto `#23262b` e acento `#2f6a62`. Cada um dos cinco períodos históricos tem uma cor fixa, repetida em cartões, ícones, linha do tempo e diagramas.
- **Tipografia:** Fraunces nos títulos, Inter no texto, JetBrains Mono em datas, código e no símbolo `{ ▮ }`. As fontes são servidas pelo próprio app e funcionam sem internet.
- **Componentes:** o mesmo cartão de evento em todas as listas; botões em formato de pílula; foco do teclado com contorno de 3 px.

![Página inicial no computador (1440 px), tema claro. Captura do aplicativo atual.](img/desktop-inicio-claro.png){width=85%}

## Feedback ao visitante

| Situação | Resposta da interface | Onde está no código |
| --- | --- | --- |
| Conteúdo carregando | "Carregando…", anunciado a leitores de tela (`role="status"`) | `app/src/app/shared/carga.ts` |
| Falha ao buscar dados | Mensagem que diz o que houve e o que fazer; sem conexão, explica que as páginas já visitadas continuam disponíveis | `app/src/app/core/estado.ts` |
| Perda e volta da conexão | Aviso discreto de sem conexão e de conexão restabelecida | `app/src/app/shared/avisos-pwa.ts` |
| Versão nova publicada | Aviso "Há uma versão nova do museu" com botão Atualizar | `avisos-pwa.ts` |
| Resultado da busca | Contagem de resultados anunciada (`aria-live="polite"`) | `busca-global.ts` |
| Passo de um interativo | Texto explicativo que muda a cada passo, anunciado a leitores de tela | Componentes em `app/src/app/shared/` |
| Página inexistente | Página própria com caminho de volta ao início | Rota coringa |

## Tamanho e disposição em cada dispositivo

O layout foi pensado primeiro para celular e testado em sete larguras: 320, 375, 390 e 430 px (celulares), 768 px (tablet), 1024 px (notebook) e 1440 px (desktop).

- Texto em colunas de leitura confortável (largura máxima de conteúdo de 74 rem).
- Em telas de toque, todo controle tem pelo menos 44 × 44 px (`@media (pointer: coarse)`), sem mudar o tamanho no desktop.
- No celular, o layout respeita o entalhe e a barra de gestos (`env(safe-area-inset-*)`).

![Verbete com interativo (máquina de Turing) no computador, tema escuro. Captura do aplicativo atual.](img/desktop-verbete-interativo-escuro.png){width=85%}

## Atenção e legibilidade

- A hierarquia de títulos é única por tela (um `h1`), com títulos em Fraunces maiores e de peso diferente do texto.
- O acento verde-água no tema escuro e o âmbar `#ffb86b` (destaques históricos e foco) chamam a atenção para links e para o que está selecionado.
- Os dois temas atendem ao contraste mínimo de 4,5:1 para texto, conferido pelo axe-core e por revisão própria (seção 10).
- As animações respeitam a preferência do sistema por menos movimento (`prefers-reduced-motion`).

# Heurísticas de Nielsen aplicadas

| # | Heurística | Decisão concreta no museu |
| --- | ---------- | ------------------------------ |
| H1 | Visibilidade do estado do sistema | "Carregando…" em todas as páginas; avisos de sem conexão, conexão restabelecida e versão nova; item ativo marcado no menu e na barra inferior |
| H2 | Correspondência com o mundo real | Linguagem de museu (períodos, percursos, verbetes, acervo); datas escritas como os historiadores escrevem ("cerca de 1843", "1942–1945") |
| H3 | Controle e liberdade | Voltar do navegador funciona em todas as telas; menu fecha com Esc, toque fora ou o próprio botão; tema alternável a qualquer momento |
| H4 | Consistência e padrões | Mesmo cartão de evento em todas as listas; cores fixas por período; barra inferior no padrão dos apps de celular |
| H5 | Prevenção de erros | Busca ignora acentos e maiúsculas; endereço inexistente leva a página com caminho de volta; alvos de toque com pelo menos 44 px |
| H6 | Reconhecer em vez de lembrar | Anterior e próximo no fim de cada verbete; relacionados, personagens e tecnologias visíveis na ficha; sumário das seções |
| H7 | Flexibilidade e eficiência | Busca global com Ctrl+K; atalhos do app instalado (Linha do tempo, Software no Brasil, Percursos); links diretos para cada seção |
| H8 | Estética e design minimalista | Cabeçalho de uma linha no celular; menu secundário recolhido em "Mais"; texto em colunas de leitura |
| H9 | Ajudar a reconhecer, diagnosticar e corrigir erros | Mensagens que dizem o que houve e o que fazer: sem conexão, servidor fora do ar, conteúdo não encontrado |
| H10 | Ajuda e documentação | Página Sobre com instruções de instalação para Android e iPhone e com o que funciona sem internet |

# Avaliações realizadas

Os tipos de avaliação são diferentes e não devem ser confundidos. A tabela mostra o que foi feito e o que não foi.

| Tipo | O que verifica | Situação | Data e ambiente |
| --- | --- | --- | --- |
| Avaliação heurística | Problemas de usabilidade à luz das 10 heurísticas, com gravidade | **Realizada** (seção 8) | 28/11/2026; emulação de celular (320 a 430 px), tablet (768 px) e desktop (1440 px), com apoio de scripts e de ferramenta de inteligência artificial |
| Verificação automática de responsividade | Rolagem horizontal e alvos de toque em 86 páginas e 7 larguras | **Realizada**: 0 falhas depois das correções | 03/12/2026; Chromium emulando toque, ambiente Linux |
| Verificação automática de acessibilidade (axe-core 4.14) | Regras WCAG 2.0, 2.1 e 2.2, níveis A e AA, em 52 combinações de tela, dispositivo e tema | **Realizada**: 0 violações depois das correções | 28/11/2026, repetida em 03/12/2026 |
| Revisão complementar de acessibilidade | Itens que o axe-core não cobre (ordem dos títulos, contraste em estados, nome dos links, percurso com Tab) | **Realizada**: 3 problemas, todos corrigidos | 03/12/2026 |
| Teste de usabilidade com usuários | Eficácia, eficiência e satisfação com tarefas reais | **Não realizado**. Roteiro pronto em `docs/pesquisa/teste-usabilidade.md` (dez tarefas, questionário SUS) | — |
| Verificação com leitor de tela real | O que uma pessoa ouve no NVDA, TalkBack ou VoiceOver | **Não realizada**. Checklist pronto em `docs/pesquisa/leitor-de-tela.md` | — |

Quais integrantes conduziram e revisaram a avaliação heurística deve ser confirmado pela equipe antes da entrega.

# Avaliação heurística: problemas e gravidade

Gravidade na escala de Nielsen: 0 (não é problema), 1 (cosmético), 2 (pequeno), 3 (grande) e 4 (catástrofe).

| # | Problema encontrado | Heurística violada | Gravidade |
| -- | ------------------------------ | ------- | ----- |
| 1 | No celular, o cabeçalho quebrava em duas linhas (marca, busca, tema e menu disputando 320 px) e empurrava o conteúdo para baixo | H8, H4 | 3 |
| 2 | O sumário do verbete aparecia no fim da página no celular, depois do texto que deveria resumir | H6, H7 | 3 |
| 3 | Vários alvos de toque menores que 44 px: links do sumário, chips da ficha, botão de alternar, botões da máquina de Turing (40 px), abas dos diagramas (37 px), palavras do interativo de atenção (33 px de largura) | H5 | 2 |
| 4 | "Uso do museu" e "Referências" só apareciam no rodapé | H6 | 2 |
| 5 | Sem internet, a mensagem era "Não foi possível falar com o servidor": culpava o servidor e não dizia o que fazer | H9, H1 | 3 |
| 6 | O menu aberto no celular não fechava com toque fora nem com Esc | H3 | 2 |
| 7 | Uma versão nova só aparecia se o visitante recarregasse por conta própria | H1 | 1 |
| 8 | No iPhone não há convite automático de instalação, e o visitante não teria como saber que o museu pode virar app | H10 | 2 |
| 9 | Efeitos de passar o mouse não tinham equivalente no toque | H4 | 1 |
| 10 | No tema claro, o ano do período Primórdios na régua da página inicial tinha contraste abaixo de 4,5:1 (encontrado pelo axe-core) | H8 (legibilidade) | 2 |
| 11 | O nome acessível do botão de busca e dos botões das etapas do Pix não continha o texto visível: quem usa comando de voz diz o que vê e o comando falha | H4 | 2 |
| 12 | Links para uma seção paravam com o título escondido atrás do cabeçalho fixo | H1 | 1 |

Resumo: 3 problemas de gravidade 3, 6 de gravidade 2 e 3 de gravidade 1. Nenhum de gravidade 4.

# Melhorias aplicadas e evidências

| # | Antes | Depois | Evidência da correção |
| -- | ---------- | -------------- | -------------- |
| 1 | Cabeçalho em duas linhas no celular | Cabeçalho de uma linha e barra de navegação inferior | Capturas de tela (seção 5); script de responsividade sem falhas em 320 px |
| 2 | Sumário no fim do verbete | Sumário recolhível "Nesta página" no topo, que fecha ao escolher uma seção | Captura `celular-verbete-escuro.png` |
| 3 | Alvos de 33 a 40 px | Mínimo de 2,75 rem (44 px) quando o ponteiro é de toque | `scripts/testar-responsividade.py`: 0 falhas em 7 larguras × 86 páginas |
| 4 | Itens só no rodapé | Itens também no menu "Mais" | Captura `celular-menu-escuro.png` |
| 5 | Mensagem que culpava o servidor | Mensagem própria para falta de conexão e avisos de queda e volta da rede | Componentes `carga.ts` e `avisos-pwa.ts` |
| 6 | Menu sem saída | Véu que fecha ao toque; Esc fecha o menu | Captura `celular-menu-escuro.png`; percurso com teclado da revisão complementar |
| 7 | Atualização silenciosa | Aviso "Há uma versão nova do museu" com botão Atualizar | `avisos-pwa.ts` |
| 8 | Instalação no iPhone invisível | Item "Instalar no iPhone" no menu e passo a passo na página Sobre | Captura `celular-instalar-escuro.png` (em `docs/img/telas`) |
| 9 | Estados só com mouse | Estados de foco e de toque visíveis | Auditoria de foco do script de acessibilidade |
| 10 | Contraste abaixo de 4,5:1 | Cor do período escurecida para `#7f5f33` no tema claro (4,7:1 ou mais) | axe-core: 0 violações em 52 combinações |
| 11 | Nome acessível diferente do texto visível | Nome começa pelo texto visível; atalho anunciado com `aria-keyshortcuts` | axe-core: 0 violações |
| 12 | Título escondido sob o cabeçalho | Deslocamento de 88 px na rolagem para âncoras | Conferência manual dos links internos |

Os problemas 1 a 9 foram verificados novamente depois das correções pelo script de responsividade e por capturas de tela. Essas verificações mostram que as correções estão no aplicativo; **não mostram** que resolveram o problema para pessoas reais, o que depende do teste de usabilidade.

![Verbete no celular, com o sumário recolhível "Nesta página" no topo (melhoria do problema 2). Captura do aplicativo atual.](img/celular-verbete-escuro.png){width=32%}

# Acessibilidade complementar

A revisão complementar de 03/12/2026 (`scripts/revisar-acessibilidade.py`) encontrou mais três problemas que o axe-core não aponta, todos corrigidos:

| # | Problema | Critério WCAG | Correção |
| -- | -------------- | -------- | ------------ |
| 13 | As páginas de tecnologias e de percursos saltavam de `h1` para `h3` | 1.3.1 Informações e relações | Título de seção `h2` visível só para leitores de tela |
| 14 | No tema claro, o item selecionado da faixa de períodos tinha contraste de 4,19:1 e 4,23:1 | 1.4.3 Contraste mínimo | Cores escurecidas nesse estado: 4,8:1 ou mais |
| 15 | No celular, os links de período eram anunciados só pelo ano ("1950") | 2.4.4 Finalidade do link | O nome do período fica dentro do link, fora da tela ("1950 Fundação") |

Também estão implementados: idioma declarado (`pt-BR`), link "Pular para o conteúdo", foco visível em todos os controles, menu e busca operáveis só pelo teclado, imagens com texto alternativo e ícones decorativos ocultos dos leitores de tela.

Ferramentas automáticas encontram só parte das barreiras. Os resultados acima não substituem teste com pessoas nem verificação com leitor de tela real.

# Critérios de avaliação

| Critério | Situação | Evidência |
| -------------- | ------- | -------------------- |
| 1. Público-alvo identificado e descrito claramente | Atendido | Seção 2; `docs/personas.md` (proto-personas, não validadas) |
| 2. Protótipo de interface criado antes da implementação | **Não atendido** | Ausência registrada na seção 4; nenhum protótipo foi criado depois |
| 3. Interface segue as heurísticas de Nielsen | Atendido | Seção 6, com uma decisão concreta por heurística |
| 4. Navegação lógica e intuitiva | Atendido, com ressalva | Estrutura de telas (seção 4) e navegação (seção 5.1). "Intuitiva" só pode ser confirmada com usuários, e o teste não foi feito |
| 5. Elementos visuais consistentes | Atendido | Seção 5.2; tokens em `_tokens.scss`; `docs/identidade-visual.md` |
| 6. Feedback visual ou textual para as ações | Atendido | Tabela da seção 5.3 |
| 7. Botões e textos adequados a smartphone, tablet e computador | Atendido | Seção 5.4; responsividade com 0 falhas em 7 larguras × 86 páginas (03/12/2026, emulação) |
| 8. Elementos guiam a atenção e os textos são legíveis | Atendido | Seção 5.5; axe-core com 0 violações de contraste; revisão complementar |
| 9. Avaliação heurística registrada, com problemas e heurísticas violadas | Atendido | Seção 8: 12 problemas, heurística violada e gravidade de cada um. Autoria da avaliação a confirmar pela equipe |
| 10. Melhorias aplicadas com base na avaliação | Atendido | Seção 9: antes, depois e evidência de cada correção |

# Limitações

- Não há protótipo anterior à implementação (critério 2).
- Não houve teste de usabilidade com usuários. Eficácia, eficiência e satisfação não foram medidas.
- As personas não foram validadas com entrevistas.
- Não houve verificação com leitor de tela real nem teste com zoom de 200% e fonte grande no celular.
- A responsividade foi verificada em emulação no Chromium; o teste em celular físico depende de um integrante (procedimento em `docs/mobile-pwa.md`).
- A avaliação heurística teve apoio de ferramenta de inteligência artificial; quem a conduziu e revisou deve ser confirmado pela equipe.

# Referências

INTERNATIONAL ORGANIZATION FOR STANDARDIZATION. **ISO 9241-11:2018**: Ergonomics of human-system interaction — Part 11: Usability: Definitions and concepts. Genebra: ISO, 2018.

NIELSEN, Jakob. **10 usability heuristics for user interface design**. Nielsen Norman Group, 1994. Disponível em: <https://www.nngroup.com/articles/ten-usability-heuristics/>. Acesso em: 4 dez. 2026.

NIELSEN, Jakob. **Severity ratings for usability problems**. Nielsen Norman Group, 1994. Disponível em: <https://www.nngroup.com/articles/how-to-rate-the-severity-of-usability-problems/>. Acesso em: 4 dez. 2026.

W3C. **Web Content Accessibility Guidelines (WCAG) 2.2**. W3C Recommendation, 2023. Disponível em: <https://www.w3.org/TR/WCAG22/>. Acesso em: 4 dez. 2026.
