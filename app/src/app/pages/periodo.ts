import { Component, computed, inject, input } from '@angular/core';
import { toObservable, toSignal } from '@angular/core/rxjs-interop';
import { Title } from '@angular/platform-browser';
import { RouterLink } from '@angular/router';
import { combineLatest, switchMap, tap } from 'rxjs';
import { ApiService } from '../core/api.service';
import { ESTADO_VAZIO, comEstado } from '../core/estado';
import { InteracaoService } from '../core/interacao.service';
import { faixaDoPeriodo } from '../core/rotulos';
import { Carga } from '../shared/carga';
import { EventoCard } from '../shared/evento-card';
import { PeriodoIcone } from '../shared/periodo-icone';

@Component({
  selector: 'app-periodo',
  imports: [RouterLink, Carga, EventoCard, PeriodoIcone],
  template: `
    <nav aria-label="Trilha de navegação" class="trilha">
      <a routerLink="/linha-do-tempo">Linha do tempo</a>
    </nav>
    @let p = periodo();
    <app-carga [estado]="dados()">
      @if (p) {
        <header class="cabeca-periodo" [attr.data-periodo]="p.slug">
          <p class="faixa">{{ faixa(p) }}</p>
          <h1>{{ p.nome }}</h1>
          @if (p.descricao) {
            <p class="lead">{{ p.descricao }}</p>
          }
          <app-periodo-icone class="icone-grande" [slug]="p.slug" />
        </header>
      }
      @if (dados().dados; as d) {
        <h2>Verbetes do período</h2>
        <div class="grade">
          @for (e of d.eventos; track e.slug) {
            <app-evento-card [evento]="e" />
          } @empty {
            <p class="msg">Ainda não há verbetes neste período.</p>
          }
        </div>
        <nav class="vizinhos" aria-label="Outros períodos">
          @if (anterior(); as a) {
            <a [routerLink]="['/periodo', a.slug]" rel="prev">← {{ a.nome }}</a>
          }
          @if (proximo(); as n) {
            <a [routerLink]="['/periodo', n.slug]" rel="next">{{ n.nome }} →</a>
          }
        </nav>
      }
    </app-carga>
  `,
})
export class PeriodoPagina {
  private readonly api = inject(ApiService);
  private readonly interacoes = inject(InteracaoService);
  private readonly titulo = inject(Title);

  readonly slug = input.required<string>();
  protected readonly faixa = faixaDoPeriodo;

  protected readonly dados = toSignal(
    toObservable(this.slug).pipe(
      tap((s) => this.interacoes.registrar('ABRIR_PERIODO', 'periodo', 'PERIODO', s)),
      switchMap((s) =>
        comEstado(combineLatest({ periodos: this.api.periodos(), eventos: this.api.eventosDoPeriodo(s) })),
      ),
      tap((e) => {
        const atual = e.dados?.periodos.find((p) => p.slug === this.slug());
        if (atual) {
          this.titulo.setTitle(`${atual.nome} · Museu do Software`);
        }
      }),
    ),
    { initialValue: ESTADO_VAZIO },
  );

  protected readonly periodo = computed(
    () => this.dados().dados?.periodos.find((p) => p.slug === this.slug()) ?? null,
  );

  private readonly indice = computed(
    () => this.dados().dados?.periodos.findIndex((p) => p.slug === this.slug()) ?? -1,
  );
  protected readonly anterior = computed(() => this.dados().dados?.periodos[this.indice() - 1] ?? null);
  protected readonly proximo = computed(() => this.dados().dados?.periodos[this.indice() + 1] ?? null);
}
