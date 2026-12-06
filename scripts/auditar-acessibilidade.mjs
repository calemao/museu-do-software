#!/usr/bin/env node
// Revisão automática de acessibilidade com axe-core (regras WCAG 2.0, 2.1 e 2.2, níveis A e AA).
//
// Abre as telas principais nos temas claro e escuro, no computador e no celular, roda o axe-core e
// confere a navegação por teclado (a tecla Tab chega aos controles e o foco fica visível).
//
// Não substitui testes com pessoas nem com leitores de tela reais (NVDA, TalkBack, VoiceOver):
// ferramentas automáticas encontram só parte dos problemas.
//
// Requisitos: npm install --prefix scripts && npx --prefix scripts playwright install chromium
// Uso: node scripts/auditar-acessibilidade.mjs http://localhost:4300
// Saída detalhada: auditoria-acessibilidade.json (não versionado)

import { readFileSync, writeFileSync } from "node:fs";
import { createRequire } from "node:module";
import { chromium } from "playwright";

const BASE = (process.argv.slice(2).find((a) => a.startsWith("http")) ?? "http://localhost:4300").replace(/\/+$/, "");
const AXE = readFileSync(createRequire(import.meta.url).resolve("axe-core/axe.min.js"), "utf8");
const PAGINAS = ["/", "/linha-do-tempo", "/periodo/internet", "/evento/unix", "/evento/pix",
  "/personagens", "/tecnologias", "/exposicoes", "/busca?q=compilador", "/referencias",
  "/uso", "/sobre", "/pagina-que-nao-existe"];
const CONTEXTOS = [["computador", 1366, 900, false], ["celular", 390, 844, true]];
const TEMAS = ["escuro", "claro"];

const teclado = () => {
  const el = document.activeElement;
  if (!el || el === document.body) return null;
  const s = getComputedStyle(el);
  const contorno = s.outlineStyle !== "none" && parseFloat(s.outlineWidth) > 0;
  const sombra = s.boxShadow && s.boxShadow !== "none";
  const nome = (el.getAttribute("aria-label") || el.textContent || el.getAttribute("title") || "").trim().slice(0, 40);
  return { tag: el.tagName.toLowerCase(), nome, visivel: contorno || sombra };
};

const violacoes = {}, focos = [];
const nav = await chromium.launch();
for (const [ctxNome, w, h, toque] of CONTEXTOS) {
  for (const tema of TEMAS) {
    const ctx = await nav.newContext({ viewport: { width: w, height: h }, isMobile: toque, hasTouch: toque, serviceWorkers: "block" });
    await ctx.addInitScript((t) => { try { localStorage.setItem("museu.tema", t); } catch { /* sem armazenamento */ } }, tema);
    const pg = await ctx.newPage();
    for (const caminho of PAGINAS) {
      await pg.goto(BASE + caminho);
      await pg.waitForSelector("main h1, main .msg", { timeout: 15000 });
      await pg.waitForTimeout(400);
      await pg.addScriptTag({ content: AXE });
      const r = await pg.evaluate(async () => (await axe.run(document, {
        runOnly: { type: "tag", values: ["wcag2a", "wcag2aa", "wcag21a", "wcag21aa", "wcag22aa"] },
        resultTypes: ["violations"],
      })).violations.map((v) => ({ id: v.id, impacto: v.impact, ajuda: v.help, alvos: v.nodes.slice(0, 3).map((n) => n.target.join(" ")), qtd: v.nodes.length })));
      for (const v of r) {
        violacoes[v.id] ??= { impacto: v.impacto, ajuda: v.ajuda, ocorrencias: [] };
        violacoes[v.id].ocorrencias.push({ pagina: caminho, contexto: `${ctxNome}/${tema}`, elementos: v.qtd, exemplos: v.alvos });
      }
      if (ctxNome === "computador" && tema === "escuro") {
        await pg.evaluate(() => window.scrollTo(0, 0));
        const semFoco = [];
        for (let i = 0; i < 12; i++) {
          await pg.keyboard.press("Tab");
          const f = await pg.evaluate(teclado);
          if (f && !f.visivel) semFoco.push(f);
        }
        focos.push({ pagina: caminho, sem_foco_visivel: semFoco });
      }
    }
    await ctx.close();
  }
}
await nav.close();

writeFileSync("auditoria-acessibilidade.json", JSON.stringify({ base: BASE, violacoes, teclado: focos }, null, 2), "utf8");
console.log(`Regras violadas: ${Object.keys(violacoes).length}`);
for (const [k, v] of Object.entries(violacoes).sort(([a], [b]) => a.localeCompare(b))) {
  const paginas = [...new Set(v.ocorrencias.map((o) => o.pagina))].sort();
  const contextos = [...new Set(v.ocorrencias.map((o) => o.contexto))].sort();
  console.log(`- ${k} [${v.impacto}] ${v.ajuda}\n    páginas: ${paginas.join(", ")}\n    contextos: ${contextos.join(", ")}\n    exemplo: ${JSON.stringify(v.ocorrencias[0].exemplos.slice(0, 2))}`);
}
const problemas = focos.filter((t) => t.sem_foco_visivel.length);
console.log(`Foco sem destaque visível (12 primeiros Tab por página, computador/escuro): ${problemas.length} página(s)`);
for (const t of problemas) console.log("   ", t.pagina, JSON.stringify(t.sem_foco_visivel.slice(0, 3)));
process.exit(Object.keys(violacoes).length || problemas.length ? 1 : 0);
