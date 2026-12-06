::: {custom-style="Capa"}
**FACULDADE SENAI FATESG**

**CURSO DE ENGENHARIA DE SOFTWARE**

**EMPREENDEDORISMO**

&nbsp;

&nbsp;

&nbsp;

**MUSEU DO SOFTWARE: MANUAL DA MARCA**

Nome, símbolo, logotipo, cores, tipografia e regras de uso

&nbsp;

&nbsp;

CHRISTIAN AMSBERG JANNER

LUCCA LOPES ARAÚJO

LUCAS VALADARES

&nbsp;

Professor da disciplina: Wellington Ribeiro Lopes

Professora líder do Projeto Integrador: Carmen Cecilia Centeno da Silva

&nbsp;

&nbsp;

&nbsp;

Goiânia

2026
:::

::: quebra
:::

# Apresentação

Este manual reúne as regras básicas da marca do Museu do Software, produto do Projeto Integrador 2026/2. Ele complementa a seção 3 do documento consolidado de Empreendedorismo e acompanha os arquivos da pasta `marca/`. Por ser um manual de identidade visual, segue uma estrutura própria, sem os elementos de um trabalho acadêmico. A @fig-versoes mostra as versões do logotipo e do símbolo.

![Versões do logotipo (escura, clara e monocromática) e do símbolo](img/marca-versoes.png){#fig-versoes width=85% fonte="elaborado pelos autores (2026)."}


# Nome e posicionamento

**Museu do Software.** O nome diz o que o produto é e sobre o que trata, sem sigla nem palavra estrangeira além de "software", que é o termo usado no Brasil. Nome curto do aplicativo instalado: "Museu Software".

Posicionamento: um museu sério, com fontes, mas próximo de quem estuda computação. A marca junta dois mundos: o do museu e do livro (serifa, tom editorial) e o do código (chaves, cursor, fonte monoespaçada).

# Símbolo

A @fig-logo mostra o logotipo na versão clara.

![Logotipo na versão clara](img/logo-claro.png){#fig-logo width=60% fonte="elaborado pelos autores (2026)."}

O símbolo é `{ ▮ }`: as **chaves** lembram um bloco de código, presente em quase todas as linguagens que o museu apresenta; o **retângulo** no centro é o cursor de um terminal, como se o museu estivesse esperando o próximo comando. A moldura de cantos arredondados fecha o conjunto e funciona como ícone do aplicativo. No site, o cursor pisca, como num terminal.

# Logotipo

Símbolo à esquerda e nome à direita. "Museu do" em Fraunces regular e "Software" em Fraunces negrito, na cor de destaque, porque é o assunto do museu.

# Cores

As cores de cada versão estão no @qd-cores.

::: {.quadro #qd-cores titulo="Cores das versões do logotipo" fonte="Elaborado pelos autores (2026)."}
| Versão | Fundo | Moldura e destaque | Cursor | Texto | Contraste do texto |
| ------ | ------ | -------- | -------- | ------ | ---------- |
| Escura | `#0a0e13` | `#65dcc5` (verde-água) | `#ffb86b` (âmbar) | `#e8eef2` | 16,5:1 (texto) e 11,6:1 (destaque) |
| Clara | `#f3f0ea` | `#2f6a62` (verde) | `#8e5b26` (âmbar escuro) | `#23262b` | 13,3:1 (texto) e 5,5:1 (destaque) |
| Monocromática | Transparente | Preto ou branco | Igual à moldura | Igual à moldura | Depende do fundo |
:::

Todos os contrastes do logotipo ficam acima de 4,5:1, o mínimo da WCAG 2.2 para texto (W3C, 2023). O verde-água remete às telas de terminal; o âmbar, à cor dos monitores antigos e à história.

# Tipografia

O @qd-tipografia mostra as fontes da marca e o uso de cada uma.

::: {.quadro #qd-tipografia titulo="Fontes da marca" fonte="Elaborado pelos autores (2026)."}
| Uso | Fonte | Motivo |
| --- | --- | --- |
| Logotipo e títulos | Fraunces | Serifa com tom de livro e de museu |
| Texto | Inter | Legível em telas pequenas e em textos longos |
| Símbolo, datas e código | JetBrains Mono | Fonte feita para código; liga a marca ao assunto |
:::

As três fontes têm licença livre (SIL Open Font License) e são servidas pelo próprio aplicativo. Nos arquivos SVG da marca, as letras foram convertidas em contornos, para que o logotipo apareça igual em qualquer computador.

# Versões e arquivos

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

# Regras de uso

- **Área de proteção:** deixe em volta do logotipo um espaço livre igual à metade da altura da moldura do símbolo.
- **Tamanho mínimo:** logotipo com 160 px de largura na tela ou 35 mm no papel; abaixo disso, use só o símbolo, que continua legível a partir de 24 px (o favicon tem 32 px).
- **Não fazer:** trocar as cores fora das versões acima; esticar ou inclinar; separar as chaves do cursor; aplicar sombra ou contorno; usar a versão escura sobre fundo claro (ou o contrário); reescrever o nome em outra fonte.

# Alinhamento com o público

Para o **estudante**, as chaves e a fonte de código dizem que o museu é sobre o que ele estuda. Para o **professor**, a serifa e o tom editorial sinalizam material sério, com fontes. Para o **visitante curioso**, o nome em português, sem sigla, diz em três palavras o que vai encontrar. A versão clara foi pensada para o projetor da sala de aula, onde fundos escuros perdem contraste.

# Referência {.unnumbered}

::: {custom-style="Referencias"}
W3C. **Web Content Accessibility Guidelines (WCAG) 2.2**. [*S. l.*]: W3C, 2023. W3C Recommendation. Disponível em: <https://www.w3.org/TR/WCAG22/>. Acesso em: 4 dez. 2026.
:::
