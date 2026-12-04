# Personas

> **Atenção:** as personas abaixo são **hipóteses de projeto**. Não foram feitas entrevistas nem pesquisas com usuários do museu. Os nomes e as histórias são fictícios. Os dados de mercado citados na seção 1 são reais e servem só de contexto; eles não descrevem o público do museu diretamente. Antes de tratar as personas como validadas, elas precisam ser confirmadas com usuários reais (roteiro de entrevistas e ficha em [pesquisa/entrevistas-personas.md](pesquisa/entrevistas-personas.md), revisado em 03/12/2026 para não induzir respostas; nenhuma entrevista aplicada até essa data).

> Versão visual: `entregas/empreendedorismo/persona.pptx` (e `persona.pdf`), com a origem de cada característica marcada.

## Metodologia

As personas foram construídas como **personas provisórias** (*proto-personas*), a partir de três insumos:

1. o público-alvo definido no escopo do Projeto Integrador (estudantes, professores e visitantes);
2. dados públicos de pesquisas nacionais sobre acesso à internet e ensino superior (seção 1), usados como contexto;
3. a experiência dos integrantes da equipe como estudantes de Engenharia de Software.

Não houve entrevistas, questionários nem observação de usuários. Por isso, cada característica abaixo é uma hipótese a confirmar. A tabela mostra o que tem apoio em dado público e o que é suposição.

| Característica atribuída | Persona | Apoio |
| --- | --- | --- |
| Acessa a internet principalmente pelo celular | Larissa, Seu Antônio | Dado público (TIC Domicílios 2025), em nível nacional; não medido no público do museu |
| Estuda fora da sala de aula, em horários variados | Larissa | Indício indireto (EaD com 5,45 milhões das 10,6 milhões de matrículas, Censo da Educação Superior 2025; 38% dos usuários de internet estudaram por conta própria on-line, TIC Domicílios 2025); não medido |
| Tem plano de dados limitado | Larissa | Dado público em nível nacional (39% dos usuários de celular tiveram o pacote de dados esgotado nos três meses anteriores, TIC Domicílios 2025); não medido no público do museu |
| Precisa de fontes aceitas pelos professores | Larissa | Suposição (baseada na experiência da equipe) |
| Projeta conteúdo em aula e usaria percursos prontos | Prof. Marcos | Suposição |
| Tem dificuldade com alvos de toque pequenos | Seu Antônio | Suposição; critério de acessibilidade (WCAG 2.5.5), não pesquisa |
| Interessa-se pelas contribuições brasileiras | Seu Antônio | Suposição |
| Idade, profissão e histórias | Todas | Fictícias |

Para validar, aplique o roteiro de [pesquisa/entrevistas-personas.md](pesquisa/entrevistas-personas.md), que já traz a tabela de características a confirmar. Personas sem confirmação não devem ser apresentadas como resultado de pesquisa.

## 1. Dados públicos que sustentam as hipóteses

| Dado | Fonte | Consequência para o projeto |
| --- | --- | --- |
| 65% dos usuários de internet no Brasil acessaram a rede **apenas pelo celular** em 2025 (60% em 2024); nas classes D e E, 87% | Cetic.br / NIC.br, TIC Domicílios 2025 | O museu precisa funcionar bem no celular, não só no computador. Base da decisão pelo PWA ([mobile-pwa.md](mobile-pwa.md)) |
| O celular é usado por 99% de quem acessa a internet no país | Cetic.br, TIC Domicílios 2025 |
| 39% dos usuários de celular tiveram o pacote de dados esgotado pelo menos uma vez nos três meses anteriores à entrevista | Cetic.br, TIC Domicílios 2025 | Páginas já visitadas precisam abrir sem internet; o PWA guarda o que foi aberto |
| 38% dos usuários de internet estudaram on-line por conta própria e 17% fizeram cursos a distância | Cetic.br, TIC Domicílios 2025 | Há hábito de estudo autônomo pela internet, público do museu fora da sala de aula | Celular é o dispositivo comum a praticamente todos os visitantes |
| O ensino superior teve 10,6 milhões de matrículas em 2025: 5,45 milhões a distância, 5,12 milhões presenciais e cerca de 51 mil semipresenciais | Inep/MEC, Censo da Educação Superior 2025 (divulgado em 26/11/2026) | Muitos estudantes estudam fora da sala de aula, em horários e lugares variados; conteúdo acessível no celular e sem internet ajuda |

