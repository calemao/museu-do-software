#!/usr/bin/env node
// Serve o build de produção do Angular (com o service worker da PWA) e encaminha /api para a API Spring.
//
// Uso (na raiz do repositório, com a API rodando em :8080):
//   cd app && npx ng build && cd ..
//   node scripts/servir-pwa.mjs                     # http://localhost:4300, só neste computador
//   node scripts/servir-pwa.mjs --porta 5000 --api http://localhost:8080
//   node scripts/servir-pwa.mjs --rede --https certificado.pem chave.pem   # HTTPS na rede local (iPhone)
//
// Por que existe: o `ng serve` não ativa o service worker, então a instalação, o cache e o modo offline
// só podem ser testados com o build de produção. O service worker só funciona em contexto seguro:
// HTTPS ou localhost. Por padrão o servidor atende apenas este computador (127.0.0.1); `--rede` abre
// para a rede local (nunca para a internet), e `--https` usa um certificado local (mkcert). O passo a
// passo para Android (adb reverse, sem certificado) e iPhone (HTTPS local) está em docs/mobile-pwa.md.

import { createReadStream, existsSync, readFileSync, statSync } from "node:fs";
import http from "node:http";
import https from "node:https";
import { dirname, extname, join, normalize, sep } from "node:path";
import { fileURLToPath } from "node:url";

const RAIZ = join(dirname(fileURLToPath(import.meta.url)), "..");
const DIST = join(RAIZ, "app", "dist", "app", "browser");
const PREFIXOS_API = ["/api/", "/v3/", "/swagger-ui", "/swagger-claro"];
const SALTO = new Set(["connection", "keep-alive", "transfer-encoding", "te", "trailer", "upgrade", "proxy-authorization", "proxy-authenticate"]);
const SEM_CACHE = new Set(["/", "/index.html", "/ngsw-worker.js", "/ngsw.json", "/manifest.webmanifest"]);
const TIPOS = {
  ".html": "text/html; charset=utf-8", ".js": "text/javascript; charset=utf-8", ".mjs": "text/javascript; charset=utf-8",
  ".css": "text/css; charset=utf-8", ".json": "application/json", ".webmanifest": "application/manifest+json",
  ".svg": "image/svg+xml", ".png": "image/png", ".jpg": "image/jpeg", ".jpeg": "image/jpeg", ".webp": "image/webp",
  ".ico": "image/x-icon", ".woff": "font/woff", ".woff2": "font/woff2", ".ttf": "font/ttf", ".txt": "text/plain; charset=utf-8",
};

// argumentos
const args = process.argv.slice(2);
const opcao = (nome, padrao) => {
  const i = args.indexOf(nome);
  return i >= 0 ? args[i + 1] : padrao;
};
const porta = Number(opcao("--porta", 4300));
const api = opcao("--api", "http://localhost:8080").replace(/\/+$/, "");
const rede = args.includes("--rede");
const iHttps = args.indexOf("--https");
const certificado = iHttps >= 0 ? [args[iHttps + 1], args[iHttps + 2]] : null;

if (!existsSync(join(DIST, "index.html"))) {
  console.error(`Build nao encontrado em ${DIST}. Rode antes: cd app && npx ng build`);
  process.exit(1);
}

function encaminhar(req, res) {
  const alvo = new URL(api + req.url);
  const cabecalhos = Object.fromEntries(Object.entries(req.headers).filter(([k]) => !SALTO.has(k) && k !== "host"));
  const cliente = alvo.protocol === "https:" ? https : http;
  const pedido = cliente.request(alvo, { method: req.method, headers: cabecalhos, timeout: 30000 }, (resposta) => {
    const saida = Object.fromEntries(Object.entries(resposta.headers).filter(([k]) => !SALTO.has(k)));
    res.writeHead(resposta.statusCode, saida);
    resposta.pipe(res);
  });
  const falha = () => {
    if (res.headersSent) return res.destroy();
    res.writeHead(502, { "Content-Type": "text/plain; charset=utf-8" });
    res.end(`API fora do ar em ${api}`);
  };
  pedido.on("timeout", () => pedido.destroy());
  pedido.on("error", falha);
  req.pipe(pedido);
}

function servirArquivo(req, res, caminho) {
  let arquivo = normalize(join(DIST, decodeURIComponent(caminho)));
  if (!arquivo.startsWith(DIST + sep) && arquivo !== DIST) {
    res.writeHead(403).end();
    return;
  }
  let rota = caminho;
  if (caminho === "/" || !existsSync(arquivo) || !statSync(arquivo).isFile()) {
    // rota do Angular (ex.: /evento/unix): devolve o index.html e o roteador do app resolve
    arquivo = join(DIST, "index.html");
    rota = "/index.html";
  }
  const cabecalhos = {
    "Content-Type": TIPOS[extname(arquivo).toLowerCase()] ?? "application/octet-stream",
    "Content-Length": statSync(arquivo).size,
  };
  // o service worker e o index.html nunca podem ficar presos no cache HTTP, senão a atualização trava
  if (SEM_CACHE.has(caminho) || SEM_CACHE.has(rota)) cabecalhos["Cache-Control"] = "no-cache";
  res.writeHead(200, cabecalhos);
  if (req.method === "HEAD") res.end();
  else createReadStream(arquivo).pipe(res);
}

function rotear(req, res) {
  const caminho = req.url.split("?", 1)[0];
  if (PREFIXOS_API.some((p) => caminho.startsWith(p)) || req.method === "POST") return encaminhar(req, res);
  if (req.method !== "GET" && req.method !== "HEAD") return res.writeHead(405).end();
  servirArquivo(req, res, caminho);
}

const servidor = certificado
  ? https.createServer({ cert: readFileSync(certificado[0]), key: readFileSync(certificado[1]) }, rotear)
  : http.createServer(rotear);
servidor.listen(porta, rede ? "0.0.0.0" : "127.0.0.1", () => {
  const esquema = certificado ? "https" : "http";
  console.log(`Museu do Software (PWA) em ${esquema}://localhost:${porta} (${rede ? "rede local" : "somente este computador"})  |  API: ${api}`);
  console.log("Ctrl+C para parar.");
});
