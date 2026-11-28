import { Routes } from '@angular/router';

const TITULO = 'Museu do Software';

export const routes: Routes = [
  {
    path: '',
    title: TITULO,
    loadComponent: () => import('./pages/home').then((m) => m.HomePagina),
  },
  {
    path: 'linha-do-tempo',
    title: `Linha do tempo · ${TITULO}`,
    loadComponent: () => import('./pages/linha-do-tempo').then((m) => m.LinhaDoTempoPagina),
  },
  {
    path: 'periodo/:slug',
    title: `Período · ${TITULO}`,
    loadComponent: () => import('./pages/periodo').then((m) => m.PeriodoPagina),
  },
  {
    path: 'evento/:slug',
    title: `Verbete · ${TITULO}`,
    loadComponent: () => import('./pages/evento').then((m) => m.EventoPagina),
  },
  {
    path: 'personagens',
    title: `Pessoas e organizações · ${TITULO}`,
    loadComponent: () => import('./pages/personagens').then((m) => m.PersonagensPagina),
  },
  {
    path: 'personagem/:slug',
    title: `Pessoa ou organização · ${TITULO}`,
    loadComponent: () => import('./pages/personagens').then((m) => m.PersonagemPagina),
  },
  {
    path: 'tecnologias',
    title: `Tecnologias · ${TITULO}`,
    loadComponent: () => import('./pages/tecnologias').then((m) => m.TecnologiasPagina),
  },
  {
    path: 'tecnologia/:slug',
    title: `Tecnologia · ${TITULO}`,
    loadComponent: () => import('./pages/tecnologias').then((m) => m.TecnologiaPagina),
  },
  {
    path: 'exposicoes',
    title: `Percursos guiados · ${TITULO}`,
    loadComponent: () => import('./pages/exposicoes').then((m) => m.ExposicoesPagina),
  },
  {
    path: 'exposicao/:slug',
    title: `Percurso · ${TITULO}`,
    loadComponent: () => import('./pages/exposicoes').then((m) => m.ExposicaoPagina),
  },
  {
    path: 'busca',
    title: `Busca · ${TITULO}`,
    loadComponent: () => import('./pages/busca').then((m) => m.BuscaPagina),
  },
  {
    path: 'referencias',
    title: `Referências · ${TITULO}`,
    loadComponent: () => import('./pages/fontes').then((m) => m.FontesPagina),
  },
  {
    path: 'uso',
    title: `Uso do museu · ${TITULO}`,
    loadComponent: () => import('./pages/estatisticas').then((m) => m.EstatisticasPagina),
  },
  {
    path: 'sobre',
    title: `Sobre · ${TITULO}`,
    loadComponent: () => import('./pages/sobre').then((m) => m.SobrePagina),
  },
  {
    path: '**',
    title: `Não encontrado · ${TITULO}`,
    loadComponent: () => import('./pages/nao-encontrado').then((m) => m.NaoEncontradoPagina),
  },
];
