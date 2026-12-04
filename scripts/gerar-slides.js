// Gera entregas/apresentacao/apresentacao.pptx (apresentação de 07/12/2026). Uso: node scripts/gerar-slides.js
// Requisitos: pptxgenjs, react, react-dom, react-icons e sharp (npm install pptxgenjs react react-dom react-icons sharp)
const path = require("path");
const pptxgen = require("pptxgenjs");
const React = require("react");
const ReactDOMServer = require("react-dom/server");
const sharp = require("sharp");
const fi = require("react-icons/fi");

const RAIZ = path.resolve(__dirname, "..");
const TELAS = path.join(RAIZ, "docs", "img", "telas");
const PASTA = path.join(RAIZ, "entregas", "apresentacao");
const IMG = path.join(PASTA, "img");

const THEME = {
  name: "Museu do Software",
  headFontFace: "Cambria",
  bodyFontFace: "Calibri",
  colors: {
    dk1: "E8EEF2", lt1: "0A0E13", dk2: "9BAAB5", lt2: "141D27",
    accent1: "65DCC5", accent2: "FFB86B", accent3: "7FB6F2", accent4: "C29CF0", accent5: "6FD1A8", accent6: "F0966A",
    hlink: "65DCC5", folHlink: "C29CF0",
  },
};
const HEX = THEME.colors;

