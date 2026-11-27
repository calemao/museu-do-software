import { Component, inject, input } from '@angular/core';
import { toObservable, toSignal } from '@angular/core/rxjs-interop';
import { Title } from '@angular/platform-browser';
import { RouterLink } from '@angular/router';
import { switchMap, tap } from 'rxjs';
import { ApiService } from '../core/api.service';
import { ESTADO_VAZIO, comEstado } from '../core/estado';
import { InteracaoService } from '../core/interacao.service';
import { paragrafos, rotuloCategoria } from '../core/rotulos';
import { Carga } from '../shared/carga';
import { EventoCard } from '../shared/evento-card';
import { FontesLista } from '../shared/fontes-lista';

@Component({
  selector: 'app-evento',
  imports: [RouterLink, Carga, EventoCard, FontesLista],
  template: `
    @let estado = evento();
    <app-carga [estado]="estado">
      @if (estado.dados; as e) {
        <nav aria-label="Trilha de navegação" class="trilha">
          <a routerLink="/linha-do-tempo">Linha do tempo</a> /
          <a [routerLink]="['/periodo', e.periodoSlug]">Período</a>
        </nav>
        <article [attr.data-periodo]="e.periodoSlug">
          <p class="data">{{ e.dataExibicao }}</p>
          <h1>{{ e.titulo }}</h1>
          <ul class="etiquetas" aria-label="Classificação">
            <li class="etiqueta">{{ rotulo(e.categoria) }}</li>
            @if (e.brasil) {
              <li class="etiqueta brasil">Brasil</li>
            }
            @if (e.prioridade === 'RESERVA') {
              <li class="etiqueta suave">Complementar</li>
            }
          </ul>
          @if (e.resumo) {
            <p class="lead">{{ e.resumo }}</p>
          }
          @for (p of paragrafos(e.texto); track $index) {
            <p>{{ p }}</p>
          }
        </article>

        @if (e.personagens.length > 0) {
          <section class="bloco" aria-labelledby="t-pessoas">
            <h2 id="t-pessoas">Pessoas e organizações</h2>
            <ul class="chips">
              @for (p of e.personagens; track p.slug) {
                <li><a class="chip" [routerLink]="['/personagem', p.slug]">{{ p.nome }}</a></li>
              }
            </ul>
          </section>
        }

        @if (e.tecnologias.length > 0) {
          <section class="bloco" aria-labelledby="t-tec">
            <h2 id="t-tec">Tecnologias</h2>
            <ul class="chips">
              @for (t of e.tecnologias; track t.slug) {
                <li><a class="chip" [routerLink]="['/tecnologia', t.slug]">{{ t.nome }}</a></li>
              }
            </ul>
          </section>
        }

        @if (e.relacionados.length > 0) {
          <section class="bloco" aria-labelledby="t-rel">
            <h2 id="t-rel">Veja também</h2>
            <div class="grade">
              @for (r of e.relacionados; track r.slug) {
                <app-evento-card [evento]="r" />
              }
            </div>
          </section>
        }

        <app-fontes-lista [fontes]="e.fontes" tela="evento" />
      }
    </app-carga>
  `,
})
export class EventoPagina {
  private readonly api = inject(ApiService);
  private readonly interacoes = inject(InteracaoService);
  private readonly titulo = inject(Title);

  readonly slug = input.required<string>();
  protected readonly rotulo = rotuloCategoria;
  protected readonly paragrafos = paragrafos;

  protected readonly evento = toSignal(
    toObservable(this.slug).pipe(
      tap((s) => this.interacoes.registrar('ABRIR_EVENTO', 'evento', 'EVENTO', s)),
      switchMap((s) => comEstado(this.api.evento(s))),
      tap((e) => {
        if (e.dados) {
          this.titulo.setTitle(`${e.dados.titulo} · Museu do Software`);
        }
      }),
    ),
    { initialValue: ESTADO_VAZIO },
  );
}
