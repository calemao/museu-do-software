import { Component, computed, inject, input, linkedSignal, signal } from '@angular/core';
import { toSignal } from '@angular/core/rxjs-interop';
import { RouterLink } from '@angular/router';
import { ApiService } from '../core/api.service';
import { ESTADO_VAZIO, comEstado } from '../core/estado';
import { InteracaoService } from '../core/interacao.service';
import { faixaDoPeriodo } from '../core/rotulos';
import { Carga } from '../shared/carga';
import { EventoCard } from '../shared/evento-card';
import { LinhaPeriodos } from '../shared/linha-periodos';
import { Revelar } from '../shared/revelar';

@Component({
  selector: 'app-linha-do-tempo',
  imports: [RouterLink, Carga, EventoCard, LinhaPeriodos, Revelar],
  template: `
    <p class="rotulo">Acervo completo</p>
    <h1>Linha do tempo</h1>
    <p class="lead">Todos os verbetes, em ordem cronológica, divididos pelos cinco períodos. Escolha uma época para vê-la de perto.</p>

    @if (periodos().dados; as lista) {
      <app-linha-periodos [periodos]="lista" [contagem]="contagem()" alternavel [(selecionado)]="periodo" />
    }

    <section class="filtros" aria-label="Filtros">
      <fieldset>
        <legend>Eixo</legend>
        <div class="chips">
          <button type="button" class="chip" [attr.aria-pressed]="eixo() === ''" (click)="escolherEixo('')">
            Todos
          </button>
          @for (x of eixos().dados ?? []; track x.slug) {
            <button type="button" class="chip" [attr.aria-pressed]="eixo() === x.slug"
                    (click)="escolherEixo(x.slug)">
              {{ x.nome }}
            </button>
          }
        </div>
      </fieldset>
      <label class="opcao">
        <input type="checkbox" [checked]="soBrasil()" (change)="alternarBrasil()" />
        Mostrar só o que aconteceu no Brasil
      </label>
    </section>

    <app-carga [estado]="eventos()">
      <p class="msg" role="status" aria-live="polite">
        {{ totalExibido() }} {{ totalExibido() === 1 ? 'verbete' : 'verbetes' }}
      </p>
      @for (g of grupos(); track g.periodo.slug) {
        <section class="grupo" appRevelar [attr.data-periodo]="g.periodo.slug" [attr.aria-labelledby]="'p-' + g.periodo.slug">
          <header>
            <h2 [id]="'p-' + g.periodo.slug">
              <a [routerLink]="['/periodo', g.periodo.slug]">{{ g.periodo.nome }}</a>
              <small>{{ faixa(g.periodo) }}</small>
            </h2>
          </header>
          <div class="grade">
            @for (e of g.eventos; track e.slug) {
              <app-evento-card [evento]="e" />
            }
          </div>
        </section>
      } @empty {
        <p class="msg">Nenhum verbete com esses filtros.</p>
      }
    </app-carga>
  `,
})
export class LinhaDoTempoPagina {
  private readonly api = inject(ApiService);
  private readonly interacoes = inject(InteracaoService);

  protected readonly eventos = toSignal(comEstado(this.api.eventos()), { initialValue: ESTADO_VAZIO });
  protected readonly eixos = toSignal(comEstado(this.api.eixos()), { initialValue: ESTADO_VAZIO });
  private readonly periodos = toSignal(comEstado(this.api.periodos()), { initialValue: ESTADO_VAZIO });

  /** `?brasil=1` (link "Brasil" do menu) abre a pagina ja filtrada. */
  readonly brasil = input<string>();

  protected readonly eixo = signal('');
  protected readonly soBrasil = linkedSignal(() => this.brasil() === '1');
  protected readonly periodo = signal('');

  protected readonly contagem = computed(() => {
    const total: Record<string, number> = {};
    for (const e of this.filtrados()) {
      total[e.periodoSlug] = (total[e.periodoSlug] ?? 0) + 1;
    }
    return total;
  });
  protected readonly faixa = faixaDoPeriodo;

  protected readonly filtrados = computed(() =>
    (this.eventos().dados ?? []).filter(
      (e) => (this.eixo() === '' || e.eixoSlug === this.eixo()) && (!this.soBrasil() || e.brasil),
    ),
  );

  protected readonly totalExibido = computed(() => this.grupos().reduce((n, g) => n + g.eventos.length, 0));

  protected readonly grupos = computed(() => {
    const eventos = this.filtrados();
    return (this.periodos().dados ?? [])
      .map((periodo) => ({ periodo, eventos: eventos.filter((e) => e.periodoSlug === periodo.slug) }))
      .filter((g) => g.eventos.length > 0 && (this.periodo() === '' || g.periodo.slug === this.periodo()));
  });

  constructor() {
    this.interacoes.registrar('ABRIR_TELA', 'linha-do-tempo');
  }

  protected escolherEixo(slug: string): void {
    this.eixo.set(slug);
    this.interacoes.registrar('FILTRAR_EIXO', 'linha-do-tempo', 'EIXO', slug || 'todos');
  }

  protected alternarBrasil(): void {
    this.soBrasil.update((v) => !v);
    this.interacoes.registrar('FILTRAR_BRASIL', 'linha-do-tempo', undefined, String(this.soBrasil()));
  }
}
