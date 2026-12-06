#!/usr/bin/env node
// Compara a API rodando em PostgreSQL com a API rodando em H2, rota por rota.
//
// Uso (as duas APIs já no ar, com bancos novos e vazios de interações):
//   node scripts/comparar-h2-postgres.mjs http://localhost:18080 http://localhost:18081
//
// O primeiro endereço deve ser a API em PostgreSQL; o segundo, a API em H2.
// Leitura: compara o JSON de todas as listas e de todos os verbetes.
// Escrita: cria uma sessão e registra interações nas duas, e compara as respostas e os erros.
// Termina com código 1 se houver qualquer diferença.

import { isDeepStrictEqual } from "node:util";

const [PG, H2] = process.argv.slice(2, 4).map((u) => u?.replace(/\/+$/, ""));
if (!PG || !H2) {
  console.error("Uso: node scripts/comparar-h2-postgres.mjs <api-postgres> <api-h2>");
  process.exit(2);
}
const diferencas = [];
const contagem = { get: 0, post: 0 };

async function pedir(base, caminho, corpo) {
  const opcoes = { headers: { "Content-Type": "application/json" }, signal: AbortSignal.timeout(30000) };
  if (corpo !== undefined) Object.assign(opcoes, { method: "POST", body: typeof corpo === "string" ? corpo : JSON.stringify(corpo) });
  const r = await fetch(base + caminho, opcoes);
  const texto = await r.text();
  try {
    return [r.status, JSON.parse(texto || "null")];
  } catch {
    return [r.status, texto];
  }
}

const curto = (v) => JSON.stringify(v).slice(0, 200);

async function compararGet(caminho) {
  contagem.get++;
  const a = await pedir(PG, caminho), b = await pedir(H2, caminho);
  if (!isDeepStrictEqual(a, b)) diferencas.push(`GET ${caminho}: PostgreSQL=${curto(a)} | H2=${curto(b)}`);
  return a[1];
}

// tira o que muda de uma execução para outra (id gerado, horário, caminho da instância)
function semVariaveis(resposta) {
  if (resposta && typeof resposta === "object" && !Array.isArray(resposta)) {
    return Object.fromEntries(Object.entries(resposta)
      .filter(([k]) => !["id", "sessaoId", "iniciadaEm", "ocorridoEm", "instance", "timestamp"].includes(k))
      .map(([k, v]) => [k, semVariaveis(v)]));
  }
  return resposta;
}

async function compararPost(caminho, corpoPg, corpoH2 = corpoPg, esperado = null) {
  contagem.post++;
  const a = await pedir(PG, caminho, corpoPg), b = await pedir(H2, caminho, corpoH2);
  if (a[0] !== b[0] || !isDeepStrictEqual(semVariaveis(a[1]), semVariaveis(b[1]))) diferencas.push(`POST ${caminho}: PostgreSQL=${curto(a)} | H2=${curto(b)}`);
  if (esperado !== null && a[0] !== esperado) diferencas.push(`POST ${caminho}: esperado ${esperado}, PostgreSQL respondeu ${a[0]}`);
  return [a, b];
}

// --- leitura ---
for (const rota of ["/api/eixos", "/api/periodos", "/api/eventos", "/api/personagens", "/api/tecnologias",
  "/api/exposicoes", "/api/fontes", "/api/eventos?brasil=true", "/api/eventos?brasil=false"]) await compararGet(rota);
for (const eixo of await compararGet("/api/eixos")) await compararGet("/api/eventos?eixo=" + eixo.slug);
for (const periodo of await compararGet("/api/periodos")) await compararGet(`/api/periodos/${periodo.slug}/eventos`);
for (const colecao of ["eventos", "personagens", "tecnologias", "exposicoes"]) {
  for (const item of await compararGet("/api/" + colecao)) await compararGet(`/api/${colecao}/${item.slug}`);
}
for (const termo of ["linux", "cobol", "plankalkul", "computação", "BRASIL", "pix", "ia"]) {
  const q = encodeURIComponent(termo);
  await compararGet(`/api/busca?q=${q}`);
  await compararGet(`/api/busca?q=${q}&ordem=cronologica`);
}
for (const rota of ["/api/busca?q=a", "/api/busca", "/api/eventos/nao-existe", "/api/periodos/nao-existe/eventos"]) await compararGet(rota);

// --- escrita ---
const [[, sPg], [, sH2]] = await compararPost("/api/sessoes", { dispositivo: "comparacao" }, undefined, 201);
for (const [tipo, tela, alvoTipo, alvoId] of [["ABRIR_TELA", "inicio", null, null],
  ["ABRIR_PERIODO", "periodo", "PERIODO", "fundamentos"],
  ["ABRIR_EVENTO", "evento", "EVENTO", "urna-eletronica-brasileira"],
  ["FILTRAR_EIXO", "linha-do-tempo", "EIXO", "sistemas"],
  ["BUSCAR", "busca", "BUSCA", "cobol"]]) {
  const corpo = { tipoEvento: tipo, tela, alvoTipo, alvoId };
  await compararPost("/api/interacoes", { ...corpo, sessaoId: sPg.id }, { ...corpo, sessaoId: sH2.id }, 201);
}
await compararPost("/api/interacoes", { sessaoId: "nao-existe", tipoEvento: "ABRIR_TELA", tela: "x" }, undefined, 404);
await compararPost("/api/interacoes", { sessaoId: sPg.id, tela: "x" }, { sessaoId: sH2.id, tela: "x" }, 400);
await compararPost("/api/interacoes", { sessaoId: "x", tipoEvento: "INEXISTENTE", tela: "x" }, undefined, 400);
await compararPost("/api/interacoes", { sessaoId: "x", tipoEvento: "ABRIR_TELA", tela: "t".repeat(61) }, undefined, 400);
await compararPost("/api/interacoes", "{nao e json", undefined, 400);
const estat = await compararGet("/api/estatisticas");

console.log(`Rotas GET comparadas: ${contagem.get}; requisicoes POST comparadas: ${contagem.post}`);
console.log("Estatisticas depois das interacoes:", JSON.stringify(estat).slice(0, 300));
if (diferencas.length) {
  console.log(`${diferencas.length} diferenca(s):`);
  for (const d of diferencas.slice(0, 30)) console.log(" -", d);
  process.exit(1);
}
console.log("Nenhuma diferenca entre PostgreSQL e H2.");
