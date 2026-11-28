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

  it('texto nulo vira lista vazia', () => {
    expect(analisar(null)).toEqual([]);
  });
});
