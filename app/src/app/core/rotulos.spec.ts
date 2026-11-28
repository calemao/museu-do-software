import { describe, expect, it } from 'vitest';
import { dataDoEvento, emOrdemCronologica } from './rotulos';

/** Mesma formula do backend (Cronologia.chave): ((ano * 100 + mes) * 100 + dia) * 100000 + id. */
const chave = (ano: number, mes: number | null, dia: number | null, id: number) =>
  ((ano * 100 + (mes ?? 0)) * 100 + (dia ?? 0)) * 100000 + id;

describe('ordem cronologica', () => {
  const ev = (slug: string, ano: number, mes: number | null, dia: number | null, id: number) => ({
    slug, chaveCronologica: chave(ano, mes, dia, id),
  });

  it('ordena por ano, mes e dia como numeros, nunca como texto', () => {
    const lista = [
      ev('linux', 1991, 8, 25, 19),
      ev('www', 1991, 8, 6, 18),
      ev('conexao', 1991, null, null, 49), // so o ano: vem antes dos eventos com data completa no mesmo ano
      ev('note-g', 1843, null, null, 1),
      ev('edvac', 1945, 6, 30, 4),
      ev('plankalkul', 1942, null, null, 3), // intervalo 1942–1945 ordenado pelo inicio
    ];
    expect(emOrdemCronologica(lista).map((e) => e.slug)).toEqual(['note-g', 'plankalkul', 'edvac', 'conexao', 'www', 'linux']);
  });

  it('desempata pela ordem de cadastro e continua correta com verbetes novos', () => {
    const base = [ev('fortran', 1957, null, null, 6), ev('univac', 1957, null, null, 10)];
    const novo = ev('novo-1957', 1957, 4, null, 80);
    expect(emOrdemCronologica([novo, ...base]).map((e) => e.slug)).toEqual(['fortran', 'univac', 'novo-1957']);
    expect(emOrdemCronologica([ev('tlpp', 2019, null, null, 72), ...base]).at(-1)?.slug).toBe('tlpp');
  });

  it('nao altera a lista original', () => {
    const lista = [ev('b', 2000, null, null, 2), ev('a', 1990, null, null, 1)];
    emOrdemCronologica(lista);
    expect(lista[0].slug).toBe('b');
  });
});

describe('data exibida', () => {
  it('marca datas aproximadas e preserva intervalos', () => {
    expect(dataDoEvento({ dataExibicao: '1980', dataAproximada: true })).toBe('cerca de 1980');
    expect(dataDoEvento({ dataExibicao: '1942–1945', dataAproximada: false })).toBe('1942–1945');
    expect(dataDoEvento({ dataExibicao: 'Anos 1960' })).toBe('Anos 1960');
  });
});
