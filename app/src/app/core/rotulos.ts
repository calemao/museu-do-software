import { Periodo, PersonagemResumo } from './models';

const CATEGORIAS: Record<string, string> = {
  TEORIA: 'Teoria',
  LINGUAGEM: 'Linguagem',
  FERRAMENTA: 'Ferramenta',
  SISTEMA_OPERACIONAL: 'Sistema operacional',
  PLATAFORMA: 'Plataforma',
  SISTEMA: 'Sistema',
  PRODUTO: 'Produto',
  LEGISLACAO: 'Legislação',
  INSTITUICAO: 'Instituição',
  HARDWARE: 'Contexto (hardware)',
};

export function rotuloCategoria(categoria: string): string {
  return CATEGORIAS[categoria] ?? categoria;
}

export function faixaDoPeriodo(p: Pick<Periodo, 'anoInicio' | 'anoFim'>): string {
  if (p.anoInicio === null && p.anoFim !== null) {
    return `até ${p.anoFim}`;
  }
  if (p.anoFim === null && p.anoInicio !== null) {
    return `de ${p.anoInicio} até hoje`;
  }
  return `${p.anoInicio} a ${p.anoFim}`;
}

/** Datas ainda nao verificadas em fonte ficam em branco em vez de inventadas. */
export function vida(p: Pick<PersonagemResumo, 'tipo' | 'anoNascimento' | 'anoFalecimento'>): string {
  const inicio = p.tipo === 'ORGANIZACAO' ? 'Fundação' : 'Nascimento';
  if (p.anoNascimento === null && p.anoFalecimento === null) {
    return 'Datas ainda não verificadas em fonte';
  }
  if (p.tipo === 'ORGANIZACAO') {
    return `${inicio}: ${p.anoNascimento ?? 'não verificada'}`;
  }
  const fim = p.anoFalecimento === null ? 'vivo' : String(p.anoFalecimento);
  return `${p.anoNascimento ?? '?'} – ${fim}`;
}

export function paragrafos(texto: string | null): string[] {
  return (texto ?? '')
    .split(/\n+/)
    .map((p) => p.trim())
    .filter((p) => p.length > 0);
}
