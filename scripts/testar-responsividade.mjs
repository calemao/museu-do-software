#!/usr/bin/env node
// Testa a responsividade de todas as páginas nas larguras de referência, com Playwright.
//
// Uso (com a API e o Angular no ar):
//   node scripts/testar-responsividade.mjs http://localhost:4200
//
// Larguras: 320, 375, 390 e 430 px (celulares), 768 px (tablet), 1024 px (notebook) e 1440 px (desktop).
// Em cada largura abre as páginas gerais e todos os verbetes e confere:
//   * ausência de rolagem horizontal involuntária (scrollWidth maior que a largura da janela);
//   * nas larguras com toque (até 1024 px), alvos de toque com pelo menos 44 x 44 px (WCAG 2.5.5);
//     campos de marcar dentro de um rótulo maior não contam, porque o rótulo inteiro recebe o toque;
//   * no celular (até 430 px), barra de navegação inferior visível e cabeçalho numa linha só.
// É emulação no Chromium, não teste em aparelho físico.
// Requisitos: npm install --prefix scripts && npx --prefix scripts playwright install chromium

import { deflateSync } from "node:zlib";
import { chromium } from "playwright";

const B = (process.argv.slice(2).find((a) => a.startsWith("http")) ?? "http://localhost:4200").replace(/\/+$/, "");
const LARGURAS = [320, 375, 390, 430, 768, 1024, 1440];

// PNG de uma cor só, gerado na hora: substitui as fotos externas sem depender de rede
function pngLiso(largura, altura, cor = [90, 120, 140]) {
  const tabela = Array.from({ length: 256 }, (_, n) => {
    let c = n;
    for (let k = 0; k < 8; k++) c = c & 1 ? 0xedb88320 ^ (c >>> 1) : c >>> 1;
    return c >>> 0;
  });
  const crc = (buf) => {
    let c = 0xffffffff;
    for (const b of buf) c = tabela[(c ^ b) & 0xff] ^ (c >>> 8);
    return (c ^ 0xffffffff) >>> 0;
  };
  const bloco = (tipo, dados) => {
    const t = Buffer.concat([Buffer.from(tipo, "ascii"), dados]);
    const tam = Buffer.alloc(4); tam.writeUInt32BE(dados.length);
    const c = Buffer.alloc(4); c.writeUInt32BE(crc(t));
    return Buffer.concat([tam, t, c]);
  };
  const ihdr = Buffer.alloc(13);
  ihdr.writeUInt32BE(largura, 0); ihdr.writeUInt32BE(altura, 4);
  ihdr.set([8, 2, 0, 0, 0], 8);
  const linha = Buffer.concat([Buffer.from([0]), Buffer.from(Array(largura).fill(cor).flat())]);
  const dados = deflateSync(Buffer.concat(Array(altura).fill(linha)), { level: 9 });
  return Buffer.concat([Buffer.from([0x89, 0x50, 0x4e, 0x47, 0x0d, 0x0a, 0x1a, 0x0a]), bloco("IHDR", ihdr), bloco("IDAT", dados), bloco("IEND", Buffer.alloc(0))]);
}

// 1600 x 900 px, proporção de foto: a figura ocupa o espaço que ocuparia com a imagem real
const IMAGEM = pngLiso(1600, 900);
const api = async (caminho) => (await fetch(B + "/api" + caminho)).json();

const eventos = (await api("/eventos")).map((e) => e.slug);
const personagem = (await api("/personagens"))[0].slug;
const tecnologia = (await api("/tecnologias"))[0].slug;
const exposicao = (await api("/exposicoes"))[0].slug;
const paginas = ["/", "/linha-do-tempo", "/linha-do-tempo?brasil=1", "/periodo/fundacao", "/exposicoes", `/exposicao/${exposicao}`,
  "/personagens", `/personagem/${personagem}`, "/tecnologias", `/tecnologia/${tecnologia}`, "/busca?q=unix",
  "/referencias", "/uso", "/sobre", "/nao-existe", ...eventos.map((s) => `/evento/${s}`)];

