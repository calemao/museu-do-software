/**
 * Formato dos textos ampliados (conteudo/textos/*.md):
 *   ## Titulo            -> secao (entra no sumario)
 *   paragrafo            -> paragrafo (linhas seguidas sao unidas)
 *   - item               -> lista
 *   > **Rotulo.** texto  -> bloco de destaque (curiosidade)
 *   :: data | texto      -> marco de uma linha do tempo (linhas seguidas formam uma linha)
 *   [[imagem N]]         -> figura com a N-esima imagem do verbete
 *   [[comparar N M]]     -> duas imagens lado a lado (antes e depois)
 *   [[interativo nome]]  -> componente interativo (maquina-turing, programa-armazenado, camadas-gnu-linux, jvm, fluxo-pix, fluxo-llm)
 *   ```linguagem Titulo   -> bloco de codigo (fecha com ```), com indentacao preservada
 * Inline: **negrito**, *italico*, `codigo`, [texto](/evento/slug) (link interno) ou [texto](https://...).
 */
export type Inline = {
  t: string;
  tipo: 'texto' | 'negrito' | 'italico' | 'codigo' | 'link';
  href?: string;
};

export type Bloco =
  | { tipo: 'titulo'; id: string; texto: string }
  | { tipo: 'paragrafo'; partes: Inline[] }
  | { tipo: 'lista'; itens: Inline[][] }
  | { tipo: 'destaque'; partes: Inline[] }
  | { tipo: 'marcos'; itens: { data: string; partes: Inline[] }[] }
  | { tipo: 'imagem'; indice: number }
  | { tipo: 'interativo'; nome: string }
  | { tipo: 'codigo'; linguagem: string; titulo: string; linhas: string[] }
  | { tipo: 'comparar'; a: number; b: number };

export function inline(texto: string): Inline[] {
  const partes: Inline[] = [];
  const re = /(\[[^\]]+\]\([^)\s]+\)|\*\*[^*]+\*\*|\*[^*\s][^*]*\*|`[^`]+`)/g;
  let ultimo = 0;
  for (const m of texto.matchAll(re)) {
    if (m.index! > ultimo) {
      partes.push({ t: texto.slice(ultimo, m.index), tipo: 'texto' });
    }
    const s = m[0];
    const link = s.match(/^\[([^\]]+)\]\(([^)\s]+)\)$/);
    if (link) {
      partes.push({ t: link[1], tipo: 'link', href: link[2] });
    } else if (s.startsWith('**')) {
      partes.push({ t: s.slice(2, -2), tipo: 'negrito' });
    } else if (s.startsWith('`')) {
      partes.push({ t: s.slice(1, -1), tipo: 'codigo' });
    } else {
      partes.push({ t: s.slice(1, -1), tipo: 'italico' });
    }
    ultimo = m.index! + s.length;
  }
  if (ultimo < texto.length) {
    partes.push({ t: texto.slice(ultimo), tipo: 'texto' });
  }
  return partes;
}

export function idDe(texto: string): string {
  return (
    'sec-' +
    texto
      .normalize('NFD')
      .replace(/\p{Diacritic}/gu, '')
      .toLowerCase()
      .replace(/[^a-z0-9]+/g, '-')
      .replace(/(^-|-$)/g, '')
  );
}

export function analisar(texto: string | null): Bloco[] {
  const blocos: Bloco[] = [];
  let paragrafo: string[] = [];
  const fecharParagrafo = () => {
    if (paragrafo.length) {
      blocos.push({ tipo: 'paragrafo', partes: inline(paragrafo.join(' ')) });
      paragrafo = [];
    }
  };
  let codigo: { tipo: 'codigo'; linguagem: string; titulo: string; linhas: string[] } | null = null;
  for (const bruta of (texto ?? '').split('\n')) {
    const linha = bruta.trim();
    if (codigo) {
      if (linha === '```') {
        blocos.push(codigo);
        codigo = null;
      } else {
        codigo.linhas.push(bruta.replace(/\s+$/, ''));
      }
      continue;
    }
    const ultimo = blocos[blocos.length - 1];
    let m: RegExpMatchArray | null;
    if ((m = linha.match(/^```(\S*)\s*(.*)$/))) {
      fecharParagrafo();
      codigo = { tipo: 'codigo', linguagem: m[1], titulo: m[2], linhas: [] };
    } else if (!linha) {
      fecharParagrafo();
    } else if ((m = linha.match(/^##\s+(.+)$/))) {
      fecharParagrafo();
      blocos.push({ tipo: 'titulo', id: idDe(m[1]), texto: m[1] });
    } else if ((m = linha.match(/^\[\[imagem (\d+)\]\]$/))) {
      fecharParagrafo();
      blocos.push({ tipo: 'imagem', indice: Number(m[1]) - 1 });
    } else if ((m = linha.match(/^\[\[interativo ([a-z0-9-]+)\]\]$/))) {
      fecharParagrafo();
      blocos.push({ tipo: 'interativo', nome: m[1] });
    } else if ((m = linha.match(/^\[\[comparar (\d+) (\d+)\]\]$/))) {
      fecharParagrafo();
      blocos.push({ tipo: 'comparar', a: Number(m[1]) - 1, b: Number(m[2]) - 1 });
    } else if ((m = linha.match(/^>\s?(.*)$/))) {
      fecharParagrafo();
      if (ultimo?.tipo === 'destaque' && paragrafo.length === 0) {
        ultimo.partes.push({ t: ' ', tipo: 'texto' }, ...inline(m[1]));
      } else {
        blocos.push({ tipo: 'destaque', partes: inline(m[1]) });
      }
    } else if ((m = linha.match(/^::\s*([^|]+?)\s*\|\s*(.+)$/))) {
      fecharParagrafo();
      const item = { data: m[1], partes: inline(m[2]) };
      if (ultimo?.tipo === 'marcos') {
        ultimo.itens.push(item);
      } else {
        blocos.push({ tipo: 'marcos', itens: [item] });
      }
    } else if ((m = linha.match(/^-\s+(.+)$/))) {
      fecharParagrafo();
      if (ultimo?.tipo === 'lista') {
        ultimo.itens.push(inline(m[1]));
      } else {
        blocos.push({ tipo: 'lista', itens: [inline(m[1])] });
      }
    } else {
      paragrafo.push(linha);
    }
  }
  fecharParagrafo();
  if (codigo) {
    blocos.push(codigo);
  }
  return blocos;
}