// O pptxgenjs não grava as cores do tema: troca o esquema de cores do theme1.xml pelo do museu.
async function aplicarCores(arquivo, tema) {
  const fs = require("fs");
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

async function icone(Comp, cor) {
  const svg = ReactDOMServer.renderToStaticMarkup(React.createElement(Comp, { color: "#" + cor, size: 256 }));
  const png = await sharp(Buffer.from(svg)).png().toBuffer();
  return "image/png;base64," + png.toString("base64");
}

async function main() {
  const pres = new pptxgen();
  pres.layout = "LAYOUT_WIDE"; // 13.33 x 7.5 pol.
  pres.author = "Christian Amsberg Janner, Lucca Lopes Araújo e Lucas Valadares";
  pres.title = "Museu do Software";
  pres.subject = "Projeto Integrador 2026/2";
  pres.theme = { headFontFace: THEME.headFontFace, bodyFontFace: THEME.bodyFontFace };
  const C = pres.SchemeColor;

  pres.defineSlideMaster({
    title: "Titulo",
    background: { color: C.background1 },
    objects: [
      { placeholder: { options: { name: "title", type: "title", x: 0.7, y: 2.3, w: 6.4, h: 1.6, fontSize: 48, bold: true, color: C.text1, valign: "bottom", align: "left", margin: 0 }, text: "" } },
      { placeholder: { options: { name: "body", type: "body", x: 0.7, y: 4.0, w: 6.4, h: 0.9, fontSize: 22, color: C.accent1, align: "left", margin: 0 }, text: "" } },
    ],
  });
  pres.defineSlideMaster({
    title: "Conteudo",
    background: { color: C.background1 },
    margin: [0.5, 0.6, 0.6, 0.6],
    objects: [
      { placeholder: { options: { name: "title", type: "title", x: 0.6, y: 0.4, w: 12.1, h: 0.9, fontSize: 34, bold: true, color: C.text1, valign: "middle", align: "left", margin: 0 }, text: "" } },
      { text: { text: "Museu do Software · Projeto Integrador 2026/2", options: { x: 0.6, y: 7.0, w: 6, h: 0.3, fontSize: 10, color: C.text2, margin: 0 } } },
    ],
    slideNumber: { x: 12.2, y: 7.0, w: 0.5, h: 0.3, fontSize: 10, color: C.text2, align: "right" },
  });

  const I = {
    livro: await icone(fi.FiBookOpen, HEX.accent1), lupa: await icone(fi.FiSearch, HEX.accent1),
    alerta: await icone(fi.FiAlertTriangle, HEX.accent2), bandeira: await icone(fi.FiFlag, HEX.accent2),
    celular: await icone(fi.FiSmartphone, HEX.accent1), usuario: await icone(fi.FiUser, HEX.accent1),
    usuarios: await icone(fi.FiUsers, HEX.accent3), relogio: await icone(fi.FiClock, HEX.accent1),
    cpu: await icone(fi.FiCpu, HEX.accent1), mapa: await icone(fi.FiMap, HEX.accent1),
    tema: await icone(fi.FiSun, HEX.accent1), grafico: await icone(fi.FiBarChart2, HEX.accent1),
    baixar: await icone(fi.FiDownload, HEX.accent1), semRede: await icone(fi.FiWifiOff, HEX.accent1),
    atualizar: await icone(fi.FiRefreshCw, HEX.accent1), check: await icone(fi.FiCheckCircle, HEX.accent5),
    pendente: await icone(fi.FiAlertCircle, HEX.accent2), professor: await icone(fi.FiAward, HEX.accent2),
    visitante: await icone(fi.FiCoffee, HEX.accent4), estudante: await icone(fi.FiBook, HEX.accent1),
    seta: await icone(fi.FiArrowRight, HEX.dk2),
    codigo: await icone(fi.FiCode, HEX.accent1), teste: await icone(fi.FiCheckSquare, HEX.accent5),
    layout: await icone(fi.FiLayout, HEX.accent3), curva: await icone(fi.FiTrendingUp, HEX.accent2),
    camadas: await icone(fi.FiLayers, HEX.accent4), negocio: await icone(fi.FiBriefcase, HEX.accent6),
  };

  const cartao = (s, nome, x, y, w, h) => s.addShape(pres.shapes.ROUNDED_RECTANGLE, {
    x, y, w, h, rectRadius: 0.12, fill: { color: C.background2 }, line: { color: "243241", width: 0.75 }, objectName: nome,
  });
  const linhaIcone = (s, nome, ic, x, y, titulo, texto, w = 5.4) => {
    s.addShape(pres.shapes.OVAL, { x, y, w: 0.62, h: 0.62, fill: { color: C.background2 }, line: { color: "243241", width: 0.75 }, objectName: nome + " círculo" });
    s.addImage({ data: ic, x: x + 0.15, y: y + 0.15, w: 0.32, h: 0.32, objectName: nome + " ícone" });
    s.addText([
      { text: titulo, options: { bold: true, fontSize: 17, color: C.text1, breakLine: true } },
      { text: texto, options: { fontSize: 14, color: C.text2 } },
    ], { x: x + 0.85, y: y - 0.05, w, h: 0.95, valign: "top", margin: 0, isTextBox: true, objectName: nome + " texto" });
  };
  const imagem = (s, nome, arquivo, x, y, w, h) => {
    s.addShape(pres.shapes.RECTANGLE, { x: x - 0.06, y: y - 0.06, w: w + 0.12, h: h + 0.12, fill: { color: "243241" }, line: { color: "243241" },
      shadow: { type: "outer", color: "000000", opacity: 0.45, blur: 12, offset: 4, angle: 90 }, objectName: nome + " moldura" });
    s.addImage({ path: arquivo, x, y, w, h, objectName: nome, altText: nome });
  };

  // 1. Capa
  pres.addSection({ title: "Abertura" });
  let s = pres.addSlide({ masterName: "Titulo", sectionTitle: "Abertura" });
  s.addText("{ ▮ }", { x: 0.7, y: 1.3, w: 3, h: 0.8, fontFace: "Courier New", fontSize: 40, bold: true, color: C.accent1, margin: 0, isTextBox: true, objectName: "Marca" });
  s.addText("Museu do Software", { placeholder: "title" });
  s.addText("A história por trás de cada linha de código", { placeholder: "body" });
  s.addText([
    { text: "Equipe: Christian Amsberg Janner, Lucca Lopes Araújo e Lucas Valadares", options: { color: C.text1, breakLine: true } },
    { text: "Engenharia de Software, 6º período · Faculdade SENAI FATESG", options: { breakLine: true } },
    { text: "Projeto Integrador 2026/2 · Abordagem 1, eixo Software · 07/12/2026", options: { breakLine: true } },
    { text: "Professora líder: Carmen Cecilia Centeno da Silva" },
  ], { x: 0.7, y: 5.2, w: 6.6, h: 1.4, fontSize: 14, color: C.text2, margin: 0, isTextBox: true, objectName: "Equipe e instituição" });
  imagem(s, "Página inicial do museu", path.join(TELAS, "desktop-inicio-escuro.png"), 7.5, 1.6, 5.3, 3.31);
  s.addNotes("Apresentar o projeto e a equipe: um museu web responsivo sobre a história do software, do século XIX à inteligência artificial, com destaque para o Brasil. Abordagem 1 do PI (Museu Web Responsivo), eixo Software.");

  // 2. Problema
  pres.addSection({ title: "Contexto" });
  s = pres.addSlide({ masterName: "Conteudo", sectionTitle: "Contexto" });
  s.addText("O problema: a história do software está espalhada", { placeholder: "title" });
  linhaIcone(s, "Disperso", I.alerta, 0.6, 1.8, "Conteúdo disperso e, em boa parte, em inglês", "Quem estuda precisa juntar artigos, vídeos e verbetes soltos.");
  linhaIcone(s, "Sem fonte", I.lupa, 0.6, 3.1, "Pouca fonte verificável", "Muitos textos de divulgação não dizem de onde vem a informação.");
  linhaIcone(s, "Brasil", I.bandeira, 0.6, 4.4, "A contribuição brasileira quase não aparece", "Patinho Feio, SOX, urna eletrônica e Pix raramente estão na mesma linha do tempo que Unix e Java.");
  cartao(s, "Cartão do dado", 7.6, 1.8, 5.1, 3.6);
  s.addText("65%", { x: 7.9, y: 2.0, w: 4.5, h: 1.3, fontSize: 72, bold: true, color: C.accent1, fontFace: THEME.headFontFace, margin: 0, isTextBox: true, objectName: "Dado" });
  s.addText("dos usuários de internet no Brasil acessaram a rede apenas pelo celular em 2025", { x: 7.9, y: 3.3, w: 4.5, h: 1.1, fontSize: 18, color: C.text1, margin: 0, isTextBox: true, objectName: "Dado legenda" });
  s.addText("Fonte: CETIC.br / NIC.br, TIC Domicílios 2025", { x: 7.9, y: 4.6, w: 4.5, h: 0.4, fontSize: 11, color: C.text2, margin: 0, isTextBox: true, objectName: "Dado fonte" });
  s.addText("Por isso o museu precisa funcionar bem no celular, e não só no computador.", { x: 0.6, y: 5.9, w: 12, h: 0.5, fontSize: 16, italic: true, color: C.accent2, margin: 0, isTextBox: true, objectName: "Conclusão" });
  s.addNotes("Três problemas: conteúdo disperso, pouca fonte verificável e a contribuição brasileira invisível. O dado da TIC Domicílios 2025 justifica a prioridade ao celular. É um dado nacional de contexto, não uma pesquisa com o nosso público.");

  // 3. Objetivos
  s = pres.addSlide({ masterName: "Conteudo", sectionTitle: "Contexto" });
  s.addText("Objetivos do Museu do Software", { placeholder: "title" });
  const obj = [
    [I.relogio, "Contar a história em 5 períodos", "Dos primórdios à era da IA, com fontes consultáveis em cada verbete."],
    [I.bandeira, "Colocar o Brasil na linha do tempo", "Marcos brasileiros lado a lado com os internacionais."],
    [I.cpu, "Explicar com interativos", "Máquina de Turing, Pix, atenção em modelos de linguagem e outros."],
    [I.celular, "Funcionar em qualquer aparelho", "Responsivo, instalável como aplicativo (PWA) e com registro anônimo de uso."],
  ];
  obj.forEach(([ic, t, d], i) => {
    const x = 0.6 + (i % 2) * 6.15, y = 1.8 + Math.floor(i / 2) * 2.1;
    cartao(s, "Objetivo " + (i + 1), x, y, 5.95, 1.8);
    s.addImage({ data: ic, x: x + 0.35, y: y + 0.35, w: 0.5, h: 0.5, objectName: "Objetivo ícone " + (i + 1) });
    s.addText([{ text: t, options: { bold: true, fontSize: 19, color: C.text1, breakLine: true } }, { text: d, options: { fontSize: 15, color: C.text2 } }],
      { x: x + 1.1, y: y + 0.3, w: 4.6, h: 1.3, valign: "top", margin: 0, isTextBox: true, objectName: "Objetivo texto " + (i + 1) });
  });
  s.addNotes("Quatro objetivos. O último liga o produto aos requisitos de Construção de Software II: a API grava cada interação com data e hora, tipo, tela e sessão.");

  // 4. Público e personas
  s = pres.addSlide({ masterName: "Conteudo", sectionTitle: "Contexto" });
  s.addText("Para quem é o museu", { placeholder: "title" });
  const pers = [
    [I.estudante, "Larissa, 20 anos", "Estudante de Engenharia de Software", "Estuda pelo celular no ônibus e precisa de fontes aceitas pelos professores."],
    [I.professor, "Prof. Marcos, 45 anos", "Professor de Algoritmos", "Quer mostrar em aula, em poucos minutos, como uma ideia evoluiu."],
    [I.visitante, "Seu Antônio, 62 anos", "Visitante curioso", "Trabalhou com processamento de dados e quer relembrar o que usou."],
  ];
  pers.forEach(([ic, n, p, d], i) => {
    const x = 0.6 + i * 4.1;
    cartao(s, "Persona " + (i + 1), x, 1.7, 3.85, 3.9);
    s.addImage({ data: ic, x: x + 0.35, y: 2.0, w: 0.6, h: 0.6, objectName: "Persona ícone " + (i + 1) });
    s.addText([{ text: n, options: { bold: true, fontSize: 20, color: C.text1, breakLine: true } }, { text: p, options: { fontSize: 14, color: C.accent1, breakLine: true } },
      { text: " ", options: { fontSize: 8, breakLine: true } }, { text: d, options: { fontSize: 15, color: C.text2 } }],
      { x: x + 0.35, y: 2.8, w: 3.2, h: 2.6, valign: "top", margin: 0, isTextBox: true, objectName: "Persona texto " + (i + 1) });
  });
  s.addImage({ data: I.pendente, x: 0.6, y: 5.95, w: 0.32, h: 0.32, objectName: "Aviso ícone" });
  s.addText("Personas provisórias: hipóteses de projeto, ainda não validadas com entrevistas (roteiro pronto em docs/pesquisa).", {
    x: 1.05, y: 5.85, w: 11.6, h: 0.55, fontSize: 14, color: C.accent2, margin: 0, isTextBox: true, objectName: "Aviso personas" });
  s.addNotes("Três perfis: estudante, professor e visitante. Deixar claro que são hipóteses; não houve entrevistas. O roteiro de entrevistas e a ficha de registro estão prontos para validar.");

  // 5. Eixos
  pres.addSection({ title: "Produto" });
  s = pres.addSlide({ masterName: "Conteudo", sectionTitle: "Produto" });
  s.addText("Eixo temático: Software", { placeholder: "title" });
  s.addText("O PI define quatro eixos, um por grupo", { x: 0.6, y: 1.55, w: 5.6, h: 0.45, fontSize: 16, bold: true, color: C.text2, margin: 0, isTextBox: true, objectName: "Eixos do PI título" });
  ["Segurança da Computação", "Hardware", "Software", "Inteligência Artificial"].forEach((e, i) => {
    const sw = e === "Software";
    s.addShape(pres.shapes.ROUNDED_RECTANGLE, { x: 0.6, y: 2.15 + i * 0.95, w: 5.6, h: 0.75, rectRadius: 0.12,
      fill: { color: sw ? C.accent1 : C.background2 }, line: { color: "243241", width: 0.75 }, objectName: "Eixo " + e });
    s.addText(sw ? e + "  ·  nosso grupo" : e, { x: 0.9, y: 2.15 + i * 0.95, w: 5.1, h: 0.75, fontSize: 17, bold: sw, color: sw ? C.background1 : C.text2,
      valign: "middle", margin: 0, isTextBox: true, objectName: "Eixo texto " + e });
  });
  s.addText("Dentro do eixo, quatro categorias propostas pela equipe", { x: 6.9, y: 1.55, w: 5.8, h: 0.45, fontSize: 16, bold: true, color: C.text2, margin: 0, isTextBox: true, objectName: "Categorias título" });
  s.addChart(pres.charts.BAR, [{ name: "Verbetes", labels: ["Sistemas e plataformas", "Fundamentos e linguagens", "Sociedade e mercado", "Contexto de hardware"], values: [32, 22, 12, 5] }], {
    x: 6.9, y: 2.1, w: 5.8, h: 3.7, barDir: "bar", showValue: true, dataLabelPosition: "outEnd", dataLabelColor: HEX.dk1, dataLabelFontSize: 14, dataLabelFontFace: "+mn-lt",
    chartColors: [HEX.accent1], showLegend: false, catAxisLabelColor: HEX.dk1, catAxisLabelFontFace: "+mn-lt", catAxisLabelFontSize: 13, catAxisOrientation: "maxMin",
    valAxisHidden: true, valGridLine: { style: "none" }, catGridLine: { style: "none" }, objectName: "Gráfico de verbetes por categoria",
  });
  s.addText("Categorias da equipe: não aparecem no enunciado; confirmação pedida ao professor.", { x: 0.6, y: 6.15, w: 12.1, h: 0.4, fontSize: 13, color: C.accent2, margin: 0, isTextBox: true, objectName: "Ressalva categorias" });
  s.addNotes("O enunciado define quatro eixos (Segurança, Hardware, Software e IA), e cada grupo fica com um. O nosso é Software. Para organizar o acervo, a equipe dividiu o eixo em quatro categorias, que servem de filtro na linha do tempo. Essa divisão é nossa e foi submetida ao professor.");

  // 6. Acervo
  s = pres.addSlide({ masterName: "Conteudo", sectionTitle: "Produto" });
  s.addText("Um acervo de 71 verbetes em cinco períodos", { placeholder: "title" });
  s.addChart(pres.charts.BAR, [{ name: "Verbetes", labels: ["Primórdios", "Fundação", "Expansão", "Internet", "Era Digital e IA"], values: [5, 14, 19, 21, 12] }], {
    x: 0.6, y: 1.6, w: 7.2, h: 4.9, barDir: "col", showValue: true, dataLabelPosition: "outEnd", dataLabelColor: HEX.dk1, dataLabelFontSize: 14,
    dataLabelFontFace: "+mn-lt", chartColors: ["D6B27A", "F0966A", "6FD1A8", "7FB6F2", "C29CF0"], showLegend: false,
    catAxisLabelColor: HEX.dk2, valAxisLabelColor: HEX.dk2, catAxisLabelFontFace: "+mn-lt", valAxisLabelFontFace: "+mn-lt", catAxisLabelFontSize: 13,
    valAxisHidden: true, valGridLine: { style: "none" }, catGridLine: { style: "none" }, showTitle: true, title: "Verbetes por período",
    titleColor: HEX.dk1, titleFontFace: "+mn-lt", titleFontSize: 15, objectName: "Gráfico de verbetes por período",
  });
  const nums = [["84", "imagens com crédito e licença registrados"], ["52", "verbetes com destaque brasileiro"], ["50 · 42 · 7", "personagens · tecnologias · percursos guiados"]];
  nums.forEach(([n, t], i) => {
    s.addText(n, { x: 8.3, y: 1.7 + i * 1.6, w: 4.4, h: 0.8, fontSize: i === 2 ? 36 : 48, bold: true, color: C.accent1, fontFace: THEME.headFontFace, margin: 0, isTextBox: true, objectName: "Número " + (i + 1) });
    s.addText(t, { x: 8.3, y: 2.5 + i * 1.6, w: 4.4, h: 0.6, fontSize: 15, color: C.text2, margin: 0, isTextBox: true, objectName: "Número legenda " + (i + 1) });
  });
  s.addNotes("O acervo nasce numa planilha de pesquisa, com fonte para cada afirmação, e vira migração do banco por scripts. Todos os 71 verbetes têm texto ampliado; 68 têm imagem e os outros 3 têm um interativo no lugar.");

  // 6. Arquitetura
  s = pres.addSlide({ masterName: "Conteudo", sectionTitle: "Produto" });
  s.addText("Arquitetura: conteúdo como código", { placeholder: "title" });
  const caixas = [
    ["Planilha de pesquisa", "fontes, datas, licenças"], ["Scripts Python", "validam e geram SQL"], ["Flyway + banco", "H2 (perfil PostgreSQL)"],
    ["API Spring Boot", "Java 21 · 16 rotas REST"], ["App Angular 22", "PWA com service worker"],
  ];
  caixas.forEach(([t, d], i) => {
    const x = 0.6 + i * 2.5;
    cartao(s, "Etapa " + (i + 1), x, 2.2, 2.05, 1.6);
    s.addText([{ text: t, options: { bold: true, fontSize: 16, color: C.text1, breakLine: true } }, { text: d, options: { fontSize: 13, color: C.text2 } }],
      { x: x + 0.15, y: 2.35, w: 1.75, h: 1.3, valign: "middle", align: "center", margin: 0, isTextBox: true, objectName: "Etapa texto " + (i + 1) });
    if (i < 4) s.addImage({ data: I.seta, x: x + 2.1, y: 2.85, w: 0.32, h: 0.32, objectName: "Seta " + (i + 1) });
  });
  linhaIcone(s, "Interações", I.grafico, 0.6, 4.5, "Cada ação do visitante vira um registro", "POST /api/interacoes grava data e hora, tipo de evento, tela e sessão; /uso mostra as estatísticas.", 4.6);
  linhaIcone(s, "Camadas", I.mapa, 6.6, 4.5, "API em camadas, front reativo", "Controller → Service → Repository, DTOs imutáveis; Angular com signals e rotas sob demanda.", 4.9);
  s.addText("Angular + PWA no lugar de React Native: arquitetura autorizada pela professora líder do PI e pelo professor de Construção de Software II.", { x: 0.6, y: 6.25, w: 12.1, h: 0.35, fontSize: 13, italic: true, color: C.text2, margin: 0, isTextBox: true, objectName: "Autorização" });
  s.addNotes("O conteúdo não é digitado no banco: sai da planilha, passa por scripts que validam slugs, imagens e links, e vira migração repetível do Flyway. A API Spring entrega o acervo e registra as interações; o Angular consome a mesma API no computador e no celular.");

  // 7. Funcionalidades
  s = pres.addSlide({ masterName: "Conteudo", sectionTitle: "Produto" });
  s.addText("O que o visitante encontra", { placeholder: "title" });
  const funcs = [[I.relogio, "Linha do tempo e períodos"], [I.livro, "Verbetes com fontes e imagens licenciadas"], [I.lupa, "Busca sem acento (Ctrl+K)"],
    [I.mapa, "Percursos guiados"], [I.tema, "Temas claro e escuro"], [I.grafico, "Página de uso do museu (/uso)"]];
  funcs.forEach(([ic, t], i) => {
    s.addShape(pres.shapes.OVAL, { x: 0.6, y: 1.75 + i * 0.8, w: 0.55, h: 0.55, fill: { color: C.background2 }, line: { color: "243241", width: 0.75 }, objectName: "Função círculo " + (i + 1) });
    s.addImage({ data: ic, x: 0.73, y: 1.88 + i * 0.8, w: 0.29, h: 0.29, objectName: "Função ícone " + (i + 1) });
    s.addText(t, { x: 1.35, y: 1.75 + i * 0.8, w: 4.2, h: 0.55, fontSize: 17, color: C.text1, valign: "middle", margin: 0, isTextBox: true, objectName: "Função " + (i + 1) });
  });
  imagem(s, "Página de um período", path.join(TELAS, "desktop-periodo-escuro.png"), 5.9, 1.75, 6.8, 4.25);
  s.addNotes("Aqui entra a demonstração ao vivo (roteiro em entregas/apresentacao/roteiro.md). Se a internet falhar, os slides seguintes mostram as telas.");

  // 8. Interativos
  s = pres.addSlide({ masterName: "Conteudo", sectionTitle: "Produto" });
  s.addText("Interativos explicam como as coisas funcionam", { placeholder: "title" });
  const inter = [["interativo-turing.png", "Máquina de Turing que soma 1", 1664 / 1304], ["interativo-pix.png", "O caminho de um Pix em seis etapas", 1664 / 1274], ["interativo-atencao.png", "Atenção em um modelo de linguagem", 1664 / 690]];
  inter.forEach(([arq, leg, r], i) => {
    const x = 0.6 + i * 4.1, w = 3.85, h = w / r;
    imagem(s, leg, path.join(IMG, arq), x, 1.9, w, h);
    s.addText(leg, { x, y: 1.9 + h + 0.25, w, h: 0.45, fontSize: 15, color: C.text1, bold: true, margin: 0, isTextBox: true, objectName: "Legenda " + (i + 1) });
  });
  s.addNotes("Os interativos são componentes Angular dentro do texto dos verbetes. Mostrar ao vivo a máquina de Turing (botão Próximo passo) e o Pix.");

  // 9. Mobile
  pres.addSection({ title: "Mobile e testes" });
  s = pres.addSlide({ masterName: "Conteudo", sectionTitle: "Mobile e testes" });
  s.addText("No celular, a mesma API com navegação própria", { placeholder: "title" });
  [["celular-inicio-escuro.png", "Início"], ["celular-menu-escuro.png", "Menu Mais"], ["celular-verbete-escuro.png", "Verbete"]].forEach(([arq, leg], i) => {
    const x = 0.7 + i * 2.55;
    imagem(s, "Celular: " + leg, path.join(TELAS, arq), x, 1.6, 2.25, 4.87);
  });
  const mob = [["Barra inferior", "Início, Linha do tempo, Buscar, Percursos e Mais"], ["Toque confortável", "alvos de pelo menos 44 px em telas de toque"],
    ["Sem rolagem lateral", "0 falhas em 86 páginas, de 320 a 1440 px de largura (emulação)"]];
  mob.forEach(([t, d], i) => {
    s.addText([{ text: t, options: { bold: true, fontSize: 18, color: C.text1, breakLine: true } }, { text: d, options: { fontSize: 15, color: C.text2 } }],
      { x: 8.6, y: 1.8 + i * 1.5, w: 4.1, h: 1.2, valign: "top", margin: 0, isTextBox: true, objectName: "Mobile " + (i + 1) });
  });
  s.addNotes("Mesmo código e mesma API: o layout muda abaixo de 768 px. Os números vêm do script testar-responsividade.py, rodado em Chromium com toque emulado.");

  // 10. PWA
  s = pres.addSlide({ masterName: "Conteudo", sectionTitle: "Mobile e testes" });
  s.addText("Instalável como aplicativo, sem loja", { placeholder: "title" });
  linhaIcone(s, "Instalar", I.baixar, 0.6, 1.8, "Instalar", "Android: menu Mais → Instalar o aplicativo. iPhone: Safari → Compartilhar → Adicionar à Tela de Início.", 5.6);
  linhaIcone(s, "Offline", I.semRede, 0.6, 3.05, "Sem internet, com honestidade", "Abrem a interface e as páginas já visitadas. Busca, registro de uso e fotos externas precisam de conexão.", 5.6);
  linhaIcone(s, "Atualizar", I.atualizar, 0.6, 4.3, "Aviso de nova versão", "O app avisa quando há versão nova e atualiza com um toque.", 5.6);
  cartao(s, "Situação dos testes do PWA", 7.4, 1.8, 5.3, 2.6);
  s.addImage({ data: I.check, x: 7.7, y: 2.1, w: 0.38, h: 0.38, objectName: "Emulação ícone" });
  s.addText([{ text: "Emulação no Chromium", options: { bold: true, fontSize: 17, color: C.text1, breakLine: true } }, { text: "11 de 11 verificações OK, mais a troca de versão", options: { fontSize: 14, color: C.text2 } }],
    { x: 8.25, y: 2.0, w: 4.2, h: 0.9, margin: 0, isTextBox: true, objectName: "Emulação" });
  s.addImage({ data: I.pendente, x: 7.7, y: 3.25, w: 0.38, h: 0.38, objectName: "Celular ícone" });
  s.addText([{ text: "Celular físico", options: { bold: true, fontSize: 17, color: C.text1, breakLine: true } }, { text: "Instalação e uso sem internet em aparelho real: ainda não testados", options: { fontSize: 14, color: C.accent2 } }],
    { x: 8.25, y: 3.15, w: 4.2, h: 1.1, margin: 0, isTextBox: true, objectName: "Celular físico" });
  s.addText("Service worker exige HTTPS ou localhost: Android pelo cabo USB, iPhone com HTTPS local. Nada exposto à internet.", { x: 7.4, y: 4.7, w: 5.3, h: 0.7, fontSize: 14, color: C.text2, margin: 0, isTextBox: true, objectName: "HTTPS" });
  s.addNotes("Explicar a diferença entre testado por emulação e testado em aparelho real. Se o teste no celular for feito antes da apresentação, trocar o texto do cartão pelo resultado registrado em docs/testes.md, seção 6.");

  // 11. Testes
  s = pres.addSlide({ masterName: "Conteudo", sectionTitle: "Mobile e testes" });
  s.addText("Testes e resultados obtidos", { placeholder: "title" });
  const tiles = [["48", "testes da API", "JUnit 5 e Mockito · 0 falhas"], ["96%", "das linhas da API cobertas", "JaCoCo · 88% dos desvios"], ["28", "testes do front-end", "Vitest · 0 falhas"],
    ["224", "requisições sem diferença", "API em PostgreSQL 16 comparada ao H2"], ["0", "violações de acessibilidade", "axe-core e revisão complementar"], ["0", "falhas de responsividade", "7 larguras × 86 páginas · PWA 11/11"]];
  tiles.forEach(([n, t, d], i) => {
    const x = 0.6 + (i % 3) * 4.1, y = 1.7 + Math.floor(i / 3) * 2.3;
    cartao(s, "Resultado " + (i + 1), x, y, 3.85, 2.0);
    s.addText(n, { x: x + 0.3, y: y + 0.2, w: 3.3, h: 0.85, fontSize: 44, bold: true, color: C.accent1, fontFace: THEME.headFontFace, margin: 0, isTextBox: true, objectName: "Resultado número " + (i + 1) });
    s.addText([{ text: t, options: { bold: true, fontSize: 16, color: C.text1, breakLine: true } }, { text: d, options: { fontSize: 13, color: C.text2 } }],
      { x: x + 0.3, y: y + 1.05, w: 3.3, h: 0.8, margin: 0, isTextBox: true, objectName: "Resultado texto " + (i + 1) });
  });
  s.addText("Resultados de 03/12/2026, em ambiente de desenvolvimento. Ainda sem teste com usuários, leitor de tela ou celular real.", { x: 0.6, y: 6.35, w: 12.1, h: 0.4, fontSize: 13, color: C.text2, margin: 0, isTextBox: true, objectName: "Ressalva" });
  s.addNotes("Todos os números são de 03/12/2026, em ambiente Linux em nuvem usado no desenvolvimento (ver docs/testes.md). Cobertura alta não quer dizer código sem defeito: mostra o que os testes executam. Contar os dois achados: a revisão de acessibilidade encontrou 3 problemas, corrigidos; a comparação entre PostgreSQL e H2 encontrou uma ordem de fontes que dependia do banco, também corrigida. Se a suíte for rodada de novo no Windows antes da apresentação, atualizar a data.");

  // Produtos das disciplinas
  pres.addSection({ title: "Produtos das disciplinas" });
  s = pres.addSlide({ masterName: "Conteudo", sectionTitle: "Produtos das disciplinas" });
  s.addText("Seis produtos, um museu", { placeholder: "title" });
  const produtos = [
    [I.codigo, "Construção de Software II", "App Angular/PWA e API Spring Boot", "Cada interação gravada com data e hora, tipo, tela e sessão"],
    [I.teste, "Teste de Software", "Dois testes de unidade documentados", "JUnit 5 e Mockito: relógio fixo e sessão inexistente"],
    [I.layout, "Interação Humano-Computador", "Projeto de interação", "12 problemas da avaliação heurística, todos corrigidos"],
    [I.curva, "Análise e Projeto de Algoritmos", "Relatório técnico com experimento", "Com 128 mil itens, a inserção foi cerca de 70 vezes mais lenta"],
    [I.camadas, "Paradigmas de Programação", "Orientação a objetos, funcional e reativo", "Os 10 critérios com trechos reais de Java e Angular"],
    [I.negocio, "Empreendedorismo", "Canvas, marca e persona", "Gratuito para quem visita; licença para instituições"],
  ];
  produtos.forEach(([ic, disc, prod, fato], i) => {
    const x = 0.6 + (i % 3) * 4.1, y = 1.65 + Math.floor(i / 3) * 2.45;
    cartao(s, "Produto " + (i + 1), x, y, 3.85, 2.2);
    s.addImage({ data: ic, x: x + 0.3, y: y + 0.3, w: 0.42, h: 0.42, objectName: "Produto ícone " + (i + 1) });
    s.addText(disc, { x: x + 0.9, y: y + 0.25, w: 2.8, h: 0.55, fontSize: 13, bold: true, color: C.accent1, valign: "middle", margin: 0, isTextBox: true, objectName: "Produto disciplina " + (i + 1) });
    s.addText([{ text: prod, options: { bold: true, fontSize: 16, color: C.text1, breakLine: true } }, { text: fato, options: { fontSize: 13, color: C.text2 } }],
      { x: x + 0.3, y: y + 0.95, w: 3.3, h: 1.1, valign: "top", margin: 0, isTextBox: true, objectName: "Produto texto " + (i + 1) });
  });
  s.addText("Cada produto tem PDF e arquivo editável na pasta entregas/ENTREGA_FINAL.", { x: 0.6, y: 6.6, w: 12.1, h: 0.3, fontSize: 12, color: C.text2, margin: 0, isTextBox: true, objectName: "Onde estão" });
  s.addNotes("Um minuto para mostrar que cada disciplina tem o seu produto. Construção de Software II: o próprio sistema e a documentação. Teste de Software: os dois testes de unidade do serviço de interações. IHC: o projeto de interação, com a avaliação heurística; não houve protótipo antes da implementação, e isso está dito no documento. Algoritmos: o relatório sobre a evolução da computação e a complexidade, com o experimento de ordenação. Paradigmas: onde cada paradigma aparece no código. Empreendedorismo: o próximo slide.");

  s = pres.addSlide({ masterName: "Conteudo", sectionTitle: "Produtos das disciplinas" });
  s.addText("O museu como produto", { placeholder: "title" });
  imagem(s, "Business Model Canvas", path.join(IMG, "bmc.png"), 0.7, 1.75, 7.1, 3.99);
  s.addText("Business Model Canvas: nove blocos, todos ainda hipóteses", { x: 0.6, y: 5.95, w: 7.3, h: 0.35, fontSize: 13, color: C.text2, margin: 0, isTextBox: true, objectName: "Legenda BMC" });
  s.addImage({ path: path.join(IMG, "logo-escuro.png"), x: 8.3, y: 1.7, w: 4.4, h: 0.97, objectName: "Logotipo", altText: "Logotipo do Museu do Software" });
  s.addText([
    { text: "Quem paga", options: { bold: true, fontSize: 16, color: C.accent1, breakLine: true } },
    { text: "Instituições de ensino (licença) e editais de fomento; gratuito para o visitante", options: { fontSize: 14, color: C.text1, breakLine: true } },
    { text: " ", options: { fontSize: 8, breakLine: true } },
    { text: "Persona principal", options: { bold: true, fontSize: 16, color: C.accent1, breakLine: true } },
    { text: "Larissa, estudante que lê pelo celular. No Brasil, 65% acessam a internet só pelo celular e 39% já ficaram sem dados (TIC Domicílios 2025)", options: { fontSize: 14, color: C.text1 } },
  ], { x: 8.3, y: 3.0, w: 4.4, h: 3.2, valign: "top", margin: 0, isTextBox: true, objectName: "Modelo e persona" });
  s.addNotes("O Canvas trata o museu como produto: gratuito para quem visita, pago por instituições de ensino, com relatórios de uso, e por editais. A marca junta o museu, com a serifa, e o código, com as chaves e o cursor. A persona usa dados públicos reais, mas não houve entrevistas: tudo está marcado como hipótese.");

  // 12. Limitações
  pres.addSection({ title: "Fechamento" });
  s = pres.addSlide({ masterName: "Conteudo", sectionTitle: "Fechamento" });
  s.addText("Limitações e próximos passos", { placeholder: "title" });
  cartao(s, "Limitações", 0.6, 1.8, 5.95, 3.7);
  cartao(s, "Próximos passos", 6.75, 1.8, 5.95, 3.7);
  s.addText("Limitações", { x: 0.95, y: 2.05, w: 5.3, h: 0.5, fontSize: 20, bold: true, color: C.accent2, margin: 0, isTextBox: true, objectName: "Limitações título" });
  s.addText([
    { text: "Sem teste de usabilidade com pessoas", options: { bullet: true, breakLine: true } },
    { text: "Leitor de tela real não verificado", options: { bullet: true, breakLine: true } },
    { text: "PWA ainda não testado em celular real", options: { bullet: true, breakLine: true } },
    { text: "Fotos dependem de sites externos", options: { bullet: true, breakLine: true } },
    { text: "Sem protótipo de interface anterior à implementação", options: { bullet: true } },
  ], { x: 0.95, y: 2.65, w: 5.3, h: 2.7, fontSize: 15, color: C.text1, paraSpaceAfter: 8, valign: "top", margin: 0, isTextBox: true, objectName: "Limitações lista" });
  s.addText("Próximos passos", { x: 7.1, y: 2.05, w: 5.3, h: 0.5, fontSize: 20, bold: true, color: C.accent1, margin: 0, isTextBox: true, objectName: "Próximos título" });
  s.addText([
    { text: "Aplicar o roteiro de usabilidade (SUS) e as entrevistas", options: { bullet: true, breakLine: true } },
    { text: "Novos verbetes: interfaces gráficas, Android, Git", options: { bullet: true, breakLine: true } },
    { text: "Hospedar com HTTPS e PostgreSQL", options: { bullet: true, breakLine: true } },
    { text: "Canal para sugestões e correções de conteúdo", options: { bullet: true } },
  ], { x: 7.1, y: 2.65, w: 5.3, h: 2.7, fontSize: 15, color: C.text1, paraSpaceAfter: 8, valign: "top", margin: 0, isTextBox: true, objectName: "Próximos lista" });
  s.addNotes("Mostrar as limitações com franqueza: o que foi verificado por ferramentas e o que depende de pessoas e aparelhos reais. A versão móvel em Angular (PWA) no lugar de React Native foi autorizada pela professora líder do PI e pelo professor de Construção de Software II. Mencionar aqui o uso de ferramentas de IA como apoio (trecho no roteiro).");

  // 13. Conclusão
  s = pres.addSlide({ masterName: "Titulo", sectionTitle: "Fechamento" });
  s.addText("{ ▮ }", { x: 0.7, y: 1.3, w: 3, h: 0.8, fontFace: "Courier New", fontSize: 40, bold: true, color: C.accent1, margin: 0, isTextBox: true, objectName: "Marca final" });
  s.addText("Obrigado", { placeholder: "title" });
  s.addText("Christian Amsberg Janner · Lucca Lopes Araújo · Lucas Valadares", { x: 0.7, y: 4.9, w: 6.6, h: 0.45, fontSize: 15, color: C.text1, margin: 0, isTextBox: true, objectName: "Equipe final" });
  s.addText("Software tem história, e ela cabe no bolso", { placeholder: "body" });
  s.addText([
    { text: "71 verbetes com fontes, do século XIX à IA", options: { bullet: true, breakLine: true } },
    { text: "O Brasil na mesma linha do tempo do mundo", options: { bullet: true, breakLine: true } },
    { text: "Uma API, um app, qualquer aparelho", options: { bullet: true } },
  ], { x: 7.6, y: 2.4, w: 5.1, h: 2.4, fontSize: 18, color: C.text1, paraSpaceAfter: 10, margin: 0, isTextBox: true, objectName: "Resumo final" });
  s.addText("github.com/calemao/museu-do-software", { x: 0.7, y: 5.7, w: 6.4, h: 0.5, fontSize: 14, color: C.text2, fontFace: "Courier New", margin: 0, isTextBox: true, objectName: "Repositório" });
  s.addNotes("Fechar com as três ideias e abrir para perguntas.");

  const saida = path.join(PASTA, "apresentacao.pptx");
  await pres.writeFile({ fileName: saida });
  await aplicarCores(saida, THEME);
  console.log("gerado:", saida);
}

main().catch((e) => { console.error(e); process.exit(1); });
