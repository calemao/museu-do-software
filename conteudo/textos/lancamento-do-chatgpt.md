@@ fontes
Introducing ChatGPT || OpenAI || Anúncio oficial || 2022 || https://openai.com/index/chatgpt/
ChatGPT is everywhere. Here's where it came from || MIT Technology Review || Reportagem || 2023 || https://www.technologyreview.com/2023/02/08/1068068/chatgpt-is-everywhere-heres-where-it-came-from/
A Scoping Review of ChatGPT Research in Accounting and Finance || arXiv || Artigo acadêmico || 2024 || https://arxiv.org/abs/2412.05731
ChatGPT chega a 800 milhões de usuários semanais || Olhar Digital || Reportagem || 2025 || https://olhardigital.com.br/2025/10/06/pro/chatgpt-chega-a-800-milhoes-de-usuarios-semanais/
ChatGPT chega a 900 milhões de usuários e ultrapassa 50 milhões de assinantes pagos || Hardware.com.br || Reportagem || 2026 || https://www.hardware.com.br/?p=356600
ChatGPT chega a um bilhão de usuários mensais em três anos, apontam dados || Olhar Digital || Reportagem || 2026 || https://olhardigital.com.br/2026/06/02/inteligencia-artificial/chatgpt-chega-a-1-bilhao-de-usuarios-mensais-em-tres-anos-apontam-dados/
@@ texto
## Antes de tudo: o ChatGPT não é "a IA"

A inteligência artificial é um campo de pesquisa com mais de sete décadas, que inclui de programas de xadrez a sistemas de visão computacional. Os **modelos de linguagem** são uma parte desse campo: redes neurais treinadas com grandes volumes de texto para prever palavras. O **ChatGPT** é um **produto de software**, lançado pela empresa OpenAI, que coloca esses modelos numa interface de conversa. Distinguir as três coisas, o campo, a tecnologia e o produto, é essencial para entender esta história.

## Da arquitetura Transformer aos GPTs

A base técnica veio em 2017, com o artigo que apresentou a arquitetura [Transformer](/evento/transformer-attention-is-all-you-need). Ela permitia treinar modelos de linguagem muito maiores, processando o texto em paralelo.

[[imagem 1]]

A OpenAI aplicou a ideia numa série de modelos chamada **GPT** (*Generative Pre-trained Transformer*):

- **GPT-1** (junho de 2018), com 117 milhões de parâmetros;
- **GPT-2** (fevereiro de 2019), com 1,5 bilhão, inicialmente liberado só em versões menores, por receio de uso para gerar desinformação;
- **GPT-3** (junho de 2020), com 175 bilhões de parâmetros.

Cada modelo era mais capaz que o anterior, mas todos eram, em essência, máquinas de continuar textos, e não assistentes.

## Como um modelo de linguagem gera texto

O modelo não consulta um banco de respostas prontas. Ele divide o texto em pedaços chamados **tokens** e, a cada passo, calcula quais tokens têm mais probabilidade de vir em seguida. Escolhe um, acrescenta ao texto e repete o processo até completar a resposta. A demonstração abaixo mostra a ideia com números ilustrativos.

[[interativo fluxo-llm]]

## Do modelo ao assistente

O passo que transformou um gerador de texto num assistente foi o treinamento com **feedback humano**. Em janeiro de 2022, a OpenAI apresentou o **InstructGPT**, treinado para seguir instruções. O ChatGPT seguiu o mesmo caminho, num processo chamado RLHF (aprendizado por reforço com feedback humano):

- pessoas contratadas escreveram conversas de exemplo, fazendo os papéis de usuário e de assistente;
- depois, ordenaram respostas alternativas do modelo da melhor para a pior, o que gerou um **modelo de recompensa**;
- por fim, o modelo foi ajustado para produzir respostas que esse modelo de recompensa avaliasse melhor.

## 30 de novembro de 2022

Nessa data, a OpenAI lançou o ChatGPT como uma **prévia de pesquisa gratuita**. O modelo era ajustado a partir da série GPT-3.5, cujo treinamento havia terminado no início de 2022. O próprio anúncio listava limitações: o sistema às vezes dava "plausible-sounding but incorrect or nonsensical answers" (respostas que parecem plausíveis, mas são incorretas ou sem sentido), mudava a resposta conforme pequenas alterações na pergunta e costumava ser prolixo.

> **Uma limitação que continua importante.** Modelos de linguagem podem produzir informações falsas com aparência de verdade. Por isso, conteúdos gerados por IA precisam ser conferidos em fontes confiáveis, como as que este museu indica em cada verbete.

## De produto a plataforma

A resposta do público superou as expectativas da própria empresa. Em março de 2023, chegou o GPT-4, e o ChatGPT passou a ganhar novas capacidades e versões pagas. Segundo a OpenAI, o serviço tinha 500 milhões de usuários ativos por semana em março de 2025, 800 milhões em outubro de 2025 e 900 milhões no início de 2026. A empresa de pesquisa Sensor Tower estimou que o aplicativo passou de 1 bilhão de usuários ativos mensais em maio de 2026, mas essa é uma **estimativa de terceiros**, com metodologia diferente da usada pela OpenAI.

O ChatGPT também se tornou uma plataforma: empresas o integram aos seus sistemas, desenvolvedores constroem aplicações sobre os modelos, e concorrentes lançaram produtos semelhantes. No Brasil, surgiram modelos treinados para o português, como os da [Maritaca AI](/evento/maritalk-e-sabia-maritaca-ai) e a [Amazônia IA](/evento/amazonia-ia-widelabs).

## Impactos e debates

A chegada do ChatGPT levou a inteligência artificial generativa para escolas, empresas e governos em pouco tempo, e abriu debates que seguem em aberto: o uso em avaliações escolares, os efeitos sobre o trabalho, a autoria de textos, a privacidade de dados e a confiabilidade das respostas. No Brasil, essas discussões se somam às regras já existentes sobre dados pessoais, como a [LGPD](/evento/lgpd-lei-13-709).

## Linha do tempo

:: 2017 | Artigo apresenta a arquitetura Transformer.
:: 06/2018 | GPT-1.
:: 02/2019 | GPT-2, liberado em etapas.
:: 06/2020 | GPT-3, com 175 bilhões de parâmetros.
:: 01/2022 | InstructGPT, treinado com feedback humano.
:: 30/11/2022 | Lançamento do ChatGPT.
:: 03/2023 | GPT-4.
