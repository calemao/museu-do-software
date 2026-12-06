::: {custom-style="Capa"}
**FACULDADE SENAI FATESG**

**CURSO DE ENGENHARIA DE SOFTWARE**

**EMPREENDEDORISMO**

&nbsp;

&nbsp;

CHRISTIAN AMSBERG JANNER

LUCCA LOPES ARAÚJO

LUCAS VALADARES

&nbsp;

&nbsp;

**MUSEU DO SOFTWARE COMO PRODUTO:** modelo de negócio, marca e persona

&nbsp;

&nbsp;

&nbsp;

&nbsp;

&nbsp;

&nbsp;

&nbsp;

Goiânia

2026
:::

::: quebra
:::

::: {custom-style="Capa"}
CHRISTIAN AMSBERG JANNER

LUCCA LOPES ARAÚJO

LUCAS VALADARES

&nbsp;

&nbsp;

**MUSEU DO SOFTWARE COMO PRODUTO:** modelo de negócio, marca e persona

&nbsp;
:::

::: {custom-style="Natureza"}
Trabalho apresentado à disciplina de Empreendedorismo do curso de Engenharia de Software da Faculdade SENAI FATESG, como parte do Projeto Integrador 2026/2.

Professor da disciplina: Wellington Ribeiro Lopes

Professora líder do Projeto Integrador: Carmen Cecilia Centeno da Silva
:::

::: {custom-style="Capa"}
&nbsp;

&nbsp;

&nbsp;

&nbsp;

Goiânia

2026
:::

::: quebra
:::

::: {.resumo titulo="Resumo"}
Este trabalho estrutura o Museu do Software, museu virtual sobre a história do software desenvolvido no Projeto Integrador 2026/2 da Faculdade SENAI FATESG, como um produto, para a disciplina de Empreendedorismo. O Business Model Canvas descreve os nove blocos do modelo de negócio: o museu é gratuito para quem visita e teria como receita uma licença anual para instituições de ensino, com percursos personalizados e relatórios de uso, além de editais de fomento e patrocínio; o documento analisa a coerência entre os blocos e a viabilidade do produto. A marca é apresentada num manual simplificado, com conceito, símbolo, logotipo, cores com contraste medido, tipografia, versões e regras de uso. A persona principal, uma estudante que estuda pelo celular, apoia-se em dados públicos da pesquisa TIC Domicílios 2025 e do Censo da Educação Superior 2025, e cada característica está marcada como dado público, hipótese ou traço fictício. Nenhuma entrevista foi feita: o modelo e as personas permanecem hipóteses, e a receita é o ponto mais frágil a validar.

**Palavras-chave:** modelo de negócio; Business Model Canvas; identidade visual; persona; produto educacional.
:::

::: {.resumo titulo="Abstract"}
This work frames the Software Museum, a virtual museum about the history of software developed in the 2026/2 Integrative Project at Faculdade SENAI FATESG, as a product, for the Entrepreneurship course. The Business Model Canvas describes the nine blocks of the business model: the museum is free for visitors and would earn revenue from an annual license for educational institutions, with custom tours and usage reports, plus funding calls and sponsorship; the document analyzes the coherence between blocks and the product's viability. The brand is presented in a simplified manual, with concept, symbol, logotype, colors with measured contrast, typography, versions and usage rules. The main persona, a student who studies on her phone, relies on public data from the TIC Domicílios 2025 survey and the 2025 Higher Education Census, and each trait is marked as public data, hypothesis or fictional detail. No interviews were carried out: the model and the personas remain hypotheses, and revenue is the weakest point to validate.

**Keywords:** business model; Business Model Canvas; visual identity; persona; educational product.
:::

::: {.lista tipo="Figura"}
:::

::: {.lista tipo="Quadro"}
:::

::: sumario
:::

::: fim-pretextual
:::

# Introdução

A disciplina pede que o software desenvolvido no Projeto Integrador (Faculdade SENAI FATESG, 2026) seja estruturado como um produto comercializável, com três entregas obrigatórias: o Business Model Canvas (BMC), a marca do produto e a persona, fundamentada em estudos sobre o mercado-alvo.

