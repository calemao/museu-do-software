# Identidade visual

## 1. Marca

- **Nome:** Museu do Software. Nome curto do aplicativo instalado: "Museu Software".
- **Símbolo:** `{ ▮ }`. As chaves lembram um bloco de código; o retângulo no centro é o cursor de um terminal, como se o museu estivesse "esperando o próximo comando". O símbolo é escrito em JetBrains Mono, a fonte de código do projeto.
- **Logotipo:** o símbolo seguido do nome "Museu do Software" em Fraunces, no cabeçalho de todas as páginas.

### Arquivos da marca

Logotipo e símbolo em SVG (letras convertidas em contornos) e PNG, nas versões escura, clara e monocromáticas, em `entregas/empreendedorismo/marca/`, gerados em 28/11/2026 a partir das fontes do aplicativo, com as letras convertidas em contornos (o script, em Python, foi retirado em 05/12/2026; os arquivos ficam como estão). O manual simplificado (regras de uso, área de proteção, tamanho mínimo) está em `entregas/empreendedorismo/empreendedorismo.pdf`, seção 3.

### Ícones do aplicativo

Gerados a partir do símbolo (script retirado em 05/12/2026; os ícones ficam em `app/public`), com a fonte embutida (para não depender de fontes instaladas):

| Arquivo | Uso |
| --- | --- |
| `app/public/icons/icon.svg` | Favicon vetorial nos navegadores modernos |
| `app/public/favicon.ico`, `icons/favicon-32.png` | Favicon tradicional |
| `icons/icon-72.png` a `icon-512.png` (8 tamanhos) | Manifesto do PWA (Android, Windows, Chrome OS) |
| `icons/maskable-192.png`, `maskable-512.png` | Ícones com área de segurança para os formatos recortados do Android |
| `icons/apple-touch-icon.png` (180 px) | Tela de Início do iPhone e do iPad |

O ícone é o símbolo em verde-água (`#65dcc5`) sobre o fundo escuro (`#0a0e13`), o mesmo fundo da tela de abertura do app instalado.

## 2. Dois temas

O museu tem dois temas com a mesma estrutura e personalidades diferentes. Na primeira visita, o museu segue a preferência do sistema (claro ou escuro); depois, vale a escolha do visitante, guardada no aparelho. O tema é aplicado antes de a página aparecer, para não piscar.

| | Escuro: "arquivo digital" | Claro: "museu editorial" |
| --- | --- | --- |
| Ideia | Tela de terminal, acervo digital | Papel quente, tinta grafite, pigmentos (não neon) |
| Fundo | `#0a0e13` | `#f3f0ea` |
| Superfície | `#141d27` | `#fbfaf7` |
| Texto | `#e8eef2` | `#23262b` |
| Texto secundário | `#9baab5` | `#62666c` |
| Acento / link | `#65dcc5` (verde-água) | `#2f6a62` / `#2d5f6e` |
| História e foco | `#ffb86b` (âmbar) | `#8e5b26` |
| Barra do navegador (`theme-color`) | `#0a0e13` | `#f3f0ea` |

O tema claro também serve para projetor, onde fundos escuros perdem contraste.

### Cores dos períodos (tema escuro)

| Período | Token | Cor |
| --- | --- | --- |
| Primórdios | `--p-primordios` | `#d6b27a` |
| Fundação | `--p-fundacao` | `#f0966a` |
| Expansão | `--p-expansao` | `#6fd1a8` |
| Internet | `--p-internet` | `#7fb6f2` |
| Era Digital e IA | `--p-era-digital` | `#c29cf0` |

Cada período mantém sua cor em cartões, ícones, linha do tempo e diagramas. O tema claro usa versões mais escuras das mesmas cores.

## 3. Tipografia

| Papel | Fonte | Por quê |
| --- | --- | --- |
| Títulos | Fraunces (serifada variável) | Tom de museu e de livro, contrasta com o tema técnico |
| Texto | Inter (sem serifa variável) | Legível em telas pequenas e em textos longos |
| Código, datas e o símbolo | JetBrains Mono | Fonte feita para código; liga o visual ao assunto |

As três fontes são servidas pelo próprio app (`app/public/fonts`, formato WOFF2 variável), sem chamadas a serviços externos, e ficam no cache do service worker para funcionar sem internet.

## 4. Elementos e componentes

- Tokens em `app/src/styles/_tokens.scss`: cores, fontes, raios (`--raio: 0.6rem`) e largura máxima do conteúdo (`--largura: 74rem`).
- Botões em formato de pílula; cartões com borda fina e sombra discreta; fundo com grade e halos sutis, só decorativos.
- Foco do teclado sempre visível, com contorno de 3 px na cor de foco do tema.

## 5. Desktop e celular

| | Desktop e tablet (768 px ou mais) | Celular (até 767 px) |
| --- | --- | --- |
| Navegação | Cabeçalho com menu completo; menu suspenso no tablet | Cabeçalho de uma linha e barra inferior fixa (Início, Linha do tempo, Buscar, Percursos, Mais) |
| Menu secundário | No cabeçalho | Folha que sobe da barra inferior, com véu escuro atrás |
| Sumário do verbete | Ficha lateral | Recolhível no topo ("Nesta página") |
| Alvos de toque | Tamanho de desktop | Mínimo de 44 × 44 px em telas de toque |
| Bordas da tela | — | Respeita o entalhe e a barra de gestos (`env(safe-area-inset-*)`) |

A identidade é a mesma nos dois: cores, fontes e símbolo não mudam; muda só a organização da navegação.
