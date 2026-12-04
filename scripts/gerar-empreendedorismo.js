// Gera os quadros visuais de Empreendedorismo em entregas/empreendedorismo/:
//   bmc.pptx      Business Model Canvas em um slide editável
//   persona.pptx  persona principal, personas secundárias e fontes dos dados
// Uso: node scripts/gerar-empreendedorismo.js (depois de python scripts/gerar_marca.py, que gera o símbolo)
// Requisito: pptxgenjs (npm install pptxgenjs)
const fs = require("fs");
const path = require("path");
const pptxgen = require("pptxgenjs");

const RAIZ = path.resolve(__dirname, "..");
const PASTA = path.join(RAIZ, "entregas", "empreendedorismo");
const SIMBOLO = path.join(PASTA, "marca", "simbolo-claro-512.png");

const THEME = {
  name: "Museu do Software claro",
  headFontFace: "Cambria",
  bodyFontFace: "Calibri",
  colors: {
    dk1: "23262B", lt1: "F3F0EA", dk2: "62666C", lt2: "FBFAF7",
    accent1: "2F6A62", accent2: "8E5B26", accent3: "2D5F6E", accent4: "6B4E9B", accent5: "3D7A5C", accent6: "A4512E",
    hlink: "2D5F6E", folHlink: "6B4E9B",
  },
};
const HEX = THEME.colors;
const BORDA = "D8D2C6";

// O pptxgenjs não grava as cores do tema: troca o esquema de cores do theme1.xml pelo do museu.
async function aplicarCores(arquivo, tema) {
  let JSZip;
  try { JSZip = require("jszip"); } catch { JSZip = require(require.resolve("jszip", { paths: [path.dirname(require.resolve("pptxgenjs"))] })); }
  const zip = await JSZip.loadAsync(fs.readFileSync(arquivo));
  const nomes = Object.keys(zip.files).filter((n) => /^ppt\/theme\/theme\d+\.xml$/.test(n));
  const c = tema.colors;
  const cor = (tag, hex) => `<a:${tag}><a:srgbClr val="${hex}"/></a:${tag}>`;
  const esquema = `<a:clrScheme name="${tema.name}">` + cor("dk1", c.dk1) + cor("lt1", c.lt1) + cor("dk2", c.dk2) + cor("lt2", c.lt2) +
    ["accent1", "accent2", "accent3", "accent4", "accent5", "accent6", "hlink", "folHlink"].map((k) => cor(k, c[k])).join("") + "</a:clrScheme>";
  for (const n of nomes) {
    const xml = await zip.file(n).async("string");
    zip.file(n, xml.replace(/<a:clrScheme[\s\S]*?<\/a:clrScheme>/, esquema));
  }
  fs.writeFileSync(arquivo, await zip.generateAsync({ type: "nodebuffer", compression: "DEFLATE" }));
  // entradas de pasta no ZIP atrapalham a abertura em serviços de nuvem
  try { require("child_process").execFileSync("zip", ["-dq", arquivo, "*/"]); } catch { /* sem zip: segue */ }
}

function novaApresentacao(titulo) {
  const pres = new pptxgen();
  pres.layout = "LAYOUT_WIDE"; // 13.33 x 7.5 pol.
  pres.author = "Christian Amsberg Janner, Lucca Lopes Araújo e Lucas Valadares";
  pres.title = titulo;
  pres.subject = "Projeto Integrador 2026/2 · Empreendedorismo";
  pres.theme = { headFontFace: THEME.headFontFace, bodyFontFace: THEME.bodyFontFace };
  const C = pres.SchemeColor;
  pres.defineSlideMaster({
    title: "Quadro",
    background: { color: C.background1 },
    objects: [
      { placeholder: { options: { name: "title", type: "title", x: 0.4, y: 0.25, w: 10.6, h: 0.6, fontSize: 26, bold: true, color: C.text1, align: "left", valign: "middle", margin: 0 }, text: "" } },
      { placeholder: { options: { name: "body", type: "body", x: 0.4, y: 0.82, w: 10.6, h: 0.35, fontSize: 12, color: C.text2, align: "left", valign: "top", margin: 0 }, text: "" } },
      { image: { path: SIMBOLO, x: 12.33, y: 0.25, w: 0.6, h: 0.6, altText: "Símbolo do Museu do Software" } },
      { text: { text: "Museu do Software · Projeto Integrador 2026/2 · Faculdade SENAI FATESG", options: { x: 0.4, y: 7.12, w: 9, h: 0.26, fontSize: 9, color: C.text2, margin: 0 } } },
    ],
    slideNumber: { x: 12.4, y: 7.12, w: 0.5, h: 0.26, fontSize: 9, color: HEX.dk2, align: "right" },
  });
  return pres;
}

