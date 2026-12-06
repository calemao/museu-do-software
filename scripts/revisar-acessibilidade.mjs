#!/usr/bin/env node
// Revisão complementar de acessibilidade (o que o axe-core não cobre ou deixa "para revisar").
//
// Para cada tela, no computador e no celular:
// - idioma da página, um único h1 e níveis de título sem saltos (h2 -> h4);
// - marcos de página (header, nav, main, footer) e link "pular para o conteúdo" funcionando;
// - percurso completo com Tab: sem armadilha de foco, sem foco em elemento invisível e com destaque visível;
// - alvos de toque no celular: mínimo de 24 x 24 px (WCAG 2.2, critério 2.5.8, nível AA);
// - itens de contraste que o axe marcou como "incompletos" (texto sobre imagem ou gradiente), para revisão humana;
// - respeito à preferência por menos movimento (prefers-reduced-motion).
//
// Não substitui leitor de tela real (NVDA, TalkBack, VoiceOver) nem teste com pessoas.
// Requisitos: npm install --prefix scripts && npx --prefix scripts playwright install chromium
// Uso: node scripts/revisar-acessibilidade.mjs http://localhost:4300
// Saída detalhada: revisao-acessibilidade.json (não versionado)

import { writeFileSync } from "node:fs";
import { createRequire } from "node:module";
import { chromium } from "playwright";

const BASE = (process.argv.slice(2).find((a) => a.startsWith("http")) ?? "http://localhost:4300").replace(/\/+$/, "");
const AXE = createRequire(import.meta.url).resolve("axe-core/axe.min.js");
const PAGINAS = ["/", "/linha-do-tempo", "/periodo/internet", "/evento/unix", "/evento/pix",
  "/evento/turing-on-computable-numbers", "/personagens", "/tecnologias", "/exposicoes",
  "/busca?q=compilador", "/referencias", "/uso", "/sobre"];
const CONTEXTOS = [["computador", 1366, 900, false], ["celular", 390, 844, true]];

const estrutura = () => {
  const titulos = [...document.querySelectorAll("h1,h2,h3,h4,h5,h6")]
    .filter((h) => h.offsetParent !== null || getComputedStyle(h).position === "fixed")
    .map((h) => +h.tagName[1]);
  const saltos = [];
  for (let i = 1; i < titulos.length; i++) if (titulos[i] > titulos[i - 1] + 1) saltos.push(`h${titulos[i - 1]}->h${titulos[i]}`);
  const papel = { header: "banner", nav: "navigation", main: "main", footer: "contentinfo" };
  const marcos = ["header", "nav", "main", "footer"].filter((t) => document.querySelector(`${t},[role=${papel[t]}]`));
  return {
    lang: document.documentElement.lang, h1: titulos.filter((n) => n === 1).length, saltos, marcos,
    movimento: [...document.styleSheets].some((s) => { try { return [...s.cssRules].some((r) => r.media && r.media.mediaText.includes("prefers-reduced-motion")); } catch { return false; } }),
  };
};

const foco = () => {
  const el = document.activeElement;
  if (!el || el === document.body) return null;
  const r = el.getBoundingClientRect();
  const s = getComputedStyle(el);
  const visivel = r.width > 0 && r.height > 0 && s.visibility !== "hidden" && s.opacity !== "0";
  const destaque = (s.outlineStyle !== "none" && parseFloat(s.outlineWidth) > 0) || (s.boxShadow && s.boxShadow !== "none");
  const nome = (el.getAttribute("aria-label") || el.innerText || el.getAttribute("title") || el.tagName).trim().slice(0, 40);
  return { id: el.outerHTML.slice(0, 120), nome, visivel, destaque, tag: el.tagName };
};

