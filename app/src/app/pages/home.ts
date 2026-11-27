import { Component, computed, inject } from '@angular/core';
import { toSignal } from '@angular/core/rxjs-interop';
import { Router, RouterLink } from '@angular/router';
import { ApiService } from '../core/api.service';
import { ESTADO_VAZIO, comEstado } from '../core/estado';
import { InteracaoService } from '../core/interacao.service';
import { faixaDoPeriodo } from '../core/rotulos';
import { Carga } from '../shared/carga';

@Component({
  selector: 'app-home',
  imports: [RouterLink, Carga],
  template: `
    <section class="heroi" aria-labelledby="titulo-heroi">
      <h1 id="titulo-heroi">Museu do Software</h1>
      <p class="lead">
        Uma viagem pela história do software: das primeiras ideias de programação às linguagens, aos
        sistemas, à internet e à inteligência artificial, com destaque para o que aconteceu no Brasil.
      </p>
      <div class="acoes">
        <a class="botao" routerLink="/linha-do-tempo">Explorar a linha do tempo</a>
        <a class="botao secundario" routerLink="/exposicoes">Ver percursos guiados</a>
      </div>

      <form class="busca" role="search" (submit)="buscar($event, termo.value)">
        <label for="busca-home">Buscar no acervo</label>
        <div class="linha">
          <input #termo id="busca-home" name="q" type="search" minlength="2" autocomplete="off"
                 placeholder="Ex.: Unix, Ada Lovelace, Pix" />
          <button class="botao" type="submit">Buscar</button>
        </div>
      </form>
    </section>

    <section class="bloco" aria-labelledby="titulo-periodos">
      <h2 id="titulo-periodos">Cinco períodos da história</h2>
      <app-carga [estado]="periodos()">
        @if (periodos().dados; as lista) {
          <ol class="periodos">
            @for (p of lista; track p.slug) {
              <li class="cartao periodo" [attr.data-periodo]="p.slug">
                <p class="faixa">{{ faixa(p) }}</p>
                <h3><a [routerLink]="['/periodo', p.slug]">{{ p.nome }}</a></h3>
                @if (p.descricao) {
                  <p>{{ p.descricao }}</p>
                }
                @if (contagem()[p.slug]; as n) {
                  <p class="contagem">{{ n }} {{ n === 1 ? 'verbete' : 'verbetes' }}</p>
                }
              </li>
            }
          </ol>
        }
      </app-carga>
    </section>

    <section class="bloco" aria-labelledby="titulo-expo">
      <h2 id="titulo-expo">Percursos guiados</h2>
      <app-carga [estado]="exposicoes()">
        @if (exposicoes().dados; as lista) {
          <ul class="grade">
            @for (x of lista; track x.slug) {
              <li class="cartao">
                <h3><a [routerLink]="['/exposicao', x.slug]">{{ x.titulo }}</a></h3>
                @if (x.descricao) {
                  <p>{{ x.descricao }}</p>
                }
              </li>
            }
          </ul>
        }
      </app-carga>
    </section>
  `,
})
export class HomePagina {
  private readonly api = inject(ApiService);
  private readonly router = inject(Router);
  private readonly interacoes = inject(InteracaoService);

  protected readonly periodos = toSignal(comEstado(this.api.periodos()), { initialValue: ESTADO_VAZIO });
  protected readonly exposicoes = toSignal(comEstado(this.api.exposicoes()), { initialValue: ESTADO_VAZIO });
  private readonly eventos = toSignal(comEstado(this.api.eventos()), { initialValue: ESTADO_VAZIO });

  protected readonly contagem = computed(() => {
    const total: Record<string, number> = {};
    for (const e of this.eventos().dados ?? []) {
      total[e.periodoSlug] = (total[e.periodoSlug] ?? 0) + 1;
    }
    return total;
  });

  protected readonly faixa = faixaDoPeriodo;

  constructor() {
    this.interacoes.registrar('ABRIR_TELA', 'home');
  }

  protected buscar(evento: Event, termo: string): void {
    evento.preventDefault();
    const q = termo.trim();
    if (q.length >= 2) {
      void this.router.navigate(['/busca'], { queryParams: { q } });
    }
  }
}
