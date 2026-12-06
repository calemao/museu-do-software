#!/usr/bin/env node
// Gera docs/licencas-imagens.md: condições de uso das imagens registradas em conteudo/midias.txt.
//
// Não confere as páginas de origem (isso foi feito à mão e está registrado na coluna de observação da planilha).
// Classifica a licença declarada, indica o que cada uma exige numa publicação e sinaliza o que precisa de
// atenção. Não altera nenhuma licença.
//
// Uso: node scripts/auditar-licencas.mjs

import { readFileSync, writeFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const RAIZ = join(dirname(fileURLToPath(import.meta.url)), "..");
const ORIGEM = join(RAIZ, "conteudo", "midias.txt");
const DESTINO = join(RAIZ, "docs", "licencas-imagens.md");
const CAMPOS = ["verbete", "ordem", "titulo", "url", "pagina", "autor", "licenca", "credito", "legenda", "alt", "provisoria", "observacao"];

function familia(lic) {
  const l = lic.toLowerCase();
  if (l.includes("domínio público") || l.includes("cc0")) return "Domínio público / CC0";
  if (l.includes("cc by-sa") || l.includes("gfdl")) return "CC BY-SA ou GFDL (atribuição + mesma licença)";
  if (l.includes("cc by")) return "CC BY (atribuição)";
  if (l.includes("mit") || l.includes("apache")) return "Licença de software (MIT / Apache 2.0)";
  return "Permissão específica";
}

// [atribuição exigida, outras condições]
function condicoes(lic) {
  const l = lic.toLowerCase();
  if (l.includes("domínio público") || l.startsWith("cc0")) return ["Não exigida (recomendada)", "—"];
  const outras = [];
  if (l.includes("by-sa")) outras.push("obra derivada sob a mesma licença");
  if (l.includes("gfdl") && !l.includes("cc by-sa")) outras.push("GFDL: acompanhar o texto da licença");
  if (l.includes("mit") || l.includes("apache")) outras.push("manter o aviso de copyright e a licença");
  if (l.includes("jornal da usp")) outras.push("citar o Jornal da USP e o autor");
  return ["Sim", outras.join("; ") || "—"];
}

function alertas(r) {
  const a = [];
  const l = r.licenca.toLowerCase();
  if (/\bmarca (registrada|da)\b/.test(l) || r.titulo.toLowerCase().includes("logotipo")) a.push("marca registrada: usar só para identificar a empresa");
  if (l.includes("segundo o wikimedia commons")) a.push("domínio público pela marcação do Commons; confirmar a origem antes de uso comercial");
  if (l.includes("sem autorização registrada")) a.push("marcação CC0 do Commons não usada; uso apoiado na política do Jornal da USP");
  if (l.includes("permissão de")) a.push("permissão pessoal do autor; manter a atribuição");
  if (!r.credito.trim()) a.push("SEM CRÉDITO EXIBIDO");
  if (!r.pagina.trim()) a.push("SEM PÁGINA DE ORIGEM");
  if (!r.alt.trim()) a.push("SEM TEXTO ALTERNATIVO");
  if (r.provisoria.trim().toLowerCase() === "sim") a.push("PROVISÓRIA: não publicar");
  if (!/(conferid|revalidad|confirmad)[ao]s?.*\d{2}\/\d{2}\/\d{4}|\d{2}\/\d{2}\/\d{4}.*(conferid|revalidad|confirmad)/i.test(r.observacao)) {
    a.push("sem data de conferência registrada");
  }
  return a;
}

// contagem em ordem decrescente; empates na ordem em que apareceram
function contar(valores) {
  const m = new Map();
  for (const v of valores) m.set(v, (m.get(v) ?? 0) + 1);
  return [...m.entries()].sort((a, b) => b[1] - a[1]);
}

const maiusculo = (s) => s === s.toUpperCase() && s !== s.toLowerCase();

const regs = readFileSync(ORIGEM, "utf8").split(/\r\n|\r|\n/)
  .filter((l) => l.trim() && !l.startsWith("#"))
  .map((l) => {
    const c = l.split(" || ").map((x) => x.trim());
    return Object.fromEntries(CAMPOS.map((k, i) => [k, c[i] ?? ""]));
  });
const fam = contar(regs.map((r) => familia(r.licenca)));
const hosts = contar(regs.map((r) => r.url.replace(/^https?:\/\/([^/]+)\/.*$/s, "$1")));
const comAlerta = regs.filter((r) => alertas(r).length);
const graves = regs.filter((r) => alertas(r).some((x) => maiusculo(x) || x.startsWith("SEM") || x.startsWith("PROV")));

const exige = {
  "Domínio público / CC0": "Nada; recomenda-se manter o crédito",
  "CC BY-SA ou GFDL (atribuição + mesma licença)": "Crédito ao autor, indicação da licença e link; obra derivada (recorte, montagem) sob a mesma licença",
  "CC BY (atribuição)": "Crédito ao autor, indicação da licença e link",
  "Licença de software (MIT / Apache 2.0)": "Manter o aviso de copyright e a indicação da licença",
  "Permissão específica": "Seguir a permissão registrada (ver tabela)",
};
const out = ["# Licenças das imagens", "",
  "Arquivo gerado por `scripts/auditar-licencas.mjs` a partir de `conteudo/midias.txt`. Não edite à mão.", "",
  "Este documento resume **o que cada licença exige** numa publicação. A conferência de cada licença na página " +
  "de origem foi feita à mão e está registrada na planilha (coluna de observação) e no inventário de " +
  "[auditoria-verbetes.md](auditoria-verbetes.md). Ter uma licença registrada não autoriza qualquer uso: " +
  "as condições abaixo valem para qualquer publicação.", "",
  "## Resumo", "",
  regs.some((r) => r.provisoria.toLowerCase() === "sim") ? `- **${regs.length} imagens**.` : `- **${regs.length} imagens**, nenhuma provisória.`,
  `- Imagens sem crédito, sem página de origem, sem texto alternativo ou provisórias: **${graves.length}**.`,
  `- Imagens com algum ponto de atenção (marca, marcação de domínio público feita por terceiros, permissão específica, sem data de conferência): **${comAlerta.length}**.`,
  "", "| Família de licença | Imagens | O que exige |", "| --- | ---: | --- |",
  ...fam.map(([k, v]) => `| ${k} | ${v} | ${exige[k]} |`),
  "", "Hospedagem das imagens (todas externas ao projeto):", "",
  ...hosts.map(([h, n]) => `- \`${h}\`: ${n}`),
  "", "## Como o museu cumpre as condições", "",
  "- Cada imagem é exibida com o crédito, a licença e um link para a página de origem (componente `Figura`).",
  "- As imagens são carregadas do endereço original, sem cópia nem recorte; por isso nenhuma obra derivada é distribuída.",
  "- Logotipos aparecem só para identificar a empresa ou o produto do verbete.", "",
  "## Antes de copiar as imagens para dentro do projeto", "",
  "Copiar as imagens para o repositório (para não depender da internet na apresentação) é permitido por todas as " +
  "licenças registradas, desde que o crédito, a licença e o link de origem continuem visíveis. Cuidados:", "",
  "- Imagens CC BY-SA ou GFDL redimensionadas ou recortadas viram obra derivada e precisam continuar sob a mesma licença.",
  "- Imagens GFDL exigem que o texto da licença acompanhe a distribuição; prefira a opção CC BY-SA quando o arquivo tiver licença dupla.",
  "- Para a imagem do Patinho Feio, vale a política do Jornal da USP (citar o jornal e o autor).",
  "", "## Pontos de atenção", "",
  "| Verbete | Imagem | Licença registrada | Atenção |", "| --- | --- | --- | --- |",
  ...comAlerta.map((r) => `| ${r.verbete} | ${r.titulo} | ${r.licenca} | ${alertas(r).join("; ")} |`),
  "", "## Todas as imagens", "",
  "| Verbete | Nº | Imagem | Autor ou instituição | Licença | Atribuição | Outras condições |",
  "| --- | ---: | --- | --- | --- | --- | --- |",
  ...regs.map((r) => {
    const [atr, outras] = condicoes(r.licenca);
    return `| ${r.verbete} | ${r.ordem} | [${r.titulo}](${r.pagina}) | ${r.autor} | ${r.licenca} | ${atr} | ${outras} |`;
  }),
];
writeFileSync(DESTINO, out.join("\n") + "\n", "utf8");
console.log(`${regs.length} imagens; ${graves.length} com falta grave; ${comAlerta.length} com ponto de atenção -> docs/licencas-imagens.md`);
