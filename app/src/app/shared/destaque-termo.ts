/** Divide `texto` em partes, marcando a primeira ocorrencia de `termo` (ignora acentos e maiusculas). */
export interface Parte {
  t: string;
  m: boolean;
}

const sem = (c: string) => c.normalize('NFD').replace(/\p{Diacritic}/gu, '').toLowerCase();

export function normalizar(texto: string): string {
  return [...texto].map(sem).join('');
}

export function partes(texto: string, termo: string): Parte[] {
  const q = normalizar(termo.trim());
  if (!q) {
    return [{ t: texto, m: false }];
  }
  const chars = [...texto];
  const norm = chars.map(sem);
  const alvo = norm.join('');
  const pos = alvo.indexOf(q);
  if (pos < 0) {
    return [{ t: texto, m: false }];
  }
  // converte posicao no texto normalizado para indice de caractere original
  let acc = 0;
  let ini = -1;
  let fim = chars.length;
  for (let i = 0; i < chars.length; i++) {
    if (ini < 0 && acc >= pos) {
      ini = i;
    }
    acc += norm[i].length;
    if (ini >= 0 && acc >= pos + q.length) {
      fim = i + 1;
      break;
    }
  }
  if (ini < 0) {
    return [{ t: texto, m: false }];
  }
  return [
    { t: chars.slice(0, ini).join(''), m: false },
    { t: chars.slice(ini, fim).join(''), m: true },
    { t: chars.slice(fim).join(''), m: false },
  ].filter((p) => p.t);
}
