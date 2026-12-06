#!/usr/bin/env node
// Converte uma aba da planilha de pesquisa (baixada como CSV) no arquivo correspondente de conteudo/.
//
// Uso:
//   node scripts/planilha-para-txt.mjs Eventos caminho/Eventos.csv
//   (abas: Eventos, Personagens, Tecnologias, Exposicoes, Relacoes, Midias)
// Depois: node scripts/gerar-migracoes.mjs
//
// A coluna de observação interna de cada aba não é exportada. Na aba Eventos, as colunas J a M
// (slug, ano final, data aproximada, nota sobre a data) alimentam a cronologia do acervo.

import { readFileSync, writeFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const RAIZ = join(dirname(fileURLToPath(import.meta.url)), "..");
const letras = (s) => [...s].map((c) => c.charCodeAt(0) - 65);

const ABAS = {
  Eventos: ["eventos.txt", letras("ABCDEFGHJKLM"),
    "# Exportacao da aba Eventos da planilha de pesquisa (colunas A-H e J-M; a coluna I, observacao interna, fica de fora).\n" +
    "# periodo || data || titulo || resumo || brasil || tipo || fontes || prioridade || slug || ano final || data aproximada || nota sobre a data\n"],
  Personagens: ["personagens.txt", letras("ABCDEFGHI"),
    "# Exportacao da aba Personagens da planilha (sem a coluna Observacao, que e interna). Separador \" || \".\n" +
    "# slug || nome || tipo || nascimento || falecimento || pais || papel || eventos || fonte\n"],
  Tecnologias: ["tecnologias.txt", letras("ABCDEFGH"),
    "# Exportacao da aba Tecnologias da planilha (sem a coluna Observacao, que e interna). Separador \" || \".\n" +
    "# slug || nome || categoria || ano || descricao || brasil || eventos || fonte\n"],
  Exposicoes: ["exposicoes.txt", letras("ABCDE"),
    "# Exportacao da aba Exposicoes da planilha (sem a coluna Observacao). Separador \" || \".\n" +
    "# ordem || slug || titulo || descricao || eventos (na ordem de exibicao)\n"],
  Relacoes: ["relacoes.txt", letras("ABCD"),
    "# Exportacao da aba Relacoes da planilha. Ficam de fora as relacoes marcadas como \"proposta pelo projeto\"\n" +
    "# na coluna E, ate serem confirmadas em fonte. Separador \" || \".\n" +
    "# evento A || tipo de relacao || evento B || base da relacao\n"],
  Midias: ["midias.txt", letras("ABCDEFGHIJKL"),
    "# Exportacao da aba Midias da planilha (fonte: planilha de pesquisa). Campos separados por \" || \".\n" +
    "# verbete (slug) || ordem || titulo || url da imagem || pagina de origem || autor ou instituicao || " +
    "licenca ou situacao || credito exibido || legenda || texto alternativo || provisoria || observacao\n" +
    "# Provisoria = Sim: imagem protegida, uso academico interno; substituir antes de qualquer publicacao.\n"],
};

function falhar(msg) {
  console.error(msg);
  process.exit(1);
}

// CSV no formato do Google Planilhas: vírgula, aspas duplas, aspas escapadas como "" e quebras de linha dentro de aspas
function lerCsv(texto) {
  if (texto.charCodeAt(0) === 0xfeff) texto = texto.slice(1);
  const linhas = [];
  let linha = [], campo = "", aspas = false;
  for (let i = 0; i < texto.length; i++) {
    const c = texto[i];
    if (aspas) {
      if (c === '"' && texto[i + 1] === '"') { campo += '"'; i++; }
      else if (c === '"') aspas = false;
      else campo += c;
    } else if (c === '"') aspas = true;
    else if (c === ",") { linha.push(campo); campo = ""; }
    else if (c === "\n" || c === "\r") {
      if (c === "\r" && texto[i + 1] === "\n") i++;
      linha.push(campo); linhas.push(linha); linha = []; campo = "";
    } else campo += c;
  }
  if (campo !== "" || linha.length) { linha.push(campo); linhas.push(linha); }
  return linhas;
}

function limpar(valor) {
  let texto = (valor ?? "").replaceAll("\n", " ").trim();
  if (texto.includes("||")) falhar(`o texto nao pode conter '||': ${texto.slice(0, 60)}`);
  if (/^\d+\.0$/.test(texto)) texto = texto.slice(0, -2); // número lido como 1.0
  return texto;
}

const [aba, csv] = process.argv.slice(2);
if (!ABAS[aba] || !csv) falhar("Uso: node scripts/planilha-para-txt.mjs <Eventos|Personagens|Tecnologias|Exposicoes|Relacoes|Midias> arquivo.csv");
const [arquivo, indices, cabecalho] = ABAS[aba];

const corpo = lerCsv(readFileSync(csv, "utf8")).slice(1);
const saida = [];
corpo.forEach((bruta, n) => {
  if (!bruta.some((c) => c.trim())) return;
  const linha = [...bruta, ...Array(26).fill("")];
  if (aba === "Relacoes" && linha[4].toLowerCase().includes("proposta pelo projeto")) return;
  if (aba === "Midias" && !linha[0].trim()) falhar(`linha ${n + 2} da planilha sem verbete`);
  const valores = indices.map((i) => limpar(linha[i]));
  if (aba === "Eventos") valores[0] = valores[0].split(".")[0].trim(); // "4. Internet (1990–2010)" -> "4"
  saida.push(valores.join(" || "));
});
writeFileSync(join(RAIZ, "conteudo", arquivo), cabecalho + saida.join("\n") + "\n", "utf8");
console.log(`${saida.length} linhas -> conteudo/${arquivo}`);
