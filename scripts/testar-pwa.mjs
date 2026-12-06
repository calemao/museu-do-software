#!/usr/bin/env node
// Testa a PWA no build de produção: instalabilidade, service worker, cache, modo offline e atualização.
//
// Uso (com a API em :8080 e o build servido por scripts/servir-pwa.mjs em :4300):
//   node scripts/testar-pwa.mjs                    # testes sem alterar nada
//   node scripts/testar-pwa.mjs --atualizacao      # também simula uma versão nova (altera app/dist; rode ng build depois)
//
// O teste roda no Chromium do Playwright, em emulação de celular (390 x 844, toque). Não substitui o teste
// num aparelho físico: a instalação real no Android e no iOS fica registrada à parte, em docs/testes.md.
// Requisitos: npm install --prefix scripts && npx --prefix scripts playwright install chromium

import { appendFileSync } from "node:fs";
import { execFileSync } from "node:child_process";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";
import { chromium } from "playwright";

const RAIZ = join(dirname(fileURLToPath(import.meta.url)), "..");
const B = (process.argv.slice(2).find((a) => a.startsWith("http")) ?? "http://localhost:4300").replace(/\/+$/, "");
const ATUALIZACAO = process.argv.includes("--atualizacao");
const falhas = [];

// espera um elemento (e, se pedido, um trecho de texto nele); sem rede, a página demora mais a montar
async function esperar(pg, seletor, texto = "", ms = 10000) {
  try {
    await pg.waitForFunction(([s, t]) => [...document.querySelectorAll(s)].some((e) => e.textContent.includes(t)), [seletor, texto], { timeout: ms });
    return true;
  } catch {
    return false;
  }
}

function conferir(ok, descricao) {
  console.log((ok ? "  OK     " : "  FALHOU ") + descricao);
  if (!ok) falhas.push(descricao);
}

const navegador = await chromium.launch();
const ctx = await navegador.newContext({ viewport: { width: 390, height: 844 }, isMobile: true, hasTouch: true, serviceWorkers: "allow" });
const pg = await ctx.newPage();

console.log("== Instalacao");
await pg.goto(B + "/");
await pg.waitForFunction(() => navigator.serviceWorker.getRegistration().then((r) => !!(r && r.active)), null, { timeout: 45000 });
// a sessão CDP é desligada logo depois: aberta, ela anula a emulação de "sem conexão" do Playwright
const cdp = await ctx.newCDPSession(pg);
const erros = (await cdp.send("Page.getInstallabilityErrors")).installabilityErrors ?? [];
await cdp.detach();
conferir(!erros.length, "criterios de instalacao do Chrome atendidos" + (erros.length ? ` (erros: ${JSON.stringify(erros)})` : ""));
const manifest = await pg.evaluate(() => fetch("/manifest.webmanifest").then((r) => r.json()));
conferir(manifest.display === "standalone" && !!manifest.short_name, "manifest com nome curto e modo standalone");
const tamanhos = new Set(manifest.icons.map((i) => i.sizes));
conferir(tamanhos.has("192x192") && tamanhos.has("512x512") && manifest.icons.some((i) => i.purpose === "maskable"), "icones de 192 e 512 px, inclusive mascaraveis");
conferir((await pg.locator('link[rel="apple-touch-icon"]').count()) === 1, "icone para a Tela de Inicio do iOS");

console.log("== Service worker e cache");
await pg.reload();
await pg.waitForTimeout(1500);
conferir(await pg.evaluate(() => !!navigator.serviceWorker.controller), "pagina controlada pelo service worker");
for (const rota of ["/linha-do-tempo", "/evento/unix", "/periodo/fundacao"]) {
  await pg.goto(B + rota);
  await pg.waitForTimeout(1200);
}

console.log("== Sem conexao");
await ctx.setOffline(true);
await pg.goto(B + "/evento/unix");
conferir(await esperar(pg, "h1", "Unix"), "pagina ja visitada abre sem internet");
conferir(await esperar(pg, ".aviso", "Sem conexão"), "aviso discreto de falta de conexao");
await pg.goto(B + "/evento/java");
conferir(await esperar(pg, ".msg.erro", "ainda não foi aberta"), "pagina nunca visitada explica o motivo, sem prometer conteudo");
await pg.goto(B + "/sobre");
conferir(await esperar(pg, "h1"), "a interface do app (shell) abre offline em qualquer rota");
await ctx.setOffline(false);
conferir(await esperar(pg, ".aviso", "restabelecida", 6000), "aviso de conexao restabelecida");

if (ATUALIZACAO) {
  console.log("== Atualizacao");
  const app = join(RAIZ, "app");
  appendFileSync(join(app, "dist", "app", "browser", "index.html"), "\n<!-- versao de teste -->\n", "utf8");
  const ngsw = join(app, "node_modules", ".bin", process.platform === "win32" ? "ngsw-config.cmd" : "ngsw-config");
  execFileSync(ngsw, ["dist/app/browser", "ngsw-config.json", "/"], { cwd: app, stdio: "ignore", shell: process.platform === "win32" });
  await pg.evaluate(() => document.dispatchEvent(new Event("visibilitychange")));
  try {
    await pg.waitForSelector(".aviso .acao", { timeout: 20000 });
    conferir(true, "versao nova detectada e oferecida ao visitante");
    await pg.locator(".aviso .acao").click();
    await pg.waitForTimeout(2500);
    conferir((await pg.locator("h1").count()) > 0, "app recarregado na versao nova");
  } catch {
    conferir(false, "versao nova detectada e oferecida ao visitante");
  }
  console.log("  (rode 'cd app && npx ng build' para desfazer a versao de teste)");
}

await navegador.close();
console.log(`\n${falhas.length ? `${falhas.length} falha(s)` : "0 falhas"}`);
process.exit(falhas.length ? 1 : 0);
