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
  selector: 'app-tecnologias',
  imports: [RouterLink, Carga],
  template: `
    <h1>Tecnologias</h1>
    <p class="lead">Linguagens, sistemas e plataformas que moldaram o software.</p>
    <h2 class="sr-only">Lista de tecnologias</h2>
    <app-carga [estado]="lista()">
      <ul class="grade">
        @for (t of lista().dados ?? []; track t.slug) {
          <li class="cartao">
            <p class="cartao-topo">
              <span class="data">{{ t.anoCriacao ?? 'Sem data' }}</span>
              <span class="categoria">{{ rotulo(t.categoria) }}</span>
            </p>
            <h3><a [routerLink]="['/tecnologia', t.slug]">{{ t.nome }}</a></h3>
            <div class="cartao-rodape">
              <span></span>
              <span class="seta" aria-hidden="true">→</span>
            </div>
          </li>
        }
      </ul>
    </app-carga>
  `,
})
export class TecnologiasPagina {
  private readonly api = inject(ApiService);
  private readonly interacoes = inject(InteracaoService);

  protected readonly lista = toSignal(comEstado(this.api.tecnologias()), { initialValue: ESTADO_VAZIO });
  protected readonly rotulo = rotuloCategoria;

  constructor() {
    this.interacoes.registrar('ABRIR_TELA', 'tecnologias');
  }
}

@Component({
  selector: 'app-tecnologia',
  imports: [RouterLink, Carga, EventoCard, FontesLista],
  template: `
    @let estado = tecnologia();
    <app-carga [estado]="estado">
      @if (estado.dados; as t) {
        <nav aria-label="Trilha de navegação" class="trilha">
          <a routerLink="/tecnologias">Tecnologias</a>
        </nav>
        <h1>{{ t.nome }}</h1>
        <ul class="etiquetas" aria-label="Classificação">
          <li class="etiqueta">{{ rotulo(t.categoria) }}</li>
          @if (t.anoCriacao) {
            <li class="etiqueta">{{ t.anoCriacao }}</li>
          }
        </ul>
        @for (par of paragrafos(t.descricao); track $index) {
          <p>{{ par }}</p>
        }
        @if (t.eventos.length > 0) {
          <section class="bloco" aria-labelledby="t-ev">
            <h2 id="t-ev">Verbetes relacionados</h2>
            <div class="grade">
              @for (e of t.eventos; track e.slug) {
                <app-evento-card [evento]="e" />
              }
            </div>
          </section>
        }
        <app-fontes-lista [fontes]="t.fontes" tela="tecnologia" />
      }
    </app-carga>
  `,
})
export class TecnologiaPagina {
  private readonly api = inject(ApiService);
  private readonly interacoes = inject(InteracaoService);
  private readonly titulo = inject(Title);

  readonly slug = input.required<string>();
  protected readonly rotulo = rotuloCategoria;
  protected readonly paragrafos = paragrafos;

  protected readonly tecnologia = toSignal(
    toObservable(this.slug).pipe(
      tap((s) => this.interacoes.registrar('ABRIR_TECNOLOGIA', 'tecnologia', 'TECNOLOGIA', s)),
      switchMap((s) => comEstado(this.api.tecnologia(s))),
      tap((e) => {
        if (e.dados) {
          this.titulo.setTitle(`${e.dados.nome} · Museu do Software`);
        }
      }),
    ),
    { initialValue: ESTADO_VAZIO },
  );
}
