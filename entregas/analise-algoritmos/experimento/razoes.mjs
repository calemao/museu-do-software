// Calcula a tabela de razões a partir de resultados.csv (dados medidos por Ordenacao.java):
// razão entre tamanhos consecutivos (n dobra a cada linha) e entre os dois algoritmos.
// Uso: node razoes.mjs > razoes.txt
// O gráfico grafico-tempos.png foi gerado a partir do mesmo resultados.csv.
import { readFileSync } from "node:fs";

const linhas = readFileSync(new URL("resultados.csv", import.meta.url), "utf8").split(/\r?\n/).filter((l) => l && !l.startsWith("#"));
const cab = linhas[0].split(",");
const dados = {};
for (const l of linhas.slice(1)) {
  const r = Object.fromEntries(l.split(",").map((v, i) => [cab[i], v]));
  (dados[r.algoritmo] ??= []).push([parseInt(r.n, 10), parseFloat(r.mediana_ms)]);
}
console.log("n;insercao_ms;intercalacao_ms;razao_insercao;razao_intercalacao;insercao/intercalacao");
let ant = null;
dados.insercao.forEach(([n, ti], i) => {
  const tm = dados.intercalacao[i][1];
  const ri = ant ? (ti / ant[0]).toFixed(2) : "-";
  const rm = ant ? (tm / ant[1]).toFixed(2) : "-";
  console.log(`${n};${ti.toFixed(3)};${tm.toFixed(3)};${ri};${rm};${(ti / tm).toFixed(1)}`);
  ant = [ti, tm];
});
