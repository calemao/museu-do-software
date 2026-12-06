#!/usr/bin/env node
// Gera as duas migrações repetíveis do acervo a partir de conteudo/ (exportações da planilha de pesquisa):
//
//   R__acervo_e_cronologia.sql  cronologia de todos os eventos (colunas J-M da aba Eventos), correções de datas,
//                               títulos e resumos, e eventos, personagens, tecnologias, exposições e relações
//                               acrescentados depois da V3 (upsert idempotente);
//   R__textos_e_midias.sql      texto ampliado de cada verbete (conteudo/textos/<slug>.md) e imagens
//                               (conteudo/midias.txt).
//
// A V3 (conteúdo inicial) já foi aplicada e não muda. Por serem repetíveis (R__), o Flyway reaplica estes
// arquivos sempre que mudam; não é preciso apagar api/data.
//
// Uso: node scripts/gerar-migracoes.mjs

import { existsSync, readFileSync, readdirSync, writeFileSync } from "node:fs";
import { basename, dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const RAIZ = join(dirname(fileURLToPath(import.meta.url)), "..");
const CONTEUDO = join(RAIZ, "conteudo");
const MIGRACOES = join(RAIZ, "api/src/main/resources/db/migration");
const V3 = join(MIGRACOES, "V3__conteudo_inicial.sql");
const ACERVO = join(MIGRACOES, "R__acervo_e_cronologia.sql");
const TEXTOS = join(MIGRACOES, "R__textos_e_midias.sql");
const APP_SHARED = join(RAIZ, "app/src/app/shared");
const SEP = " || ";
const ORIGEM = "acervo"; // fontes dos registros novos; apagadas e recriadas a cada execução
const ACESSO_TEXTOS = "2026-11-27";

const ler = (caminho) => readFileSync(caminho, "utf8");
const linhasDe = (texto) => texto.split(/\r\n|\r|\n/);

function falhar(msg) {
  console.error(msg);
  process.exit(1);
}

// ---------------------------------------------------------------- tabelas fixas

const PERIODOS = [
  ["primordios", null, 1949], ["fundacao", 1950, 1969], ["expansao", 1970, 1989],
  ["internet", 1990, 2009], ["era-digital", 2010, null],
];
const PERIODO_POR_NUMERO = Object.fromEntries(PERIODOS.map((p, i) => [i + 1, p[0]]));
const FAIXA = Object.fromEntries(PERIODOS.map((p) => [p[0], [p[1], p[2]]]));

// categoria fechada (coluna "Tipo" da planilha -> código)
const CATEGORIA = {
  "Algoritmo / marco teórico": "TEORIA", "Marco teórico": "TEORIA", "Arquitetura / documento": "TEORIA",
  "Evento / disciplina": "TEORIA", "Metodologia": "TEORIA", "Artigo científico / IA": "TEORIA",
  "Linguagem de programação": "LINGUAGEM",
  "Ferramenta / compilador": "FERRAMENTA", "Ferramenta / infraestrutura": "FERRAMENTA", "Ferramenta / busca": "FERRAMENTA",
  "Sistema operacional": "SISTEMA_OPERACIONAL", "Sistema operacional / produto": "SISTEMA_OPERACIONAL",
  "Sistema operacional / software livre": "SISTEMA_OPERACIONAL",
  "Plataforma / internet": "PLATAFORMA", "Plataforma / distribuição": "PLATAFORMA",
  "Plataforma / comércio eletrônico": "PLATAFORMA", "Plataforma / portal": "PLATAFORMA",
  "Sistema / governo eletrônico": "SISTEMA", "Governo eletrônico": "SISTEMA", "Governo eletrônico / sistemas": "SISTEMA",
  "Governo eletrônico / plataforma": "SISTEMA", "Sistema / pagamentos": "SISTEMA", "Sistema / finanças": "SISTEMA",
  "Sistema / aplicação": "SISTEMA", "Sistema / ciência e tecnologia": "SISTEMA", "Marco de software": "SISTEMA",
  "Produto / IA": "PRODUTO",
  "Legislação": "LEGISLACAO", "Legislação / segurança": "LEGISLACAO",
  "Movimento / projeto": "INSTITUICAO", "Empresa / mercado de software": "INSTITUICAO", "Empresa / fintech": "INSTITUICAO",
  "Instituição / mercado de software": "INSTITUICAO", "Instituição (contexto)": "INSTITUICAO", "Governança / internet": "INSTITUICAO",
  "Contexto (hardware)": "HARDWARE",
};
const EIXO_DA_CATEGORIA = {
  TEORIA: "fundamentos-e-linguagens", LINGUAGEM: "fundamentos-e-linguagens", FERRAMENTA: "fundamentos-e-linguagens",
  SISTEMA_OPERACIONAL: "sistemas-e-plataformas", PLATAFORMA: "sistemas-e-plataformas",
  SISTEMA: "sistemas-e-plataformas", PRODUTO: "sistemas-e-plataformas",
  LEGISLACAO: "sociedade-e-mercado", INSTITUICAO: "sociedade-e-mercado",
  HARDWARE: "contexto-de-hardware",
};
const ALIASES = { // nomes curtos usados nas abas -> título completo do evento
  "str": "Sistema de Pagamentos Brasileiro e o STR",
  "criacao do cgi.br": "Criação do Comitê Gestor da Internet no Brasil (CGI.br)",
  "fundacao da sbc": "Fundação da Sociedade Brasileira de Computação (SBC)",
};
const TLDS = new Set(["com", "org", "br", "uk", "gov", "edu", "net", "io", "br/", "int", "info", "mil", "co", "cr", "ch", "de"]);
const RE_URL = /^[\p{L}\p{N}_.-]+\.([a-z]{2,})(\/\S*)?$/iu;

// ---------------------------------------------------------------- utilitários

const sql = (v) => (v === null || v === undefined ? "NULL" : "'" + String(v).replaceAll("'", "''") + "'");
const num = (v) => (v === null || v === undefined ? "NULL" : String(Math.trunc(v)));
const corte = (s, n) => [...s].slice(0, n).join(""); // por caractere, como o fatiamento do Python
const unicos = (lista) => [...new Set(lista)];
const semAcento = (t) => t.normalize("NFD").replace(/[^\x00-\x7f]/g, "");

function slug(texto, limite = 100) {
  const base = semAcento(texto).toLowerCase().replace(/[^a-z0-9]+/g, "-").replace(/^-+|-+$/g, "");
  return base.slice(0, limite).replace(/-+$/, "");
}

function lerConteudo(nome) {
  return linhasDe(ler(join(CONTEUDO, nome)))
    .filter((l) => l.trim() && !l.startsWith("#"))
    .map((l) => l.split(SEP).map((c) => c.trim()));
}

const semApostrofo = (t) => (t.startsWith("'") ? t.slice(1) : t);

function parseData(texto) {
  const t = semApostrofo(texto);
  const padroes = [
    [/^(\d{4})$/, (m) => [+m[1], null, null, "ANO"]],
    [/^(\d{4})–\d{4}$/, (m) => [+m[1], null, null, "ANO"]],
    [/^Anos (\d{4})$/, (m) => [+m[1], null, null, "ANO"]],
    [/^(\d{2})\/(\d{4})$/, (m) => [+m[2], +m[1], null, "MES"]],
    [/^(\d{2})\/(\d{2})\/(\d{4})$/, (m) => [+m[3], +m[2], +m[1], "DIA"]],
    [/^(\d{2})–\d{2}\/(\d{2})\/(\d{4})$/, (m) => [+m[3], +m[2], +m[1], "DIA"]],
  ];
  for (const [re, f] of padroes) {
    const m = t.match(re);
    if (m) return [t, ...f(m)];
  }
  falhar("data nao reconhecida: " + texto);
}

function acharUrl(token) {
  token = token.trim().replace(/,+$/, "");
  const m = token.match(RE_URL);
  return m && (token.includes("/") || TLDS.has(m[1].toLowerCase())) ? token : null;
}

// ';' também separa autores (SILVA; BASTOS); só é separador de fontes depois de ')' ou de uma URL
function fimDeCitacao(texto) {
  const t = texto.trim();
  if (t.endsWith(")")) return true;
  return t.split(/\s+/).filter(Boolean).some((p) => acharUrl(p) && p.includes("/"));
}

function separarNivelZero(texto) {
  const partes = [];
  let atual = "", prof = 0;
  for (const c of texto) {
    if (c === "(") prof++;
    else if (c === ")") prof--;
    if (c === ";" && prof === 0 && fimDeCitacao(atual)) {
      partes.push(atual.trim());
      atual = "";
    } else atual += c;
  }
  if (atual.trim()) partes.push(atual.trim());
  return partes;
}

// devolve lista de [titulo, url|null]
function interpretarFonte(peca) {
  const m = peca.match(/^(.*?) \((.*)\)(, [^()]*)$/);
  if (m) peca = `${m[1]}${m[3]} (${m[2]})`; // "Titulo (url), secao 4.2" -> o complemento passa para o título
  let i = -1;
  if (peca.endsWith(")")) {
    let prof = 0;
    for (let k = peca.length - 1; k >= 0; k--) {
      if (peca[k] === ")") prof++;
      else if (peca[k] === "(") {
        prof--;
        if (prof === 0) {
          i = k > 0 && peca[k - 1] === " " ? k - 1 : -1;
          break;
        }
      }
    }
  }
  if (i > 0) {
    const titulo = peca.slice(0, i).trim(), interno = peca.slice(i + 2, -1);
    const urls = interno.split(";").filter((p) => p.trim()).map((p) => acharUrl(p.trim().split(" ")[0])).filter(Boolean);
    if (urls.length) return urls.map((u) => [titulo, u]);
    if (acharUrl(titulo)) return [[titulo, titulo + "/" + interno]];
    return [[peca, null]];
  }
  const u = acharUrl(peca);
  if (u) return [[u.split("/")[0], u]];
  for (const palavra of peca.split(/\s+/).filter(Boolean)) {
    const v = acharUrl(palavra);
    if (v && v.includes("/")) return [[peca, v]];
  }
  return [[peca, null]];
}

const https = (url) => (url.startsWith("http") ? url : "https://" + url);
const norm = (t) => semAcento(t).toLowerCase().replace(/["“”]/g, "").trim();

function acharEvento(ref, eventos) {
  const r = norm(ALIASES[norm(ref)] ?? ref);
  for (const e of eventos) {
    const t = norm(e.titulo);
    if (t === r || t.startsWith(r + ":") || t.startsWith(r + " ")) return e.slug;
  }
  falhar("evento nao encontrado para a referencia: " + ref);
}

function anoDe(texto) {
  const m = semApostrofo(texto).match(/\d{4}/);
  return m ? +m[0] : null;
}

const nuloSeVerificar = (t) => (["", "-", "a verificar"].includes(t) ? null : t);

class Fontes {
  itens = new Map();
  ordem = [];
  registrar(texto) {
    const ids = [];
    for (const peca of separarNivelZero(texto)) {
      for (const [titulo, url] of interpretarFonte(peca)) {
        const chave = (url ?? titulo).toLowerCase();
        if (!this.itens.has(chave)) {
          this.itens.set(chave, [this.ordem.length + 1, titulo, url]);
          this.ordem.push(chave);
        }
        ids.push(this.itens.get(chave)[0]);
      }
    }
    return unicos(ids);
  }
}

// ---------------------------------------------------------------- R__acervo_e_cronologia.sql

function slugsDaV3(tabela) {
  const re = new RegExp(`^INSERT INTO ${tabela} \\((?:periodo_id, eixo_id, )?slug.*?VALUES \\((?:\\(SELECT[^)]*\\), \\(SELECT[^)]*\\), )?'([^']+)'`, "gm");
  return [...ler(V3).matchAll(re)].map((m) => m[1]);
}

function paresDaV3() {
  const re = /INSERT INTO evento_relacao .*?slug = '([^']+)'\).*?slug = '([^']+)'\)/g;
  return new Set([...ler(V3).matchAll(re)].map((m) => `${m[1]}|${m[2]}`));
}

function anoFinal(exibicao, ano) {
  const m = exibicao.match(/^(\d{4})–(\d{4})$/);
  if (m) return +m[2];
  if (/^Anos \d{4}$/.test(exibicao)) return ano + 9;
  return null;
}

function lerEventos() {
  const eventos = [], usados = new Set();
  const v3 = slugsDaV3("evento");
  lerConteudo("eventos.txt").forEach((bruta, n) => {
    const linha = [...bruta, ...Array(12).fill("")];
    let [per, data, titulo, resumo, brasil, tipo, fontesTxt, prio, slug_, fim, aprox, nota] = linha;
    const [exib, ano, mes, dia, prec] = parseData(data);
    let esperado = slug(titulo, 90);
    if (usados.has(esperado)) esperado = `${esperado}-${ano}`;
    usados.add(esperado);
    slug_ = slug_ || esperado;
    if (n < v3.length && slug_ !== v3[n]) falhar(`linha ${n + 2}: slug '${slug_}' diferente do aplicado na V3 ('${v3[n]}')`);
    const perSlug = PERIODO_POR_NUMERO[parseInt(per, 10)];
    const [ini, fimPer] = FAIXA[perSlug];
    if ((ini !== null && ano < ini) || (fimPer !== null && ano > fimPer)) falhar(`${slug_}: ano ${ano} fora do periodo ${perSlug} (${ini}-${fimPer})`);
    const fimVal = fim.trim() ? parseInt(fim, 10) : anoFinal(exib, ano);
    if (fimVal !== null && fimVal < ano) falhar(`${slug_}: ano final ${fimVal} anterior ao inicial ${ano}`);
    if (aprox === "Sim" && prec !== "ANO") falhar(`${slug_}: data aproximada nao pode ter mes ou dia`);
    const cat = CATEGORIA[tipo];
    if (!cat) falhar(`${slug_}: tipo desconhecido '${tipo}'`);
    eventos.push({
      slug: slug_, titulo, resumo, periodo: perSlug, eixo: EIXO_DA_CATEGORIA[cat], exib, ano, mes, dia, prec,
      brasil: brasil === "Sim", cat, prio: prio === "Núcleo" ? "NUCLEO" : "RESERVA", fim: fimVal,
      aprox: aprox === "Sim", nota: nota || null, fontes: fontesTxt, novo: !v3.includes(slug_),
    });
  });
  return eventos;
}

function gerarAcervo() {
  const eventos = lerEventos();
  const novos = eventos.filter((e) => e.novo);
  const fontes = new Fontes();
  const b = (v) => (v ? "TRUE" : "FALSE");
  const out = [
    "-- GERADO por scripts/gerar-migracoes.mjs a partir de conteudo/*.txt (planilha). Nao editar a mao.",
    "-- Idempotente: pode rodar quantas vezes o Flyway quiser. Nao apaga eventos nem interacoes.", "",
    "-- Fontes dos registros acrescentados depois da V3",
    `DELETE FROM evento_fonte WHERE fonte_id IN (SELECT id FROM fonte WHERE origem = '${ORIGEM}');`,
    `DELETE FROM personagem_fonte WHERE fonte_id IN (SELECT id FROM fonte WHERE origem = '${ORIGEM}');`,
    `DELETE FROM tecnologia_fonte WHERE fonte_id IN (SELECT id FROM fonte WHERE origem = '${ORIGEM}');`,
    `DELETE FROM fonte WHERE origem = '${ORIGEM}';`, "",
    "-- Eventos novos (insere se nao existir) e dados de todos os eventos (cronologia e correcoes)",
  ];
  for (const e of eventos) {
    const per = `(SELECT id FROM periodo WHERE slug = ${sql(e.periodo)})`;
    const eixo = `(SELECT id FROM eixo WHERE slug = ${sql(e.eixo)})`;
    if (e.novo) {
      out.push(
        "INSERT INTO evento (periodo_id, eixo_id, slug, titulo, resumo, data_exibicao, ano, precisao, brasil, categoria, prioridade) " +
        `SELECT ${per}, ${eixo}, ${sql(e.slug)}, ${sql(e.titulo)}, ${sql(e.resumo)}, ${sql(e.exib)}, ${e.ano}, ` +
        `${sql(e.prec)}, ${b(e.brasil)}, ${sql(e.cat)}, ${sql(e.prio)} ` +
        `WHERE NOT EXISTS (SELECT 1 FROM evento WHERE slug = ${sql(e.slug)});`);
    }
    out.push(
      `UPDATE evento SET periodo_id = ${per}, eixo_id = ${eixo}, titulo = ${sql(e.titulo)}, resumo = ${sql(e.resumo)}, ` +
      `data_exibicao = ${sql(e.exib)}, ano = ${e.ano}, mes = ${num(e.mes)}, dia = ${num(e.dia)}, ` +
      `precisao = ${sql(e.prec)}, brasil = ${b(e.brasil)}, categoria = ${sql(e.cat)}, ` +
      `prioridade = ${sql(e.prio)}, ano_fim = ${num(e.fim)}, data_aproximada = ${b(e.aprox)}, ` +
      `nota_data = ${sql(e.nota)} WHERE slug = ${sql(e.slug)};`);
  }
  const ligacoesFonte = novos.map((e) => [e.slug, fontes.registrar(e.fontes)]);

  // personagens e tecnologias: linhas novas (upsert) e ligações que envolvem registros novos
  const slugsNovos = new Set(novos.map((e) => e.slug));
  const blocos = {};
  for (const [tabela, arquivo] of [["personagem", "personagens.txt"], ["tecnologia", "tecnologias.txt"]]) {
    const v3 = new Set(slugsDaV3(tabela));
    out.push("", `-- ${tabela[0].toUpperCase() + tabela.slice(1)}s acrescentados depois da V3 e ligacoes com eventos novos`);
    const ligacoes = [], fontesNovas = [];
    for (const linha of lerConteudo(arquivo)) {
      let slug_, cols, vals, evs, fonte;
      if (tabela === "personagem") {
        const [s, nome, tipo, nasc, fal, pais, papel, e, f] = linha;
        [slug_, evs, fonte] = [s, e, f];
        cols = "slug, nome, tipo, ano_nascimento, ano_falecimento, pais, biografia";
        vals = `${sql(s)}, ${sql(nome)}, ${sql(tipo === "Pessoa" ? "PESSOA" : "ORGANIZACAO")}, ` +
          `${num(nuloSeVerificar(nasc) ? anoDe(nasc) : null)}, ` +
          `${num(nuloSeVerificar(fal) ? anoDe(fal) : null)}, ${sql(nuloSeVerificar(pais))}, ${sql(papel)}`;
      } else {
        const [s, nome, cat, ano, desc, , e, f] = linha;
        [slug_, evs, fonte] = [s, e, f];
        cols = "slug, nome, categoria, ano_criacao, descricao";
        vals = `${sql(s)}, ${sql(nome)}, ${sql(cat)}, ${num(anoDe(ano))}, ${sql(desc)}`;
      }
      const novo = !v3.has(slug_);
      if (novo) {
        out.push(`INSERT INTO ${tabela} (${cols}) SELECT ${vals} WHERE NOT EXISTS (SELECT 1 FROM ${tabela} WHERE slug = ${sql(slug_)});`);
        fontesNovas.push([slug_, fontes.registrar(fonte)]);
      }
      for (const ev of unicos(evs.split("; ").map((r) => acharEvento(r, eventos)))) {
        if (novo || slugsNovos.has(ev)) ligacoes.push([ev, slug_]);
      }
    }
    blocos[tabela] = fontesNovas;
    const alvo = [
      slugsNovos.size ? `evento_id IN (SELECT id FROM evento WHERE slug IN (${[...slugsNovos].sort().map(sql).join(", ")}))` : "",
      fontesNovas.length ? `${tabela}_id IN (SELECT id FROM ${tabela} WHERE slug IN (${fontesNovas.map(([s]) => sql(s)).join(", ")}))` : "",
    ].filter(Boolean).join(" OR ");
    if (alvo) out.push(`DELETE FROM evento_${tabela} WHERE ${alvo};`);
    for (const [ev, s] of ligacoes) {
      out.push(`INSERT INTO evento_${tabela} (evento_id, ${tabela}_id) VALUES ` +
        `((SELECT id FROM evento WHERE slug = ${sql(ev)}), (SELECT id FROM ${tabela} WHERE slug = ${sql(s)}));`);
    }
  }

  // exposições novas
  const v3Expo = new Set(slugsDaV3("exposicao"));
  out.push("", "-- Exposicoes acrescentadas depois da V3");
  for (const [ordem, s, titulo, desc, evs] of lerConteudo("exposicoes.txt")) {
    if (v3Expo.has(s)) continue;
    const o = parseInt(ordem, 10);
    out.push(`INSERT INTO exposicao (slug, titulo, descricao, ordem) SELECT ${sql(s)}, ${sql(titulo)}, ${sql(desc)}, ${o} ` +
      `WHERE NOT EXISTS (SELECT 1 FROM exposicao WHERE slug = ${sql(s)});`);
    out.push(`UPDATE exposicao SET titulo = ${sql(titulo)}, descricao = ${sql(desc)}, ordem = ${o} WHERE slug = ${sql(s)};`);
    out.push(`DELETE FROM exposicao_evento WHERE exposicao_id = (SELECT id FROM exposicao WHERE slug = ${sql(s)});`);
    unicos(evs.split("; ").map((r) => acharEvento(r, eventos))).forEach((ev, pos) => {
      out.push(`INSERT INTO exposicao_evento (exposicao_id, evento_id, ordem) VALUES ` +
        `((SELECT id FROM exposicao WHERE slug = ${sql(s)}), (SELECT id FROM evento WHERE slug = ${sql(ev)}), ${pos});`);
    });
  }

  // relações novas (nos dois sentidos)
  const pares = paresDaV3();
  out.push("", "-- Relacoes acrescentadas depois da V3");
  let nRel = 0;
  for (const [aRef, tipo, bRef] of lerConteudo("relacoes.txt")) {
    const a = acharEvento(aRef, eventos), c = acharEvento(bRef, eventos);
    if (pares.has(`${a}|${c}`) || pares.has(`${c}|${a}`)) continue;
    nRel++;
    for (const [x, y] of [[a, c], [c, a]]) {
      out.push(`DELETE FROM evento_relacao WHERE evento_id = (SELECT id FROM evento WHERE slug = ${sql(x)}) ` +
        `AND relacionado_id = (SELECT id FROM evento WHERE slug = ${sql(y)});`);
      out.push(`INSERT INTO evento_relacao (evento_id, relacionado_id, tipo_relacao) VALUES ` +
        `((SELECT id FROM evento WHERE slug = ${sql(x)}), (SELECT id FROM evento WHERE slug = ${sql(y)}), ${sql(tipo)});`);
    }
  }

  // fontes dos registros novos
  out.push("", "-- Fontes (origem 'acervo') e ligacoes");
  for (const chave of fontes.ordem) {
    const [, titulo, url] = fontes.itens.get(chave);
    out.push(`INSERT INTO fonte (titulo, url, acessado_em, origem) VALUES (${sql(corte(titulo, 500))}, ` +
      `${url ? sql(corte(https(url), 1000)) : "NULL"}, DATE '2026-11-28', '${ORIGEM}');`);
  }
  const fonteSub = (fid) => {
    const [, titulo, url] = fontes.itens.get(fontes.ordem[fid - 1]);
    const cond = url ? `url = ${sql(corte(https(url), 1000))}` : "url IS NULL";
    return `(SELECT id FROM fonte WHERE origem = '${ORIGEM}' AND titulo = ${sql(corte(titulo, 500))} AND ${cond})`;
  };
  for (const [s, fids] of ligacoesFonte) {
    for (const fid of fids) out.push(`INSERT INTO evento_fonte (evento_id, fonte_id) VALUES ((SELECT id FROM evento WHERE slug = ${sql(s)}), ${fonteSub(fid)});`);
  }
  for (const [tabela, fontesNovas] of Object.entries(blocos)) {
    for (const [s, fids] of fontesNovas) {
      for (const fid of fids) out.push(`INSERT INTO ${tabela}_fonte (${tabela}_id, fonte_id) VALUES ((SELECT id FROM ${tabela} WHERE slug = ${sql(s)}), ${fonteSub(fid)});`);
    }
  }

  writeFileSync(ACERVO, out.join("\n") + "\n", "utf8");
  console.log(`${eventos.length} eventos (${novos.length} novos), ${eventos.filter((e) => e.fim).length} intervalos, ` +
    `${eventos.filter((e) => e.aprox).length} aproximados, ${eventos.filter((e) => e.nota).length} notas de data, ` +
    `${nRel} relacoes novas, ${fontes.ordem.length} fontes -> ${basename(ACERVO)}`);
}

// ---------------------------------------------------------------- R__textos_e_midias.sql

// Tamanho máximo das colunas (V1 e V4): o gerador falha antes de o Flyway falhar.
const LIMITES_MIDIA = { legenda: 500, alt: 500, credito: 300, licenca: 200, url: 1000, origem: 1000 };
const LIMITES_FONTE = [["titulo", 500], ["autores", 500], ["tipo", 60], ["ano", 4], ["url", 1000]];
const sqlTexto = (v) => (v === null || v === undefined || v === "" ? "NULL" : "'" + String(v).replaceAll("'", "''") + "'");
const tamanho = (s) => [...s].length;

// interativos que o front sabe exibir: componentes do @switch de texto-rico.ts e ilustrações de diagramas.ts
function interativosDisponiveis() {
  const nomes = new Set([...ler(join(APP_SHARED, "texto-rico.ts")).matchAll(/@case \('([a-z0-9-]+)'\) \{ <app-/g)].map((m) => m[1]));
  for (const m of ler(join(APP_SHARED, "diagramas.ts")).matchAll(/^  '?([a-z0-9-]+)'?: \{$/gm)) nomes.add(m[1]);
  return nomes;
}

// eventos da V3 mais os acrescentados depois dela (coluna Slug da aba Eventos)
function slugsExistentes() {
  const slugs = new Set([...ler(V3).matchAll(/INSERT INTO evento \(.*?\) VALUES \(.*?\), \(.*?\), '([a-z0-9-]+)'/g)].map((m) => m[1]));
  if (existsSync(ACERVO)) {
    for (const m of ler(ACERVO).matchAll(/^UPDATE evento SET .*? WHERE slug = '([a-z0-9-]+)';$/gm)) slugs.add(m[1]);
  }
  return slugs;
}

function lerMidias(slugs) {
  const midias = new Map();
  linhasDe(ler(join(CONTEUDO, "midias.txt"))).forEach((linha, i) => {
    const n = i + 1;
    if (!linha.trim() || linha.startsWith("#")) return;
    const campos = linha.trim().split(/\s*\|\|\s*/).map((c) => c.trim());
    if (campos.length === 11) campos.push(""); // observação vazia no fim da linha
    if (campos.length !== 12) falhar(`midias.txt:${n}: esperados 12 campos, vieram ${campos.length}`);
    const [s, ordem, , url, origem, , licenca, credito, legenda, alt, provisoria] = campos;
    if (!slugs.has(s)) falhar(`midias.txt:${n}: verbete inexistente '${s}'`);
    if (!alt) falhar(`midias.txt:${n}: texto alternativo obrigatorio`);
    if (!url.startsWith("https://") || !origem.startsWith("https://")) falhar(`midias.txt:${n}: url da imagem e pagina de origem devem ser https`);
    const valores = { legenda, alt, credito, licenca, url, origem };
    for (const [campo, maximo] of Object.entries(LIMITES_MIDIA)) {
      if (tamanho(valores[campo]) > maximo) falhar(`midias.txt:${n}: ${campo} passa de ${maximo} caracteres`);
    }
    if (!midias.has(s)) midias.set(s, []);
    midias.get(s).push({ ordem: parseInt(ordem, 10), url, legenda, alt, credito, licenca, origem, provisoria: provisoria.toLowerCase().startsWith("s") });
  });
  for (const lista of midias.values()) lista.sort((a, b) => a.ordem - b.ordem);
  return midias;
}

function lerTexto(caminho) {
  const nome = basename(caminho);
  const partes = ler(caminho).split(/^@@ (\w+)\s*$/m);
  const secoes = {};
  for (let i = 1; i < partes.length - 1; i += 2) secoes[partes[i]] = partes[i + 1].trim();
  if (!("texto" in secoes)) falhar(`${nome}: falta a secao '@@ texto'`);
  const fontes = [];
  for (const linha of linhasDe(secoes.fontes ?? "")) {
    if (!linha.trim()) continue;
    const campos = linha.trim().split(/\s*\|\|\s*/).map((c) => c.trim());
    if (campos.length !== 5) falhar(`${nome}: fonte com ${campos.length} campos (esperados 5): ${linha}`);
    LIMITES_FONTE.forEach(([campo, maximo], k) => {
      if (tamanho(campos[k]) > maximo) falhar(`${nome}: fonte com ${campo} acima de ${maximo} caracteres: ${linha}`);
    });
    if (campos[3] && !/^\d+$/.test(campos[3])) falhar(`${nome}: ano da fonte deve ser numerico: ${linha}`);
    if (!campos[4].startsWith("https://")) falhar(`${nome}: url da fonte deve ser https: ${linha}`);
    fontes.push(campos);
  }
  return [secoes.texto, fontes];
}

function gerarTextos() {
  const slugs = slugsExistentes();
  const midias = lerMidias(slugs);
  const interativos = interativosDisponiveis();
  const saida = [
    "-- GERADO por scripts/gerar-migracoes.mjs a partir de conteudo/textos/*.md e conteudo/midias.txt.",
    "-- Nao edite a mao. Migracao repetivel: o Flyway a reaplica quando o conteudo muda.",
    "DELETE FROM midia;",
    "DELETE FROM evento_fonte WHERE fonte_id IN (SELECT id FROM fonte WHERE origem = 'texto');",
    "DELETE FROM fonte WHERE origem = 'texto';",
    "UPDATE evento SET texto = NULL;",
    "",
  ];
  let totalTextos = 0;
  const arquivos = readdirSync(join(CONTEUDO, "textos")).filter((f) => f.endsWith(".md")).sort();
  for (const arq of arquivos) {
    const s = arq.slice(0, -3);
    if (!slugs.has(s)) falhar(`${arq}: verbete inexistente '${s}'`);
    const [texto, fontes] = lerTexto(join(CONTEUDO, "textos", arq));
    if (tamanho(texto) > 20000) falhar(`${arq}: texto com ${tamanho(texto)} caracteres (a coluna evento.texto aceita 20000)`);
    const nImgs = (midias.get(s) ?? []).length;
    for (const [, ref] of texto.matchAll(/\[\[imagem (\d+)\]\]/g)) {
      if (!(+ref >= 1 && +ref <= nImgs)) falhar(`${arq}: [[imagem ${ref}]] nao existe (${nImgs} imagens em midias.txt)`);
    }
    for (const [, ref] of texto.matchAll(/\]\(\/evento\/([a-z0-9-]+)\)/g)) {
      if (!slugs.has(ref)) falhar(`${arq}: link para verbete inexistente '/evento/${ref}'`);
    }
    for (const [, ref] of texto.matchAll(/^\[\[interativo ([a-z0-9-]+)\]\]$/gm)) {
      if (!interativos.has(ref)) falhar(`${arq}: interativo desconhecido '${ref}' (registre-o em texto-rico.ts ou em diagramas.ts)`);
    }
    if (!/^\[\[(imagem|comparar|interativo) /m.test(texto)) falhar(`${arq}: o verbete precisa de ao menos uma imagem ou um recurso visual`);
    for (const [, ref] of texto.matchAll(/\]\((https?:\/\/[^)\s]+)\)/g)) {
      if (!ref.startsWith("https://")) falhar(`${arq}: link externo deve ser https: ${ref}`);
    }
    totalTextos++;
    saida.push(`-- ${s}`, `UPDATE evento SET texto = ${sqlTexto(texto)} WHERE slug = ${sqlTexto(s)};`);
    for (const [titulo, autores, tipo, ano, url] of fontes) {
      saida.push(
        "INSERT INTO fonte (titulo, autores, tipo, ano_publicacao, url, acessado_em, origem) VALUES " +
        `(${sqlTexto(titulo)}, ${sqlTexto(autores)}, ${sqlTexto(tipo)}, ${ano || "NULL"}, ${sqlTexto(url)}, DATE '${ACESSO_TEXTOS}', 'texto');`,
        "INSERT INTO evento_fonte (evento_id, fonte_id) SELECT e.id, MAX(f.id) FROM evento e, fonte f " +
        `WHERE e.slug = ${sqlTexto(s)} AND f.origem = 'texto' AND f.url = ${sqlTexto(url)} GROUP BY e.id;`);
    }
    saida.push("");
  }
  for (const s of [...midias.keys()].sort()) {
    for (const m of midias.get(s)) {
      saida.push(
        "INSERT INTO midia (tipo, url, legenda, texto_alternativo, credito, licenca, fonte_url, ordem, provisoria, evento_id) " +
        `SELECT 'IMAGEM', ${sqlTexto(m.url)}, ${sqlTexto(m.legenda)}, ${sqlTexto(m.alt)}, ${sqlTexto(m.credito)}, ` +
        `${sqlTexto(m.licenca)}, ${sqlTexto(m.origem)}, ${m.ordem}, ${m.provisoria ? "TRUE" : "FALSE"}, id ` +
        `FROM evento WHERE slug = ${sqlTexto(s)};`);
    }
  }
  writeFileSync(TEXTOS, saida.join("\n") + "\n", "utf8");
  const todas = [...midias.values()].flat();
  console.log(`${basename(TEXTOS)}: ${totalTextos} textos, ${todas.length} imagens (${todas.filter((m) => m.provisoria).length} provisorias)`);
}

gerarAcervo(); // antes: os textos conferem os slugs do acervo
gerarTextos();