O produto é o **Museu do Software**: um museu virtual sobre a história do software, com 71 verbetes em cinco períodos, fontes em cada verbete, percursos guiados, interativos e destaque para o que foi feito no Brasil (52 verbetes). Funciona no navegador e pode ser instalado no celular como aplicativo (PWA). O @qd-entregas mostra onde está cada entrega. O código está em <https://github.com/calemao/museu-do-software>.

::: {.quadro #qd-entregas titulo="Entregas de Empreendedorismo e arquivos" fonte="Elaborado pelos autores (2026)."}
| Entrega | Arquivos (pasta `entregas/empreendedorismo/`) |
| ---------- | ------------------------------ |
| Business Model Canvas | `bmc.pptx` (editável) e `bmc.pdf` |
| Marca do produto | `marca/` (logotipo e símbolo em SVG e PNG, em quatro versões) e o manual na seção 3 |
| Persona | `persona.pptx` (editável) e `persona.pdf` |
| Este documento | `empreendedorismo.docx` e `empreendedorismo.pdf` |
:::

**Aviso que vale para o documento inteiro:** nenhuma entrevista, questionário ou conversa com clientes foi feita. O BMC e as personas são hipóteses de projeto. Os dados de mercado citados são reais, de pesquisas públicas, e descrevem a população brasileira, não o público do museu.

# Business Model Canvas

O Business Model Canvas organiza um modelo de negócio em nove blocos, que descrevem como uma organização cria, entrega e captura valor (Osterwalder; Pigneur, 2010). A @fig-bmc mostra o quadro do museu, cujo arquivo editável é o `bmc.pptx`.

![Business Model Canvas do Museu do Software](img/bmc.png){#fig-bmc width=100% fonte="elaborado pelos autores (2026), no modelo de Osterwalder e Pigneur (2010)."}

## Os nove blocos

**1. Segmentos de clientes.** O museu tem dois tipos de cliente. Os **usuários**, que não pagam: estudantes de computação, do técnico à graduação; professores de computação e de história da tecnologia; visitantes curiosos. E os **pagantes**: instituições de ensino (faculdades, escolas técnicas), interessadas em material didático pronto e em dados de uso das suas turmas.

**2. Proposta de valor.** A história do software contada em português, com fonte verificável em cada verbete; o que foi feito no Brasil lado a lado com os marcos internacionais; interativos que mostram como as coisas funcionam (máquina de Turing, JVM, Pix, recursão); percursos guiados prontos para aula; e uso confortável no celular, com instalação como app e abertura sem internet das páginas já visitadas.

**3. Canais.** O próprio site, instalável como app, sem depender de lojas de aplicativos; a sala de aula, com o museu no projetor; e a indicação entre professores, eventos acadêmicos e redes das instituições.

**4. Relacionamento.** Autoatendimento para os usuários (navegação livre, busca e percursos). Para as instituições, relatórios de uso a partir do registro anônimo de interações que já existe na API (`/api/estatisticas`). Um canal para sugerir verbetes e apontar correções está proposto, mas não implementado.

**5. Fontes de receita.** Gratuito para o visitante. A receita viria de **licença institucional anual** (percursos personalizados para o currículo da instituição e relatórios de uso) e de **editais de fomento** à cultura e à educação ou **patrocínio** de empresas do setor.

**6. Recursos principais.** O acervo (71 verbetes, 84 imagens com licença registrada, fontes); a plataforma (API Spring Boot, aplicativo Angular instalável e scripts que geram o banco a partir da planilha de pesquisa); e o conhecimento de história da computação e de curadoria.

**7. Atividades principais.** Pesquisar e verificar fontes; escrever e revisar verbetes; conferir licenças de imagem; desenvolver e manter a plataforma.

**8. Parcerias principais.** Faculdades e escolas técnicas, para validar o conteúdo e chegar às turmas; professores colaboradores na revisão; acervos abertos, como o Wikimedia Commons; e associações do setor, como a Sociedade Brasileira de Computação (SBC) e a Associação Brasileira das Empresas de Software (ABES), como possíveis apoiadoras. Nenhuma parceria foi firmada.

**9. Estrutura de custos.** Horas de pesquisa e curadoria (o maior custo); hospedagem com HTTPS e domínio, obrigatórios para o PWA; manutenção do software e atualização de dependências; revisão periódica de licenças de imagem.

## Coerência entre os blocos

- A proposta de valor depende diretamente dos recursos e das atividades: fontes verificáveis exigem pesquisa contínua (atividade 7) e geram o maior custo (bloco 9).
- O uso pelo celular (proposta 2) é sustentado por dados públicos sobre acesso à internet (seção 4) e é entregue pelo canal escolhido (site instalável, bloco 3), que dispensa loja de aplicativos e as taxas das lojas.
- Os relatórios de uso (relacionamento 4) aproveitam um recurso que já existe (o registro anônimo de interações) e são o que a instituição pagante recebe em troca da licença (receita 5).
- As instituições aparecem como cliente pagante (bloco 1), como canal (sala de aula, bloco 3) e como parceira (bloco 8). Essa concentração é uma força, porque um único contrato leva o museu a muitas turmas, e um risco, porque o modelo depende de convencer esse tipo de cliente.

## Viabilidade do produto

O @qd-viabilidade responde às perguntas de viabilidade e indica a situação de cada resposta.

::: {.quadro #qd-viabilidade titulo="Viabilidade do produto" fonte="Elaborado pelos autores (2026)."}
| Pergunta | Resposta do modelo | Situação |
| ------ | ------------------ | ------------------ |
| Quem usa? | Estudantes, professores e visitantes curiosos | Público definido; uso real ainda não medido fora da equipe |
| Quem paga? | Instituições de ensino (licença) e financiadores (editais, patrocínio) | Hipótese: nenhuma instituição consultada |
| Como chega ao usuário? | Site instalável, sala de aula, indicação entre professores | Site pronto; nenhuma divulgação feita |
| Como gera receita? | Licença anual por instituição; fomento | Valores não definidos; dependem das entrevistas |
| Quanto custa? | Curadoria (horas), hospedagem, manutenção | Custos listados sem valores; o orçamento depende do volume de conteúdo novo por ano |
| Como se mantém? | Atualização do acervo pela planilha de pesquisa e scripts que geram o banco; o PWA avisa o visitante quando há versão nova | Mecanismo pronto; falta definir quem cuida do acervo depois do PI |
| Como cresce? | Novos verbetes e percursos; os outros eixos do PI (hardware, segurança, inteligência artificial); versões para outras disciplinas | Arquitetura já separa conteúdo e código; nenhum eixo novo começado |
:::

**Leitura da viabilidade:** o produto existe e funciona, e o custo técnico de manter o museu no ar é baixo comparado ao custo de curadoria. A parte frágil do modelo é a receita: não se sabe se uma instituição pagaria pela licença nem quanto. Por isso o primeiro passo de validação é conversar com coordenadores de curso (roteiro em `docs/pesquisa/entrevistas-bmc.md`).

## Oportunidades de fomento

Consulta feita pela equipe em 28/11/2026 em fontes oficiais, registrada com as fontes em `docs/business-model-canvas.md`: **nenhuma oportunidade aberta e compatível foi encontrada nessa data**. A Lei Rouanet de 2026 encerrou o prazo de propostas em 31/10/2026; o Programa Centelha 3 em Goiás (FAPEG, Finep e CNPq) e a Política Nacional Aldir Blanc 2026 em Goiás também estavam encerrados. Como o museu é um projeto acadêmico sem CNPJ nem cadastro como museu, a maioria das linhas exigiria antes formalizar um proponente (empresa, grupo de pesquisa ou projeto de extensão da faculdade). A tabela completa está nesse mesmo arquivo.

## Situação de validação

O @qd-validacao mostra a situação de cada bloco e o que falta para validá-lo.

::: {.quadro #qd-validacao titulo="Situação de validação dos blocos do Canvas" fonte="Elaborado pelos autores (2026)."}
| Bloco | Situação | O que falta para validar |
| ---------- | ---------- | -------------------- |
| 1. Segmentos de clientes | Hipótese | Entrevistas com estudantes, professores e coordenadores |
| 2. Proposta de valor | Hipótese, com produto pronto | Confirmar com usuários se resolve um problema real |
| 3. Canais | Hipótese | Testar a adoção em uma turma |
| 4. Relacionamento | Hipótese parcial | Registro de uso funciona; canal de sugestões não existe |
| 5. Fontes de receita | Hipótese | Conversa com instituições; editais de 2027 |
| 6. Recursos principais | Existente | — |
| 7. Atividades principais | Existente | Definir quem mantém o acervo depois da entrega |
| 8. Parcerias | Hipótese | Contato com faculdades, SBC e ABES |
| 9. Estrutura de custos | Estimativa qualitativa | Orçamento de hospedagem e de horas de curadoria |
:::

# Marca do produto: manual simplificado

## Nome e posicionamento

**Museu do Software.** O nome diz o que o produto é e sobre o que trata, sem sigla nem palavra estrangeira além de "software", que é o termo usado no Brasil. Nome curto do aplicativo instalado: "Museu Software".

Posicionamento: um museu sério, com fontes, mas próximo de quem estuda computação. A marca junta dois mundos: o do museu e do livro (serifa, tom editorial) e o do código (chaves, cursor, fonte monoespaçada).

## Símbolo

A @fig-logo mostra o logotipo na versão clara.

![Logotipo na versão clara](img/logo-claro.png){#fig-logo width=60% fonte="elaborado pelos autores (2026)."}

O símbolo é `{ ▮ }`: as **chaves** lembram um bloco de código, presente em quase todas as linguagens que o museu apresenta; o **retângulo** no centro é o cursor de um terminal, como se o museu estivesse esperando o próximo comando. A moldura de cantos arredondados fecha o conjunto e funciona como ícone do aplicativo. No site, o cursor pisca, como num terminal.

## Logotipo

Símbolo à esquerda e nome à direita. "Museu do" em Fraunces regular e "Software" em Fraunces negrito, na cor de destaque, porque é o assunto do museu.

## Cores

As cores de cada versão estão no @qd-cores.

::: {.quadro #qd-cores titulo="Cores das versões do logotipo" fonte="Elaborado pelos autores (2026)."}
| Versão | Fundo | Moldura e destaque | Cursor | Texto | Contraste do texto |
| ------ | ------ | -------- | -------- | ------ | ---------- |
| Escura | `#0a0e13` | `#65dcc5` (verde-água) | `#ffb86b` (âmbar) | `#e8eef2` | 16,5:1 (texto) e 11,6:1 (destaque) |
| Clara | `#f3f0ea` | `#2f6a62` (verde) | `#8e5b26` (âmbar escuro) | `#23262b` | 13,3:1 (texto) e 5,5:1 (destaque) |
| Monocromática | Transparente | Preto ou branco | Igual à moldura | Igual à moldura | Depende do fundo |
:::

Todos os contrastes do logotipo ficam acima de 4,5:1, o mínimo da WCAG 2.2 para texto (W3C, 2023). O verde-água remete às telas de terminal; o âmbar, à cor dos monitores antigos e à história.

## Tipografia

O @qd-tipografia mostra as fontes da marca e o uso de cada uma.

::: {.quadro #qd-tipografia titulo="Fontes da marca" fonte="Elaborado pelos autores (2026)."}
| Uso | Fonte | Motivo |
| --- | --- | --- |
| Logotipo e títulos | Fraunces | Serifa com tom de livro e de museu |
| Texto | Inter | Legível em telas pequenas e em textos longos |
| Símbolo, datas e código | JetBrains Mono | Fonte feita para código; liga a marca ao assunto |
:::

As três fontes têm licença livre (SIL Open Font License) e são servidas pelo próprio aplicativo. Nos arquivos SVG da marca, as letras foram convertidas em contornos, para que o logotipo apareça igual em qualquer computador.

## Versões e arquivos

O @qd-versoes indica quando usar cada arquivo da marca.

::: {.quadro #qd-versoes titulo="Versões e arquivos da marca" fonte="Elaborado pelos autores (2026)."}
| Arquivo | Quando usar |
| -------------------- | -------------- |
| `logo-escuro.svg` / `.png` | Fundos escuros, telas, redes sociais |
| `logo-claro.svg` / `.png` | Documentos, slides claros, impressão colorida |
| `logo-monocromatico-preto.svg` / `.png` | Impressão em uma cor, carimbos, documentos em preto e branco |
| `logo-monocromatico-branco.svg` / `.png` | Sobre fotos ou fundos coloridos escuros |
| `simbolo-escuro.svg` / `simbolo-claro.svg` (192, 512 e 1024 px) | Ícone do aplicativo, favicon, avatar de perfil |
:::

Os PNGs do logotipo estão em 600 e 1200 px de largura. Os arquivos são gerados por `scripts/gerar_marca.py` a partir das fontes do aplicativo; os ícones do PWA, por `scripts/gerar_icones_pwa.py`.

## Regras de uso

- **Área de proteção:** deixe em volta do logotipo um espaço livre igual à metade da altura da moldura do símbolo.
- **Tamanho mínimo:** logotipo com 160 px de largura na tela ou 35 mm no papel; abaixo disso, use só o símbolo, que continua legível a partir de 24 px (o favicon tem 32 px).
- **Não fazer:** trocar as cores fora das versões acima; esticar ou inclinar; separar as chaves do cursor; aplicar sombra ou contorno; usar a versão escura sobre fundo claro (ou o contrário); reescrever o nome em outra fonte.

## Alinhamento com o público

Para o **estudante**, as chaves e a fonte de código dizem que o museu é sobre o que ele estuda. Para o **professor**, a serifa e o tom editorial sinalizam material sério, com fontes. Para o **visitante curioso**, o nome em português, sem sigla, diz em três palavras o que vai encontrar. A versão clara foi pensada para o projetor da sala de aula, onde fundos escuros perdem contraste.

# Persona

## Método

As personas são **proto-personas**: construídas a partir do público definido no escopo do PI, de dados públicos de pesquisas nacionais e da experiência dos integrantes como estudantes de Engenharia de Software. **Não houve entrevistas, questionários nem observação de usuários.** Cada característica está marcada com a sua origem:

- **Dado público:** apoiada em pesquisa nacional (instituição, título, data e endereço na seção 4.2); vale para a população brasileira e não foi medida no público do museu.
- **Hipótese:** suposição da equipe, a confirmar com entrevistas.
- **Fictício:** nome, idade, curso e cenário, inventados para dar rosto à persona.

## Estudos usados

O @qd-estudos reúne os dados públicos que sustentam a persona, com a instituição, o estudo, a data e o endereço de cada um (Comitê Gestor da Internet no Brasil, 2026; Agência Gov, 2026).

::: {.quadro #qd-estudos titulo="Estudos usados na persona" fonte="elaborado pelos autores (2026), com dados de Comitê Gestor da Internet no Brasil (2026), Agência Gov (2026) e Itatiaia (2026)."}
| Dado | Instituição | Estudo e data | Endereço |
| ------------------ | -------- | ---------- | ---------- |
| 65% dos usuários de internet acessaram a rede só pelo celular em 2025 (60% em 2024); 87% nas classes D e E; 99% usaram o celular para acessar a rede | Cetic.br / NIC.br, do Comitê Gestor da Internet no Brasil | TIC Domicílios 2025, resumo executivo, publicado em 2026 (coleta presencial de março a setembro de 2025) | <https://cetic.br/pt/pesquisa/domicilios/> |
| 39% dos usuários de celular tiveram o pacote de dados esgotado ao menos uma vez nos três meses anteriores à entrevista | Cetic.br / NIC.br | TIC Domicílios 2025 | Idem |
| 38% dos usuários de internet estudaram on-line por conta própria; 17% fizeram cursos a distância | Cetic.br / NIC.br | TIC Domicílios 2025 | Idem |
| 10,6 milhões de matrículas na graduação em 2025: 5,45 milhões a distância, 5,12 milhões presenciais | Inep / MEC | Censo da Educação Superior 2025, resultados divulgados em 26/11/2026 | <https://agenciagov.ebc.com.br/noticias/202611/brasil-tem-recorde-de-estudantes-na-graduacao> |
:::

Os números foram conferidos nas fontes em 04/12/2026. A divisão por modalidade do Censo foi tirada da cobertura da imprensa sobre a divulgação (Itatiaia, 2026), porque o resumo da Agência Gov não a detalha. A @fig-estudos mostra o painel desses estudos na persona.

![Painel dos estudos que sustentam a persona](img/persona-estudos.png){#fig-estudos width=95% fonte="elaborado pelos autores (2026), com dados de Comitê Gestor da Internet no Brasil (2026) e Agência Gov (2026); slide 2 de `persona.pptx`."}

## Persona principal: Larissa, estudante de computação

A @fig-larissa mostra a persona principal, e o @qd-larissa indica a origem de cada característica.

![Persona principal, com a origem de cada característica marcada](img/persona-larissa.png){#fig-larissa width=100% fonte="elaborado pelos autores (2026); slide 1 de `persona.pptx`."}

::: {.quadro #qd-larissa titulo="Características da persona principal e origem de cada uma" fonte="Elaborado pelos autores (2026)."}
| Característica | Origem |
| ---------------------- | ------------ |
| 20 anos, 3º período de Engenharia de Software em faculdade particular, trabalha meio período | Fictício |
| Acessa a internet principalmente pelo celular | Dado público (65% dos usuários de internet no país) |
| Celular Android intermediário | Fictício |
| Plano de dados limitado, que às vezes acaba antes do fim do mês | Dado público (39% dos usuários de celular no país) |
| Estuda no ônibus, entre as aulas e à noite | Hipótese, com indício indireto (estudo on-line por conta própria e peso do ensino a distância) |
| **Comportamentos:** procura na internet a origem dos conceitos das disciplinas; lê em trechos curtos, no celular | Hipótese |
| **Necessidades:** material com fonte que o professor aceite; entender como a tecnologia funciona, não só a data | Hipótese |
| **Dores:** artigos longos e em inglês; páginas que não abrem com sinal fraco ou sem dados; conteúdo sem referência | Hipótese |
:::

**Coerência com o software:** cada necessidade e cada dor tem resposta no museu: verbetes curtos em português com texto ampliado opcional; fontes em ABNT em cada verbete; interativos que mostram o funcionamento; app instalado que reabre sem internet as páginas já visitadas; alvos de toque grandes e barra de navegação inferior no celular.

**Cenário (fictício):** no ônibus, Larissa abre o app, lê o verbete do FORTRAN e segue para o de compiladores. O sinal cai num túnel; os verbetes que ela já abriu continuam disponíveis, e o app avisa que está sem conexão.

## Personas secundárias e antipersona

- **Prof. Marcos, 45 anos (fictício), docente de Algoritmos.** Hipóteses: projeta conteúdo em aula; incomoda-se com slides genéricos e material sem fonte. O museu responde com percursos guiados, tema claro legível no projetor e referências por verbete.
- **Seu Antônio, 62 anos (fictício), aposentado que trabalhou com processamento de dados.** Usa a internet pelo celular (dado público: 99% dos usuários). Hipóteses: tem dificuldade com botões pequenos e jargão. O museu responde com alvos de toque grandes, rótulos escritos na barra inferior e destaques brasileiros.
- **Antipersona:** pesquisador que precisa de um arquivo histórico primário. O museu é divulgação com fontes e aponta para os documentos originais em vez de substituí-los.

## Validação pendente

O roteiro de entrevistas está pronto em `docs/pesquisa/entrevistas-personas.md` (meta mínima: três estudantes, dois professores e duas pessoas sem formação em computação), com perguntas sobre o que a pessoa já fez, para não induzir respostas. Até que seja aplicado, as personas não devem ser apresentadas como resultado de pesquisa.

# Critérios de avaliação

O @qd-criterios relaciona cada critério da disciplina à situação e à evidência.

::: {.quadro #qd-criterios titulo="Critérios de avaliação da disciplina, situação e evidência" fonte="Elaborado pelos autores (2026)."}
| Critério | Situação | Evidência |
| ------------ | ------- | -------------------- |
| 1. BMC: nove blocos completos e coerentes, proposta de valor clara, viabilidade comercial | Atendido como proposta; não validado | Seção 2 e `bmc.pptx`: nove blocos, coerência entre eles e análise de viabilidade. Receita e parcerias são hipóteses |
| 2. Marca: criatividade, estética, legibilidade, alinhamento ao posicionamento e ao público | Atendido | Seção 3 e pasta `marca/`: conceito, versões, cores com contraste medido, regras de uso e relação com cada público |
| 3. Persona: dores, necessidades e comportamentos; coerência com o software; embasamento em estudos reais | Atendido parcialmente | Seção 4 e `persona.pptx`: perfil detalhado, coerência com o museu e quatro dados públicos com fonte. Sem pesquisa própria com usuários |
:::

# Considerações finais

O museu foi descrito como produto nos três elementos pedidos: um modelo de negócio em que o visitante não paga e as instituições de ensino e os editais financiam o acervo, uma marca que une o museu e o código, e uma persona apoiada em dados públicos. Todos continuam hipóteses até que a equipe converse com estudantes, professores e coordenadores, e a receita é o primeiro ponto a validar.

## Limitações

- Nenhum bloco do BMC foi validado com clientes ou parceiros; a receita é a hipótese mais frágil e não tem valores.
- Os custos estão listados sem orçamento.
- As personas não foram confirmadas em entrevistas; os dados públicos descrevem o Brasil, não o público do museu.
- A marca não foi testada com o público (por exemplo, com um teste de preferência entre versões).

# Referências {.unnumbered}

::: {custom-style="Referencias"}
AGÊNCIA GOV. **Brasil tem recorde de estudantes na graduação**. Brasília, DF, 26 nov. 2026. Disponível em: <https://agenciagov.ebc.com.br/noticias/202611/brasil-tem-recorde-de-estudantes-na-graduacao>. Acesso em: 4 dez. 2026.

COMITÊ GESTOR DA INTERNET NO BRASIL. **Pesquisa sobre o uso das tecnologias de informação e comunicação nos domicílios brasileiros**: TIC Domicílios 2025: resumo executivo. São Paulo: CGI.br, 2026. Disponível em: <https://cetic.br/pt/pesquisa/domicilios/>. Acesso em: 4 dez. 2026.

FACULDADE SENAI FATESG. **Projeto Integrador 2026/2**: Museu Interativo da Computação: uma jornada pela evolução tecnológica no mundo e no Brasil. Goiânia: Faculdade SENAI FATESG, 2026. Documento da disciplina, 10 p.

ITATIAIA. **Ensino superior no Brasil alcança recorde de 10,6 milhões de matrículas em 2025**. Belo Horizonte, 26 nov. 2026. Disponível em: <https://www.itatiaia.com.br/educacao/ensino-superior-no-brasil-alcanca-recorde-de-106-milhoes-de-matriculas-em-2025/>. Acesso em: 4 dez. 2026.

OSTERWALDER, Alexander; PIGNEUR, Yves. **Business model generation**: a handbook for visionaries, game changers, and challengers. Hoboken: John Wiley & Sons, 2010.

W3C. **Web Content Accessibility Guidelines (WCAG) 2.2**. [*S. l.*]: W3C, 2023. W3C Recommendation. Disponível em: <https://www.w3.org/TR/WCAG22/>. Acesso em: 4 dez. 2026.
:::