Referências:

- COMITÊ GESTOR DA INTERNET NO BRASIL. *Pesquisa sobre o uso das tecnologias de informação e comunicação nos domicílios brasileiros: TIC Domicílios 2025*: resumo executivo. São Paulo: CGI.br, 2026. Disponível em: https://cetic.br/pt/pesquisa/domicilios/. Acesso em: 4 dez. 2026. Coleta presencial entre março e setembro de 2025.
- AGÊNCIA GOV. Brasil tem recorde de estudantes na graduação. Brasília, 26 nov. 2026. Divulgação dos resultados do Censo da Educação Superior 2025 (Inep). Disponível em: https://agenciagov.ebc.com.br/noticias/202611/brasil-tem-recorde-de-estudantes-na-graduacao. Acesso em: 4 dez. 2026.
- ITATIAIA. Ensino superior no Brasil alcança recorde de 10,6 milhões de matrículas em 2025. 26 nov. 2026. Fonte dos números por modalidade. Disponível em: https://www.itatiaia.com.br/educacao/ensino-superior-no-brasil-alcanca-recorde-de-106-milhoes-de-matriculas-em-2025/. Acesso em: 4 dez. 2026.

Os números de 2025 substituem os usados na primeira versão (TIC Domicílios 2024 e Censo da Educação Superior 2023), conferidos de novo em 04/12/2026 nas fontes acima.

## 2. Persona principal: Larissa, estudante de computação

| | |
| --- | --- |
| Idade | 20 anos |
| Situação | 3º período de Engenharia de Software numa faculdade particular; trabalha meio período |
| Aparelho | Celular Android intermediário, com plano de dados limitado; usa o notebook da faculdade |
| Onde acessa | No ônibus, entre uma aula e outra, à noite em casa |

**Objetivos:** entender de onde vieram os conceitos das disciplinas (compiladores, sistemas operacionais, recursão); achar material com fonte para trabalhos.

**Frustrações:** artigos longos e em inglês; páginas que não abrem com sinal fraco; material sem referência que o professor não aceita.

**Como o museu atende:** verbetes curtos com texto ampliado opcional; interativos que mostram o funcionamento; fontes em ABNT; app instalado que reabre sem internet as páginas que ela já visitou.

**Cenário:** no ônibus, Larissa abre o app pela Tela de Início, toca em "Linha do tempo", lê o verbete do FORTRAN e segue para o de compiladores. O sinal cai num túnel; os verbetes que ela já abriu continuam disponíveis, e o app avisa que está sem conexão.

## 3. Persona secundária: Prof. Marcos, docente

| | |
| --- | --- |
| Idade | 45 anos |
| Situação | Professor de Algoritmos e de Introdução à Computação |
| Aparelho | Notebook ligado ao projetor; celular para preparar a aula |

**Objetivos:** mostrar em aula, em poucos minutos, como uma ideia evoluiu; indicar leituras confiáveis.

**Frustrações:** slides genéricos; sites com anúncios; material sem fonte.

**Como o museu atende:** percursos guiados prontos; tema claro legível no projetor; links diretos para cada seção do verbete; referências por verbete e página geral de referências.

**Cenário:** antes da aula sobre recursão, Marcos abre o verbete correspondente, projeta o interativo do fatorial e mostra a pilha de chamadas crescendo e diminuindo.

## 4. Persona terciária: Seu Antônio, visitante curioso

| | |
| --- | --- |
| Idade | 62 anos |
| Situação | Aposentado, trabalhou com processamento de dados nos anos 1980 |
| Aparelho | Celular, com letras grandes configuradas |

**Objetivos:** relembrar as tecnologias que usou e descobrir o que veio depois.

**Frustrações:** botões pequenos, menus escondidos, jargão sem explicação.

**Como o museu atende:** alvos de toque grandes, barra inferior com rótulos escritos (não só ícones), destaques brasileiros (urna eletrônica, Pix, empresas nacionais), busca que aceita palavras sem acento.

## 5. Antipersona

Pesquisador que precisa de um banco de dados histórico completo e citável como fonte primária. O museu é divulgação com fontes, não um arquivo primário; ele aponta para as fontes originais em vez de substituí-las.
