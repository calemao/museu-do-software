import { analisar, inline } from './texto-rico.parser';

describe('analisar (texto ampliado)', () => {
  it('reconhece secoes, paragrafos, listas, destaques, marcos e imagens', () => {
    const b = analisar(
      '## Contexto\n\nUma linha\ncontinua.\n\n- um\n- dois\n\n> **Curiosidade.** Algo.\n\n[[imagem 2]]\n[[comparar 1 2]]\n\n:: 1969 | Começo.\n:: 1973 | Em C.',
    );
    expect(b.map((x) => x.tipo)).toEqual(['titulo', 'paragrafo', 'lista', 'destaque', 'imagem', 'comparar', 'marcos']);
    expect(b[0]).toEqual({ tipo: 'titulo', id: 'sec-contexto', texto: 'Contexto' });
    expect(b[4]).toEqual({ tipo: 'imagem', indice: 1 });
    expect(b[6].tipo === 'marcos' && b[6].itens.length).toBe(2);
  });

  it('formata negrito, italico e codigo', () => {
    expect(inline('a **b** *c* `d`').map((p) => p.tipo)).toEqual([
      'texto', 'negrito', 'texto', 'italico', 'texto', 'codigo',
    ]);
  });

  it('preserva a indentacao dos blocos de codigo e reconhece interativos', () => {
    const b = analisar('```fortran Soma\n      DO 10 I = 1, 100\n   10 CONTINUE\n```\n\n[[interativo maquina-turing]]');
    expect(b[0]).toEqual({ tipo: 'codigo', linguagem: 'fortran', titulo: 'Soma', linhas: ['      DO 10 I = 1, 100', '   10 CONTINUE'] });
    expect(b[1]).toEqual({ tipo: 'interativo', nome: 'maquina-turing' });
  });

  it('reconhece links internos e externos', () => {
    const p = inline('veja [Unix](/evento/unix) e [W3C](https://www.w3.org)');
    expect(p[1]).toEqual({ t: 'Unix', tipo: 'link', href: '/evento/unix' });
    expect(p[3]).toEqual({ t: 'W3C', tipo: 'link', href: 'https://www.w3.org' });
  });

  it('texto nulo vira lista vazia', () => {
    expect(analisar(null)).toEqual([]);
  });
});
