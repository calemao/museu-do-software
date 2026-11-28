@@ fontes
Attention Is All You Need || Ashish Vaswani; Noam Shazeer; Niki Parmar; Jakob Uszkoreit; Llion Jones; Aidan N. Gomez; Łukasz Kaiser; Illia Polosukhin || Artigo científico (arXiv; NeurIPS 2017) || 2017 || https://arxiv.org/abs/1706.03762
Transformer (deep learning architecture) || Wikipedia || Enciclopédia || || https://en.wikipedia.org/wiki/Transformer_(deep_learning_architecture)
@@ texto
## Ler uma frase palavra por palavra

Até meados dos anos 2010, as redes neurais que processavam linguagem, como as usadas em tradução automática, liam o texto **em sequência**, uma palavra depois da outra, com arquiteturas chamadas recorrentes. Isso tinha dois problemas: era difícil relacionar palavras distantes na frase, e o processamento não podia ser dividido entre muitos processadores ao mesmo tempo, o que tornava o treinamento lento.

## O artigo de 2017

Em **12 de junho de 2017**, oito pesquisadores, a maioria do Google, publicaram o artigo **"Attention Is All You Need"** ("atenção é tudo de que você precisa"), apresentado no mesmo ano na conferência NeurIPS. Ele propôs uma arquitetura chamada **Transformer**, que dispensava a leitura sequencial e se baseava inteiramente em um mecanismo de **atenção**.

[[imagem 1]]

## O que é atenção

No mecanismo de **autoatenção**, cada palavra da frase "olha" para todas as outras ao mesmo tempo e calcula o quanto cada uma é relevante para entendê-la. Na frase "o robô pegou a caixa porque ela era leve", é a atenção que ajuda o modelo a relacionar "ela" a "caixa". Como todas as palavras são processadas em paralelo, o treinamento aproveita melhor as placas gráficas.

[[interativo atencao]]

O artigo testou o Transformer em tradução do inglês para o alemão e para o francês e obteve resultados melhores que os de sistemas anteriores, com um custo de treinamento menor.

> **Uma ideia de tradução que foi muito além.** O artigo tratava de tradução automática. Os próprios autores sugeriam aplicar a arquitetura a outros problemas, mas dificilmente previam que ela se tornaria a base de quase todos os grandes modelos de linguagem.

## Legado

O Transformer foi adotado rapidamente. Em 2018 surgiram o BERT, do Google, e o primeiro GPT, da OpenAI, ambos baseados nele. A arquitetura passou a ser usada também para imagens, áudio e código. Os grandes modelos de linguagem atuais, como os do [ChatGPT](/evento/lancamento-do-chatgpt), e os modelos brasileiros [Sabiá, da Maritaca AI](/evento/maritalk-e-sabia-maritaca-ai), e [Amazônia IA](/evento/amazonia-ia-widelabs), descendem dessa proposta.

## Linha do tempo

:: 12/06/2017 | Publicação de "Attention Is All You Need" no arXiv.
:: 12/2017 | Apresentação na conferência NeurIPS.
:: 2018 | BERT e GPT, primeiros modelos de grande impacto baseados no Transformer.
:: 30/11/2022 | Lançamento do ChatGPT.
