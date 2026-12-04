import { Component, inject, input } from '@angular/core';
import { toObservable, toSignal } from '@angular/core/rxjs-interop';
import { Title } from '@angular/platform-browser';
import { RouterLink } from '@angular/router';
import { switchMap, tap } from 'rxjs';
import { ApiService } from '../core/api.service';
import { ESTADO_VAZIO, comEstado } from '../core/estado';
import { InteracaoService } from '../core/interacao.service';
import { Carga } from '../shared/carga';
import { EventoCard } from '../shared/evento-card';

@Component({
  selector: 'app-exposicoes',
  imports: [RouterLink, Carga],
  template: `
    <h1>Percursos guiados</h1>
    <p class="lead">Roteiros temáticos que ligam verbetes numa sequência de leitura, em ordem cronológica.</p>
    <h2 class="sr-only">Lista de percursos</h2>
    <app-carga [estado]="lista()">
      <ul class="grade">
        @for (x of lista().dados ?? []; track x.slug) {
          <li class="cartao destaque">
                <p class="cartao-topo">
                  <span class="data">{{ x.dataInicial }}{{ x.dataFinal && x.dataFinal !== x.dataInicial ? ' → ' + x.dataFinal : '' }}</span>
                  <span class="categoria">{{ x.totalEventos }} verbetes</span>
                </p>
                <h3><a [routerLink]="['/exposicao', x.slug]">{{ x.titulo }}</a></h3>
                @if (x.descricao) {
                  <p class="resumo">{{ x.descricao }}</p>
                }
                <div class="cartao-rodape">
                  <span class="resumo">Começar o percurso</span>
                  <span class="seta" aria-hidden="true">→</span>
                </div>
              </li>
        }
      </ul>
    </app-carga>
  `,
})
export class ExposicoesPagina {
  private readonly api = inject(ApiService);
  private readonly interacoes = inject(InteracaoService);

  protected readonly lista = toSignal(comEstado(this.api.exposicoes()), { initialValue: ESTADO_VAZIO });

  constructor() {
    this.interacoes.registrar('ABRIR_TELA', 'exposicoes');
  }
}

@Component({
  selector: 'app-exposicao',
  imports: [RouterLink, Carga, EventoCard],
  template: `
    @let estado = exposicao();
    <app-carga [estado]="estado">
      @if (estado.dados; as x) {
        <nav aria-label="Trilha de navegação" class="trilha">
          <a routerLink="/exposicoes">Percursos guiados</a>
        </nav>
        <h1>{{ x.titulo }}</h1>
        @if (x.descricao) {
          <p class="lead">{{ x.descricao }}</p>
        }
        <ol class="passos">
          @for (e of x.eventos; track e.slug) {
            <li><app-evento-card [evento]="e" /></li>
          }
        </ol>
      }
    </app-carga>
  `,
})
export class ExposicaoPagina {
  private readonly api = inject(ApiService);
  private readonly interacoes = inject(InteracaoService);
  private readonly titulo = inject(Title);

  readonly slug = input.required<string>();

  protected readonly exposicao = toSignal(
    toObservable(this.slug).pipe(
      tap((s) => this.interacoes.registrar('ABRIR_EXPOSICAO', 'exposicao', 'EXPOSICAO', s)),
      switchMap((s) => comEstado(this.api.exposicao(s))),
      tap((e) => {
        if (e.dados) {
          this.titulo.setTitle(`${e.dados.titulo} · Museu do Software`);
        }
      }),
    ),
    { initialValue: ESTADO_VAZIO },
  );
}
