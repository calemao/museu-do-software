import { HttpClient, HttpParams } from '@angular/common/http';
import { Injectable, inject } from '@angular/core';
import { Observable } from 'rxjs';
import {
  Busca,
  Eixo,
  Estatisticas,
  EventoDetalhe,
  EventoResumo,
  ExposicaoDetalhe,
  ExposicaoResumo,
  Fonte,
  PersonagemDetalhe,
  PersonagemResumo,
  Periodo,
  TecnologiaDetalhe,
  TecnologiaResumo,
} from './models';

/** Acesso de leitura ao catalogo do museu. As chamadas passam pelo proxy /api. */
@Injectable({ providedIn: 'root' })
export class ApiService {
  private readonly http = inject(HttpClient);
  private readonly base = '/api';

  eixos(): Observable<Eixo[]> {
    return this.http.get<Eixo[]>(`${this.base}/eixos`);
  }

  periodos(): Observable<Periodo[]> {
    return this.http.get<Periodo[]>(`${this.base}/periodos`);
  }

  eventos(): Observable<EventoResumo[]> {
    return this.http.get<EventoResumo[]>(`${this.base}/eventos`);
  }

  eventosDoPeriodo(slug: string): Observable<EventoResumo[]> {
    return this.http.get<EventoResumo[]>(`${this.base}/periodos/${slug}/eventos`);
  }

  evento(slug: string): Observable<EventoDetalhe> {
    return this.http.get<EventoDetalhe>(`${this.base}/eventos/${slug}`);
  }

  personagens(): Observable<PersonagemResumo[]> {
    return this.http.get<PersonagemResumo[]>(`${this.base}/personagens`);
  }

  personagem(slug: string): Observable<PersonagemDetalhe> {
    return this.http.get<PersonagemDetalhe>(`${this.base}/personagens/${slug}`);
  }

  tecnologias(): Observable<TecnologiaResumo[]> {
    return this.http.get<TecnologiaResumo[]>(`${this.base}/tecnologias`);
  }

  tecnologia(slug: string): Observable<TecnologiaDetalhe> {
    return this.http.get<TecnologiaDetalhe>(`${this.base}/tecnologias/${slug}`);
  }

  exposicoes(): Observable<ExposicaoResumo[]> {
    return this.http.get<ExposicaoResumo[]>(`${this.base}/exposicoes`);
  }

  exposicao(slug: string): Observable<ExposicaoDetalhe> {
    return this.http.get<ExposicaoDetalhe>(`${this.base}/exposicoes/${slug}`);
  }

  fontes(): Observable<Fonte[]> {
    return this.http.get<Fonte[]>(`${this.base}/fontes`);
  }

  /** `ordem`: 'relevancia' (padrao: titulo/resumo antes do texto) ou 'cronologica'. */
  busca(q: string, ordem: 'relevancia' | 'cronologica' = 'relevancia'): Observable<Busca> {
    return this.http.get<Busca>(`${this.base}/busca`, { params: new HttpParams().set('q', q).set('ordem', ordem) });
  }

  estatisticas(): Observable<Estatisticas> {
    return this.http.get<Estatisticas>(`${this.base}/estatisticas`);
  }
}