// Critério 2.5.8 (WCAG 2.2, AA): alvo de pelo menos 24 x 24 px, com as exceções do próprio critério:
// "inline" (link dentro de uma frase), "spacing" (círculo de 24 px centrado no alvo não encosta em outro alvo)
// e alvo ampliado pelo rótulo (checkbox dentro de <label>).
const alvos = () => {
  const els = [...document.querySelectorAll('a[href],button,input,select,textarea,[role=button],[tabindex]:not([tabindex="-1"])')]
    .filter((el) => { const s = getComputedStyle(el); const r = el.getBoundingClientRect(); return r.width > 0 && r.height > 0 && s.visibility !== "hidden"; });
  const caixa = (el) => {
    const rotulo = el.tagName === "INPUT" && el.closest("label");
    if (rotulo) return rotulo.getBoundingClientRect();
    // link "esticado": um ::after absoluto com inset 0 torna clicável o cartão inteiro
    const depois = getComputedStyle(el, "::after");
    if (depois.content !== "none" && depois.position === "absolute") {
      let pai = el.parentElement;
      while (pai && getComputedStyle(pai).position === "static") pai = pai.parentElement;
      if (pai) return pai.getBoundingClientRect();
    }
    return el.getBoundingClientRect();
  };
  const caixas = els.map(caixa);
  const emFrase = (el) => {
    if (getComputedStyle(el).display !== "inline") return false;
    const pai = el.parentElement;
    if (!pai) return false;
    return (pai.innerText || "").trim().length > (el.innerText || "").trim().length + 3;
  };
  const dist = (cx, cy, r) => Math.hypot(Math.max(r.left - cx, 0, cx - r.right), Math.max(r.top - cy, 0, cy - r.bottom));
  const pequenos = [];
  els.forEach((el, i) => {
    const r = caixas[i];
    if (r.width >= 24 && r.height >= 24) return;
    if (emFrase(el)) return;
    const cx = (r.left + r.right) / 2, cy = (r.top + r.bottom) / 2;
    const encosta = caixas.some((o, j) => j !== i && !(o.left <= r.left && o.right >= r.right && o.top <= r.top && o.bottom >= r.bottom) && dist(cx, cy, o) < 12);
    if (encosta) pequenos.push({ w: Math.round(r.width), h: Math.round(r.height), nome: (el.getAttribute("aria-label") || el.innerText || el.tagName).trim().slice(0, 30) });
  });
  return pequenos;
};