// Bloco com título numerado e tópicos
function bloco(slide, C, { x, y, w, h, numero, titulo, itens, destaque = false, tamanho = 11.5 }) {
  slide.addShape("roundRect", {
    x, y, w, h, rectRadius: 0.08, fill: { color: destaque ? "E7EFEC" : HEX.lt2 }, line: { color: destaque ? HEX.accent1 : BORDA, width: destaque ? 1.5 : 0.75 },
    objectName: `Bloco ${numero}`,
  });
  slide.addText([
    { text: `${numero}  `, options: { color: C.accent2, bold: true } },
    { text: titulo.toUpperCase(), options: { color: C.accent1, bold: true } },
  ], { x: x + 0.14, y: y + 0.1, w: w - 0.28, h: 0.32, fontSize: 11, fontFace: THEME.headFontFace, margin: 0, valign: "top", isTextBox: true, objectName: `Título ${numero}` });
  slide.addText(itens.map((t, i) => ({ text: t, options: { bullet: { indent: 10 }, breakLine: i < itens.length - 1 } })), {
    x: x + 0.12, y: y + 0.46, w: w - 0.24, h: h - 0.56, fontSize: tamanho, color: C.text1, valign: "top", margin: 0,
    paraSpaceAfter: 3, isTextBox: true, objectName: `Itens ${numero}`,
  });
}

