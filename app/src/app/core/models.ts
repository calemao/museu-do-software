/** Tipos que espelham os DTOs da API (api/.../dto/Dtos.java). */

export type Prioridade = 'NUCLEO' | 'RESERVA';
export type Precisao = 'DIA' | 'MES' | 'ANO';
export type TipoPersonagem = 'PESSOA' | 'ORGANIZACAO';

export type TipoEvento =
  | 'ABRIR_TELA'
  | 'ABRIR_PERIODO'
  | 'ABRIR_EVENTO'
  | 'ABRIR_PERSONAGEM'
  | 'ABRIR_TECNOLOGIA'
  | 'ABRIR_EXPOSICAO'
  | 'ABRIR_FONTE'
  | 'FILTRAR_EIXO'
  | 'FILTRAR_BRASIL'
  | 'BUSCAR';

export type AlvoTipo =
  | 'PERIODO'
  | 'EIXO'
  | 'EVENTO'
  | 'PERSONAGEM'
  | 'TECNOLOGIA'
  | 'EXPOSICAO'
  | 'BUSCA';

export interface Eixo {
  slug: string;
  nome: string;
  descricao: string | null;
}

export interface Periodo {
  slug: string;
  nome: string;
  anoInicio: number | null;
  anoFim: number | null;
  descricao: string | null;
  ordem: number;
}

export interface Fonte {
  titulo: string;
  autores: string | null;
  tipo: string | null;
  anoPublicacao: number | null;
  url: string | null;
  acessadoEm: string | null;
}

export interface EventoResumo {
  slug: string;
  titulo: string;
  resumo: string | null;
  dataExibicao: string;
  ano: number | null;
  /** Fim do intervalo ("1942–1945"); a posicao na linha do tempo usa sempre o inicio. */
  anoFim: number | null;
  precisao: Precisao;
  /** Data aproximada: exibida com "cerca de". */
  dataAproximada: boolean;
  /** Chave numerica da ordem cronologica do acervo (igual a do backend). */
  chaveCronologica: number;
  brasil: boolean;
  categoria: string;
  prioridade: Prioridade;
  periodoSlug: string;
  eixoSlug: string;
}

export interface Ref {
  slug: string;
  nome: string;
}

export interface EventoDetalhe extends EventoResumo {
  texto: string | null;
  mes: number | null;
  dia: number | null;
  /** Divergencias entre fontes ou ressalvas sobre a data. */
  notaData: string | null;
  fontes: Fonte[];
  personagens: Ref[];
  tecnologias: Ref[];
  relacionados: EventoResumo[];
  midias: Midia[];
  /** Vizinhos na ordem cronologica do acervo inteiro (atravessa os periodos). */
  anterior: EventoResumo | null;
  proximo: EventoResumo | null;
}

/** Imagem de um verbete. `provisoria`: material protegido, uso academico interno (trocar antes de publicar). */
export interface Midia {
  tipo: string;
  url: string;
  legenda: string | null;
  textoAlternativo: string | null;
  credito: string | null;
  licenca: string | null;
  fonteUrl: string | null;
  provisoria: boolean;
}

export interface PersonagemResumo {
  slug: string;
  nome: string;
  tipo: TipoPersonagem;
  anoNascimento: number | null;
  anoFalecimento: number | null;
  pais: string | null;
}

export interface PersonagemDetalhe extends PersonagemResumo {
  biografia: string | null;
  fontes: Fonte[];
  eventos: EventoResumo[];
}

export interface TecnologiaResumo {
  slug: string;
  nome: string;
  categoria: string;
  anoCriacao: number | null;
}

export interface TecnologiaDetalhe extends TecnologiaResumo {
  descricao: string | null;
  fontes: Fonte[];
  eventos: EventoResumo[];
}

export interface ExposicaoResumo {
  slug: string;
  titulo: string;
  descricao: string | null;
  ordem: number;
  /** Datas do evento mais antigo e do mais recente (a lista ja vem em ordem cronologica). */
  dataInicial: string | null;
  dataFinal: string | null;
  totalEventos: number;
}

export interface ExposicaoDetalhe extends ExposicaoResumo {
  eventos: EventoResumo[];
}

export interface Busca {
  termo: string;
  eventos: EventoResumo[];
  personagens: PersonagemResumo[];
  tecnologias: TecnologiaResumo[];
}

export interface Sessao {
  id: string;
  iniciadaEm: string;
}

export interface Estatisticas {
  totalSessoes: number;
  totalInteracoes: number;
  porTipoEvento: Record<string, number>;
  porTela: Record<string, number>;
}