const problemas = [], resumo = [], contraste = [];
const nav = await chromium.launch();
for (const [nome, w, h, toque] of CONTEXTOS) {
  const ctx = await nav.newContext({ viewport: { width: w, height: h }, hasTouch: toque, isMobile: toque, colorScheme: "dark", serviceWorkers: "block" });
  const pg = await ctx.newPage();
  for (const caminho of PAGINAS) {
    await pg.goto(BASE + caminho, { waitUntil: "networkidle" });
    await pg.waitForTimeout(300);
    const e = await pg.evaluate(estrutura);
    if (e.lang !== "pt-BR") problemas.push(`${nome} ${caminho}: lang='${e.lang}'`);
    if (e.h1 !== 1) problemas.push(`${nome} ${caminho}: ${e.h1} h1 visiveis`);
    if (e.saltos.length) problemas.push(`${nome} ${caminho}: saltos de titulo ${JSON.stringify(e.saltos)}`);
    if (["header", "nav", "main", "footer"].some((m) => !e.marcos.includes(m))) problemas.push(`${nome} ${caminho}: marcos encontrados ${JSON.stringify(e.marcos)}`);
    // link de pular: o primeiro Tab deve chegar nele, e Enter deve levar o foco ao conteúdo
    await pg.keyboard.press("Tab");
    const primeiro = await pg.evaluate(foco);
    if (!(primeiro && primeiro.nome.toLowerCase().includes("pular"))) {
      problemas.push(`${nome} ${caminho}: primeiro Tab nao chega ao link de pular (${primeiro && primeiro.nome})`);
    } else {
      await pg.keyboard.press("Enter");
      await pg.waitForTimeout(150);
      const dentro = await pg.evaluate(() => !!document.activeElement.closest("main") || document.activeElement.tagName === "MAIN");
      if (!dentro) problemas.push(`${nome} ${caminho}: o link de pular nao leva o foco ao conteudo principal`);
    }
    // percurso completo com Tab, a partir do topo
    await pg.goto(BASE + caminho, { waitUntil: "networkidle" });
    const vistos = new Set(), invisiveis = [], semDestaque = [];
    let total = 0, voltou = false;
    for (let i = 0; i < 250; i++) {
      await pg.keyboard.press("Tab");
      const f = await pg.evaluate(foco);
      if (f === null || vistos.has(f.id)) { voltou = true; break; } // deu a volta: sem armadilha
      vistos.add(f.id);
      total++;
      if (!f.visivel) invisiveis.push(f.nome);
      else if (!f.destaque) semDestaque.push(f.nome);
    }
    if (!voltou) problemas.push(`${nome} ${caminho}: mais de 250 paradas de Tab sem voltar ao inicio (possivel armadilha)`);
    if (invisiveis.length) problemas.push(`${nome} ${caminho}: foco em elemento invisivel ${JSON.stringify(invisiveis.slice(0, 3))}`);
    if (semDestaque.length) problemas.push(`${nome} ${caminho}: foco sem destaque ${JSON.stringify(semDestaque.slice(0, 3))}`);
    const linha = { contexto: nome, pagina: caminho, paradas_tab: total, h1: e.h1, marcos: e.marcos };
    if (toque) {
      const pequenos = await pg.evaluate(alvos);
      linha.alvos_menores_que_24px = pequenos.length;
      if (pequenos.length) problemas.push(`${nome} ${caminho}: alvos de toque < 24px ${JSON.stringify(pequenos.slice(0, 3))}`);
    }
    // sem transições: medir no meio de uma troca de tema daria cores intermediárias
    await pg.addStyleTag({ content: "*,*::before,*::after{transition:none!important;animation:none!important}" });
    for (const tema of ["escuro", "claro"]) {
      await pg.emulateMedia({ colorScheme: tema === "escuro" ? "dark" : "light" });
      await pg.evaluate((t) => { try { localStorage.setItem("museu.tema", t); } catch { /* sem armazenamento */ } document.documentElement.dataset.tema = t; }, tema);
      await pg.waitForTimeout(400);
      await pg.addScriptTag({ path: AXE });
      // os pseudo-elementos dos cartões são decorativos (brilho com opacidade 0 e filete);
      // o axe não decide o contraste sobre eles, então a medição é repetida sem eles
      await pg.addStyleTag({ content: ".cartao::before,.cartao::after,.destaque::before,.destaque::after{display:none!important}" });
      const r = await pg.evaluate(async () => { const x = await axe.run(document, { runOnly: ["color-contrast"] }); return x.violations.concat(x.incomplete); });
      for (const item of r) {
        for (const n of item.nodes) contraste.push(`${nome}/${tema} ${caminho}: ${n.target[0]} (${(n.any?.[0]?.message ?? "").slice(0, 90)})`);
      }
      await pg.emulateMedia({ colorScheme: "dark" });
    }
    resumo.push(linha);
    if (caminho === "/" && nome === "computador") resumo.push({ prefers_reduced_motion_no_css: e.movimento });
  }
  await ctx.close();
}
await nav.close();

writeFileSync("revisao-acessibilidade.json", JSON.stringify({ resumo, problemas, contraste_para_revisar: contraste }, null, 2), "utf8");
const telas = resumo.filter((r) => "pagina" in r);
console.log(`Telas x contextos revisados: ${telas.length}`);
console.log(`Paradas de Tab por tela (min-max): ${Math.min(...telas.map((r) => r.paradas_tab))}-${Math.max(...telas.map((r) => r.paradas_tab))}`);
console.log(`Problemas: ${problemas.length}`);
for (const l of problemas.slice(0, 40)) console.log(" -", l);
console.log(`Contraste que o axe nao conseguiu decidir (revisar a olho): ${contraste.length}`);
for (const l of [...new Set(contraste)].sort().slice(0, 15)) console.log(" -", l);