async function gerarBmc() {
  const pres = novaApresentacao("Business Model Canvas · Museu do Software");
  const C = pres.SchemeColor;
  const s = pres.addSlide({ masterName: "Quadro" });
  s.addText("Business Model Canvas", { placeholder: "title" });
  s.addText("O Museu do Software como produto: gratuito para quem visita, pago por instituições de ensino e por fomento", { placeholder: "body" });

  const x0 = 0.4, larg = 12.53, col = larg / 5, gap = 0.08;
  const yTopo = 1.3, hTopo = 4.2, yBase = yTopo + hTopo + gap, hBase = 1.45;
  const metade = (hTopo - gap) / 2;
  const cx = (i) => x0 + i * col + (i ? gap / 2 : 0);
  const cw = (i) => col - (i === 0 || i === 4 ? gap / 2 : gap);

  bloco(s, C, { x: cx(0), y: yTopo, w: cw(0), h: hTopo, numero: 8, titulo: "Parcerias principais", itens: [
    "Faculdades e escolas técnicas: validam o conteúdo e levam o museu às turmas",
    "Professores colaboradores na revisão dos verbetes",
    "Acervos abertos (Wikimedia Commons) para imagens com licença livre",
    "Associações do setor, como SBC e ABES, como possíveis apoiadoras",
    "Nenhuma parceria firmada até 04/12/2026",
  ] });
  bloco(s, C, { x: cx(1), y: yTopo, w: cw(1), h: metade, numero: 7, titulo: "Atividades principais", itens: [
    "Pesquisar e verificar fontes",
    "Escrever e revisar verbetes",
    "Desenvolver e manter a plataforma",
    "Conferir licenças de imagem",
  ] });
  bloco(s, C, { x: cx(1), y: yTopo + metade + gap, w: cw(1), h: metade, numero: 6, titulo: "Recursos principais", itens: [
    "Acervo: 71 verbetes com fontes e 84 imagens com licença registrada",
    "Plataforma: API Spring Boot e app Angular instalável (PWA)",
    "Conhecimento de história da computação",
  ] });
  bloco(s, C, { x: cx(2), y: yTopo, w: cw(2), h: hTopo, numero: 2, titulo: "Proposta de valor", destaque: true, tamanho: 12, itens: [
    "A história do software contada em português, com fonte verificável em cada verbete",
    "O que foi feito no Brasil lado a lado com os marcos internacionais (52 dos 71 verbetes)",
    "Interativos que mostram como funciona: máquina de Turing, JVM, Pix, recursão",
    "Percursos guiados prontos para aula",
    "Funciona no celular, instala como app e abre sem internet as páginas já visitadas",
  ] });
  bloco(s, C, { x: cx(3), y: yTopo, w: cw(3), h: metade, numero: 4, titulo: "Relacionamento", itens: [
    "Autoatendimento: navegação livre, busca e percursos",
    "Relatórios de uso anônimos para as instituições",
    "Canal de sugestões e correções (proposto)",
  ] });
  bloco(s, C, { x: cx(3), y: yTopo + metade + gap, w: cw(3), h: metade, numero: 3, titulo: "Canais", itens: [
    "Site instalável (PWA), sem loja de aplicativos",
    "Sala de aula, com o museu no projetor",
    "Indicação entre professores e eventos acadêmicos",
  ] });
  bloco(s, C, { x: cx(4), y: yTopo, w: cw(4), h: hTopo, numero: 1, titulo: "Segmentos de clientes", itens: [
    "Estudantes de computação, do técnico à graduação: usuários principais, sem custo",
    "Professores de computação e de história da tecnologia",
    "Visitantes curiosos por tecnologia",
    "Instituições de ensino: clientes pagantes (B2B)",
  ] });
  const metadeBase = (larg - gap) / 2;
  bloco(s, C, { x: x0, y: yBase, w: metadeBase, h: hBase, numero: 9, titulo: "Estrutura de custos", itens: [
    "Horas de pesquisa e curadoria (o maior custo)",
    "Hospedagem com HTTPS e domínio, obrigatórios para o PWA",
    "Manutenção do software e revisão periódica de licenças",
  ] });
  bloco(s, C, { x: x0 + metadeBase + gap, y: yBase, w: metadeBase, h: hBase, numero: 5, titulo: "Fontes de receita", itens: [
    "Licença institucional anual: percursos personalizados e relatórios de uso",
    "Editais de fomento à cultura e à educação; patrocínio de empresas do setor",
    "Gratuito para o visitante",
  ] });
  s.addText("Todos os blocos são hipóteses de projeto: nenhum foi validado com clientes ou parceiros até 04/12/2026.", {
    x: 5.6, y: 7.12, w: 6.6, h: 0.26, fontSize: 9.5, italic: true, color: C.accent2, align: "right", margin: 0, isTextBox: true, objectName: "Aviso",
  });
  s.addNotes("Business Model Canvas do Museu do Software. Ordem de leitura sugerida: segmentos (1), proposta de valor (2), canais (3), relacionamento (4), receitas (5), recursos (6), atividades (7), parcerias (8) e custos (9). Detalhes e análise de viabilidade em empreendedorismo.pdf.");

  const arquivo = path.join(PASTA, "bmc.pptx");
  await pres.writeFile({ fileName: arquivo });
  await aplicarCores(arquivo, THEME);
}

// Etiqueta que diz de onde vem cada característica da persona
const ORIGEM = {
  D: { rotulo: "Dado público", cor: HEX.accent1 },
  H: { rotulo: "Hipótese", cor: HEX.accent2 },
  F: { rotulo: "Fictício", cor: HEX.dk2 },
};

function lista(slide, C, x, y, w, h, titulo, itens, tamanho = 13) {
  slide.addText(titulo.toUpperCase(), { x, y, w, h: 0.28, fontSize: 11, bold: true, color: C.accent1, fontFace: THEME.headFontFace, margin: 0, isTextBox: true, objectName: titulo });
  const runs = [];
  itens.forEach(([origem, texto], i) => {
    runs.push({ text: `${ORIGEM[origem].rotulo}  `, options: { bold: true, color: ORIGEM[origem].cor, fontSize: tamanho - 2.5, bullet: { indent: 10 } } });
    runs.push({ text: texto, options: { color: HEX.dk1, breakLine: i < itens.length - 1 } });
  });
  slide.addText(runs, { x, y: y + 0.32, w, h: h - 0.32, fontSize: tamanho, valign: "top", margin: 0, paraSpaceAfter: 4, isTextBox: true, objectName: `${titulo} itens` });
}

