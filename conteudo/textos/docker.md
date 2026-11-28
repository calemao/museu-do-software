@@ fontes
The future of Linux containers (PyCon US 2013) || Solomon Hykes, PyVideo || Palestra (registro em vídeo) || 2013 || https://pyvideo.org/pycon-us-2013/the-future-of-linux-containers.html
Docker || Changelog || Notícia || 2013 || https://changelog.com/news/qjj
Docker (software) || Wikipedia || Enciclopédia || || https://en.wikipedia.org/wiki/Docker_(software)
@@ texto
## "Funciona na minha máquina"

Um dos problemas mais antigos do desenvolvimento de software é o programa que funciona no computador de quem o escreveu e falha no servidor, porque a versão de uma biblioteca é diferente ou falta uma configuração. As **máquinas virtuais** resolviam parte disso, simulando um computador inteiro, com seu próprio sistema operacional, mas eram pesadas e lentas para iniciar.

[[imagem 1]]

O [kernel Linux](/evento/linux) já tinha recursos para isolar processos, como *namespaces* e *cgroups*, mas usá-los diretamente era complicado.

## A palestra de 2013

Em **março de 2013**, na conferência PyCon, nos Estados Unidos, **Solomon Hykes**, da empresa dotCloud, apresentou em uma palestra curta o **Docker**, uma ferramenta que tornava fácil empacotar uma aplicação com tudo de que ela precisa em um **contêiner** e executá-lo em qualquer máquina com Linux. O projeto foi publicado como código aberto pouco depois, e a dotCloud passou a se chamar Docker.

[[interativo container-vm]]

## Como funciona

- Uma **imagem** descreve o ambiente da aplicação, em camadas: o sistema base, as bibliotecas, o código. É gerada a partir de um arquivo de instruções, o Dockerfile.
- Um **contêiner** é uma imagem em execução, isolada das outras, mas **compartilhando o kernel** do sistema hospedeiro. Por isso inicia em segundos e ocupa muito menos recursos que uma máquina virtual.
- Imagens podem ser guardadas e distribuídas em **repositórios**, e a mesma imagem roda no notebook do desenvolvedor, no servidor de testes e na nuvem.

> **Contêiner não é máquina virtual.** A máquina virtual simula o hardware e carrega um sistema operacional completo. O contêiner isola apenas os processos e reaproveita o kernel do hospedeiro.

## Legado

O Docker popularizou os contêineres e mudou a forma de entregar software: ajudou a difundir as arquiteturas de microsserviços e as práticas de DevOps, e deu origem a orquestradores como o Kubernetes, que administram milhares de contêineres. O formato de imagem foi padronizado por uma iniciativa aberta, e hoje existem outras ferramentas compatíveis.

## Linha do tempo

:: 2008 | Recursos de isolamento do kernel Linux, como cgroups, chegam à versão principal.
:: 03/2013 | Solomon Hykes apresenta o Docker na PyCon.
:: 2013 | O Docker é aberto como código livre; a dotCloud vira Docker.
:: 2014 | O Google anuncia o Kubernetes, orquestrador de contêineres.
