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

> **Limite honesto:** até 28/11/2026 não foi feito teste com usuários. As medidas acima são o plano de medição. Os registros de interação da API (`/api/estatisticas`) mostram o uso real do museu, mas não substituem um teste de usabilidade com tarefas definidas.

Roteiro sugerido para um teste rápido com 3 a 5 colegas (cerca de 10 minutos cada): (1) encontrar o verbete do Pix; (2) descobrir qual linguagem brasileira aparece no período Expansão; (3) abrir um percurso guiado e chegar ao terceiro item; (4) no celular, instalar o app e abrir um verbete já visitado sem internet. Anotar conclusão, tempo e comentários.

## 2. Público-alvo

| Grupo | Necessidade principal | Consequência no projeto |
| --- | --- | --- |
| Estudantes de computação (graduação e técnico) | Contexto histórico para conceitos que veem nas disciplinas | Verbetes ligam conceito, pessoa e tecnologia; interativos explicam o funcionamento (máquina de Turing, JVM, recursão, atenção) |
| Professores | Material confiável para mostrar em aula | Fontes em cada verbete, referências em ABNT, percursos guiados, modo projetor (tema claro) |
| Visitantes curiosos | Navegar sem saber por onde começar | Linha do tempo por períodos, destaques brasileiros, busca global |

As personas que detalham esses grupos estão em [personas.md](personas.md). Elas são hipóteses de projeto, não resultado de pesquisa com usuários.

## 3. Protótipo

O PDF pede um protótipo antes da implementação. **Não há protótipo registrado neste repositório.** A estrutura de telas foi definida no escopo ([escopo.md](escopo.md), seção "Museu web") e evoluiu direto no código. Se houver esboços em papel ou em ferramenta de design, eles devem ser anexados aqui antes da entrega.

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

Avaliação feita em 28/11/2026 pelo desenvolvedor, percorrendo o museu em emulação de celular (320 a 430 px), tablet (768 px) e desktop (1440 px), com apoio dos scripts de verificação. Gravidade na escala de Nielsen: 0 (não é problema) a 4 (catástrofe).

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

Problemas 1 a 9 foram verificados novamente depois das correções pelo script de responsividade (0 falhas) e por capturas de tela. Uma nova rodada, idealmente com usuários reais (seção 1), deve confirmar se as correções resolveram os problemas na prática.

## 6. Acessibilidade

- Contraste: os dois temas foram desenhados para leitura longa; o tema claro também serve para projetor.
- Navegação por teclado: foco visível em todos os controles (`:focus-visible` com contorno de 3 px); menu e busca operáveis só com teclado.
- Leitores de tela: imagens com texto alternativo vindo da planilha; avisos com `role="status"` e `aria-live="polite"`; botões só com ícone têm `aria-label`.
- Movimento: animações respeitam `prefers-reduced-motion`.
- Toque: alvos de pelo menos 44 × 44 px em telas de toque (WCAG 2.5.5), conferidos por script.
- Limitação: não houve auditoria com leitor de tela real (NVDA, TalkBack ou VoiceOver).