function legenda(slide, C, y) {
  const itens = Object.values(ORIGEM);
  slide.addText(itens.flatMap((o, i) => [
    { text: "■ ", options: { color: o.cor } },
    { text: o.rotulo + (i < itens.length - 1 ? "     " : ""), options: { color: HEX.dk2 } },
  ]), { x: 0.4, y, w: 8, h: 0.26, fontSize: 9.5, margin: 0, isTextBox: true, objectName: "Legenda" });
}

async function gerarPersona() {
  const pres = novaApresentacao("Persona · Museu do Software");
  const C = pres.SchemeColor;

  // 1. Persona principal
  const s = pres.addSlide({ masterName: "Quadro" });
  s.addText("Persona principal: Larissa, estudante de computação", { placeholder: "title" });
  s.addText("Proto-persona construída com dados públicos nacionais; não foi validada com entrevistas", { placeholder: "body" });

  s.addShape("roundRect", { x: 0.4, y: 1.3, w: 3.5, h: 5.45, rectRadius: 0.1, fill: { color: HEX.lt2 }, line: { color: BORDA, width: 0.75 }, objectName: "Ficha" });
  s.addShape("ellipse", { x: 1.55, y: 1.5, w: 1.2, h: 1.2, fill: { color: "E7EFEC" }, line: { color: HEX.accent1, width: 1.5 }, objectName: "Avatar" });
  s.addText("L", { x: 1.55, y: 1.5, w: 1.2, h: 1.2, fontSize: 40, bold: true, color: C.accent1, fontFace: THEME.headFontFace, align: "center", valign: "middle", margin: 0, isTextBox: true, objectName: "Inicial" });
  s.addText("Ilustração sem foto: a persona é fictícia", { x: 0.55, y: 2.75, w: 3.2, h: 0.24, fontSize: 8.5, italic: true, color: C.text2, align: "center", margin: 0, isTextBox: true, objectName: "Nota avatar" });
  const ficha = [
    ["F", "20 anos; 3º período de Engenharia de Software em faculdade particular; trabalha meio período"],
    ["D", "Acessa a internet principalmente pelo celular"],
    ["F", "Celular Android intermediário"],
    ["D", "Plano de dados limitado, que às vezes acaba antes do fim do mês"],
    ["H", "Estuda no ônibus, entre as aulas e à noite; usa o notebook da faculdade"],
  ];
  lista(s, C, 0.6, 3.05, 3.1, 3.65, "Perfil", ficha, 11.5);

  lista(s, C, 4.15, 1.3, 4.25, 1.75, "Comportamentos", [
    ["H", "Procura na internet a origem dos conceitos das disciplinas"],
    ["H", "Lê em trechos curtos, no celular, em vários momentos do dia"],
  ]);
  lista(s, C, 4.15, 3.1, 4.25, 1.75, "Necessidades", [
    ["H", "Material com fonte que o professor aceite nos trabalhos"],
    ["H", "Entender como a tecnologia funciona, não só a data"],
  ]);
  lista(s, C, 4.15, 4.9, 4.25, 1.85, "Dores", [
    ["H", "Artigos longos e em inglês"],
    ["H", "Páginas que não abrem com sinal fraco ou sem dados"],
    ["H", "Conteúdo sem referência"],
  ]);

  s.addShape("roundRect", { x: 8.65, y: 1.3, w: 4.28, h: 5.45, rectRadius: 0.1, fill: { color: "E7EFEC" }, line: { color: HEX.accent1, width: 1.25 }, objectName: "Resposta" });
  s.addText("COMO O MUSEU RESPONDE", { x: 8.85, y: 1.45, w: 3.9, h: 0.28, fontSize: 11, bold: true, color: C.accent1, fontFace: THEME.headFontFace, margin: 0, isTextBox: true, objectName: "Resposta título" });
  const resposta = [
    "Verbetes curtos em português, com texto ampliado opcional",
    "Fontes em ABNT em cada verbete",
    "Interativos que mostram o funcionamento",
    "App instalado que reabre sem internet as páginas já visitadas",
    "Alvos de toque grandes e barra inferior no celular",
  ];
  s.addText(resposta.map((t, i) => ({ text: t, options: { bullet: { indent: 10 }, breakLine: i < resposta.length - 1 } })), {
    x: 8.85, y: 1.8, w: 3.9, h: 2.8, fontSize: 12.5, color: C.text1, valign: "top", margin: 0, paraSpaceAfter: 4, isTextBox: true, objectName: "Resposta itens",
  });
  s.addText([
    { text: "CENÁRIO (FICTÍCIO)", options: { bold: true, color: HEX.dk2, fontSize: 9.5, breakLine: true } },
    { text: "No ônibus, Larissa abre o app, lê o verbete do FORTRAN e segue para o de compiladores. O sinal cai num túnel; os verbetes já abertos continuam disponíveis e o app avisa que está sem conexão.", options: { fontSize: 12, color: HEX.dk1 } },
  ], { x: 8.85, y: 4.7, w: 3.9, h: 2.1, valign: "top", margin: 0, isTextBox: true, objectName: "Cenário" });
  legenda(s, C, 6.83);
  s.addNotes("Cada característica tem a origem marcada: dado público (pesquisa nacional, não medida no público do museu), hipótese da equipe ou traço fictício. Fontes no segundo slide.");

  // 2. Dados que sustentam a persona
  const d = pres.addSlide({ masterName: "Quadro" });
  d.addText("Estudos que sustentam a persona", { placeholder: "title" });
  d.addText("Dados públicos nacionais conferidos em 04/12/2026. Eles descrevem o Brasil, não o público do museu", { placeholder: "body" });
  const dados = [
    ["65%", "dos usuários de internet acessaram a rede só pelo celular em 2025 (87% nas classes D e E)", "TIC Domicílios 2025, Cetic.br"],
    ["39%", "dos usuários de celular ficaram sem pacote de dados ao menos uma vez em três meses", "TIC Domicílios 2025, Cetic.br"],
    ["38%", "dos usuários de internet estudaram on-line por conta própria", "TIC Domicílios 2025, Cetic.br"],
    ["10,6 mi", "matrículas na graduação em 2025, das quais 5,45 milhões a distância", "Censo da Educação Superior 2025, Inep"],
  ];
  const lw = 12.53 / 4;
  dados.forEach(([num, texto, fonte], i) => {
    const x = 0.4 + i * lw + (i ? 0.06 : 0);
    const w = lw - 0.12;
    d.addShape("roundRect", { x, y: 1.35, w, h: 2.9, rectRadius: 0.1, fill: { color: HEX.lt2 }, line: { color: BORDA, width: 0.75 }, objectName: `Dado ${i + 1}` });
    d.addText(num, { x: x + 0.2, y: 1.5, w: w - 0.4, h: 0.85, fontSize: 40, bold: true, color: C.accent1, fontFace: THEME.headFontFace, margin: 0, isTextBox: true, objectName: `Número ${i + 1}` });
    d.addText(texto, { x: x + 0.2, y: 2.4, w: w - 0.4, h: 1.15, fontSize: 12, color: C.text1, valign: "top", margin: 0, isTextBox: true, objectName: `Texto ${i + 1}` });
    d.addText(fonte, { x: x + 0.2, y: 3.7, w: w - 0.4, h: 0.4, fontSize: 9.5, color: C.text2, valign: "top", margin: 0, isTextBox: true, objectName: `Fonte ${i + 1}` });
  });
  d.addTable([
    [{ text: "Instituição", options: { bold: true, color: HEX.lt2, fill: { color: HEX.accent1 } } },
      { text: "Estudo", options: { bold: true, color: HEX.lt2, fill: { color: HEX.accent1 } } },
      { text: "Data", options: { bold: true, color: HEX.lt2, fill: { color: HEX.accent1 } } },
      { text: "Endereço", options: { bold: true, color: HEX.lt2, fill: { color: HEX.accent1 } } }],
    ["Cetic.br / NIC.br (CGI.br)", "TIC Domicílios 2025: resumo executivo (coleta de março a setembro de 2025)", "2026", "cetic.br/pt/pesquisa/domicilios"],
    ["Inep / MEC", "Censo da Educação Superior 2025, divulgação dos resultados (Agência Gov)", "26/11/2026", "agenciagov.ebc.com.br/noticias/202611/brasil-tem-recorde-de-estudantes-na-graduacao"],
  ], { x: 0.4, y: 4.5, w: 12.53, colW: [2.4, 4.6, 1.2, 4.33], fontSize: 10, color: HEX.dk1, border: { type: "solid", color: BORDA, pt: 0.75 }, fill: { color: HEX.lt2 }, margin: 0.06, objectName: "Fontes" });
  d.addText("Não houve entrevistas, questionários nem observação de usuários. O roteiro para validar a persona está em docs/pesquisa/entrevistas-personas.md.", {
    x: 0.4, y: 6.5, w: 12.5, h: 0.45, fontSize: 10.5, italic: true, color: C.accent2, margin: 0, isTextBox: true, objectName: "Aviso",
  });
  d.addNotes("Os números são da população brasileira. Eles sustentam as hipóteses de uso pelo celular, de plano de dados limitado e de estudo fora da sala de aula, mas não medem o público do museu.");

  // 3. Personas secundárias
  const p = pres.addSlide({ masterName: "Quadro" });
  p.addText("Personas secundárias", { placeholder: "title" });
  p.addText("Mesmo método: perfis fictícios, hipóteses a confirmar com entrevistas", { placeholder: "body" });
  const secundarias = [
    { nome: "Prof. Marcos, 45 anos, docente", perfil: [["F", "Professor de Algoritmos e de Introdução à Computação"], ["H", "Projeta conteúdo em aula e prepara a aula pelo celular"]],
      dores: [["H", "Slides genéricos, sites com anúncios e material sem fonte"]],
      resposta: "Percursos guiados, tema claro legível no projetor, referências por verbete" },
    { nome: "Seu Antônio, 62 anos, visitante curioso", perfil: [["F", "Aposentado; trabalhou com processamento de dados nos anos 1980"], ["D", "Usa a internet pelo celular, como 99% dos usuários no país"]],
      dores: [["H", "Botões pequenos, menus escondidos e jargão sem explicação"]],
      resposta: "Alvos de toque grandes, barra inferior com rótulos escritos, destaques brasileiros, busca sem acento" },
  ];
  secundarias.forEach((pp, i) => {
    const x = 0.4 + i * 6.32, w = 6.2;
    p.addShape("roundRect", { x, y: 1.35, w, h: 4.6, rectRadius: 0.1, fill: { color: HEX.lt2 }, line: { color: BORDA, width: 0.75 }, objectName: `Persona ${i + 2}` });
    p.addText(pp.nome, { x: x + 0.25, y: 1.5, w: w - 0.5, h: 0.4, fontSize: 16, bold: true, color: C.text1, fontFace: THEME.headFontFace, margin: 0, isTextBox: true, objectName: `Nome ${i + 2}` });
    lista(p, C, x + 0.25, 2.05, w - 0.5, 1.5, "Perfil", pp.perfil);
    lista(p, C, x + 0.25, 3.5, w - 0.5, 0.95, "Dores", pp.dores);
    p.addText([
      { text: "COMO O MUSEU RESPONDE", options: { bold: true, color: HEX.accent1, fontSize: 11, breakLine: true } },
      { text: pp.resposta, options: { color: HEX.dk1, fontSize: 13 } },
    ], { x: x + 0.25, y: 4.55, w: w - 0.5, h: 1.25, valign: "top", margin: 0, fontFace: THEME.bodyFontFace, isTextBox: true, objectName: `Resposta ${i + 2}` });
  });
  p.addText([
    { text: "Antipersona: ", options: { bold: true, color: HEX.dk1 } },
    { text: "pesquisador que precisa de um arquivo histórico primário. O museu é divulgação com fontes e aponta para os originais.", options: { color: HEX.dk2 } },
  ], { x: 0.4, y: 6.1, w: 12.5, h: 0.4, fontSize: 11, margin: 0, isTextBox: true, objectName: "Antipersona" });
  legenda(p, C, 6.83);

  const arquivo = path.join(PASTA, "persona.pptx");
  await pres.writeFile({ fileName: arquivo });
  await aplicarCores(arquivo, THEME);
}

(async () => {
  fs.mkdirSync(PASTA, { recursive: true });
  await gerarBmc();
  await gerarPersona();
  console.log("gerados: entregas/empreendedorismo/bmc.pptx e persona.pptx");
})();