const medir = (toque) => {
  const largura = document.documentElement.clientWidth;
  const rolagem = document.documentElement.scrollWidth - largura;
  const pequenos = !toque ? [] : [...document.querySelectorAll("a, button, [role=button], input, select, summary")]
    .filter((e) => {
      const r = e.getBoundingClientRect();
      if (!r.width || !r.height || getComputedStyle(e).display === "inline") return false;
      if (e.matches("input[type=checkbox], input[type=radio]") && e.closest("label")?.getBoundingClientRect().height >= 44) return false;
      return r.width < 44 || r.height < 44;
    })
    .map((e) => (e.textContent || e.getAttribute("aria-label") || e.tagName).trim().slice(0, 30));
  const barra = document.querySelector("app-barra-app nav");
  const topo = document.querySelector(".topo-interno");
  return { rolagem, pequenos, barra: !!barra && getComputedStyle(barra).display !== "none", alturaTopo: topo?.getBoundingClientRect().height ?? 0 };
};

const falhas = [];
const navegador = await chromium.launch();
for (const largura of LARGURAS) {
  const toque = largura <= 1024;
  const ctx = await navegador.newContext({
    viewport: { width: largura, height: 800 }, isMobile: largura < 768, hasTouch: toque,
    serviceWorkers: "block", // sem service worker: as requisições dele escapariam da troca de imagens abaixo
  });
  await ctx.route("**/*", (r) => (r.request().resourceType() === "image" && !r.request().url().startsWith(B)
    ? r.fulfill({ body: IMAGEM, contentType: "image/png" })
    : r.continue()));
  const guia = await ctx.newPage();
  const comRolagem = [], comAlvos = new Set();
  for (const caminho of paginas) {
    await guia.goto(B + caminho);
    await guia.waitForSelector("main h1, main .msg", { timeout: 10000 });
    // imagens "lazy" fora da tela ainda não têm tamanho: carrega todas antes de medir. A troca para
    // "eager" é refeita a cada verificação, porque as figuras do texto ampliado entram na página
    // depois do título; sem isso, uma figura que chegasse depois ficava com 2 px de altura
    await guia.waitForLoadState("networkidle");
    try {
      await guia.waitForFunction(() => {
        document.querySelectorAll("img[loading=lazy]").forEach((i) => (i.loading = "eager"));
        return [...document.images].every((i) => i.complete && i.naturalWidth > 0);
      }, null, { timeout: 8000 });
      // espera a decodificação terminar: só "complete" não garante que a moldura já tem o tamanho final
      await guia.evaluate(() => Promise.all([...document.images].map((i) => i.decode().catch(() => null))));
    } catch { /* segue com a medição */ }
    let m = await guia.evaluate(medir, toque);
    for (let i = 0; i < 3 && (m.rolagem > 1 || m.pequenos.length); i++) {
      // confirma depois de uma pausa: uma imagem ainda decodificando encolhe a moldura por um instante
      await guia.waitForTimeout(1500);
      m = await guia.evaluate(medir, toque);
    }
    if (m.rolagem > 1) comRolagem.push(`${caminho} (+${m.rolagem}px)`);
    m.pequenos.forEach((p) => comAlvos.add(p));
    if (largura <= 430 && caminho === "/") {
      if (!m.barra) falhas.push(`${largura}px: barra de navegacao inferior ausente`);
      if (m.alturaTopo > 64) falhas.push(`${largura}px: cabecalho em mais de uma linha (${Math.round(m.alturaTopo)}px)`);
    }
  }
  const ok = !comRolagem.length && !comAlvos.size;
  console.log(`  ${ok ? "OK    " : "FALHOU"} ${String(largura).padStart(4)}px  ${paginas.length} paginas` +
    (comRolagem.length ? `  rolagem: ${comRolagem.slice(0, 5).join(", ")}` : "") +
    (comAlvos.size ? `  alvos < 44px: ${[...comAlvos].sort().slice(0, 6).join(", ")}` : ""));
  if (!ok) falhas.push(`${largura}px`);
  await ctx.close();
}
await navegador.close();
console.log(`\n${falhas.length ? `${falhas.length} falha(s): ${falhas.join("; ")}` : "0 falhas"}`);
process.exit(falhas.length ? 1 : 0);
