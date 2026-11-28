import { Component, computed, inject, input, signal } from '@angular/core';
import { toObservable, toSignal } from '@angular/core/rxjs-interop';
import { Title } from '@angular/platform-browser';
import { RouterLink } from '@angular/router';
import { catchError, of, switchMap, tap } from 'rxjs';
import { ApiService } from '../core/api.service';
import { ESTADO_VAZIO, comEstado } from '../core/estado';
import { InteracaoService } from '../core/interacao.service';
import { Periodo } from '../core/models';
import { dataDoEvento, faixaDoPeriodo, rotuloCategoria } from '../core/rotulos';
import { Carga } from '../shared/carga';
import { EventoCard } from '../shared/evento-card';
import { FontesLista } from '../shared/fontes-lista';
import { PeriodoIcone } from '../shared/periodo-icone';
import { analisar } from '../shared/texto-rico.parser';
import { TextoRico } from '../shared/texto-rico';
import { Visor } from '../shared/visor';

@Component({
  selector: 'app-evento',
  imports: [RouterLink, Carga, EventoCard, FontesLista, PeriodoIcone, TextoRico, Visor],
  styleUrl: './evento.scss',
  template: `
    @let estado = evento();
    <app-carga [estado]="estado">
      @if (estado.dados; as e) {
        <nav aria-label="Trilha de navegação" class="trilha">
          <a routerLink="/linha-do-tempo">Linha do tempo</a>
          <span aria-hidden="true"> / </span>
          <a [routerLink]="['/periodo', e.periodoSlug]">{{ periodo()?.nome ?? 'Período' }}</a>
        </nav>

        <header class="cabeca-periodo verbete-cabeca" [attr.data-periodo]="e.periodoSlug">
          <p class="faixa">{{ data(e) }}</p>
          <h1>{{ e.titulo }}</h1>
          @if (e.resumo) {
            <p class="lead">{{ e.resumo }}</p>
          }
          <ul class="etiquetas" aria-label="Classificação">
            <li class="etiqueta">{{ rotulo(e.categoria) }}</li>
            @if (e.brasil) {
              <li class="etiqueta brasil">Brasil</li>
            }
            @if (e.prioridade === 'RESERVA') {
              <li class="etiqueta suave">Complementar</li>
            }
          </ul>
          <app-periodo-icone class="icone-grande" [slug]="e.periodoSlug" />
        </header>

        @if (secoes().length > 1) {
          <!-- celular e tablet: o sumario fica no alto, recolhido; na tela larga ele esta na ficha lateral -->
          <details class="sumario-movel" #sumarioMovel>
            <summary>Nesta página <span>{{ secoes().length }} seções</span></summary>
            <ol>
              @for (s of secoes(); track s.id) {
                <li><a [href]="'#' + s.id" (click)="sumarioMovel.open = false; irPara($event, s.id)">{{ s.texto }}</a></li>
              }
            </ol>
          </details>
        }

        <div class="verbete-corpo" [attr.data-periodo]="e.periodoSlug">
          <article class="verbete-texto" aria-label="Texto do verbete">
            @if (e.texto) {
              <app-texto-rico [texto]="e.texto" [midias]="e.midias" (abrir)="visor.set($event)" />
            } @else {
              <p class="msg">
                Este verbete ainda apresenta apenas o resumo acima. Consulte as fontes abaixo para se aprofundar.
              </p>
            }

            @if (galeria().length > 0) {
              <section class="galeria" aria-labelledby="t-galeria">
                <h2 id="t-galeria">Galeria</h2>
                <ul>
                  @for (g of galeria(); track g.indice) {
                    <li>
                      <button type="button" (click)="visor.set(g.indice)"
                              [attr.aria-label]="'Ampliar: ' + (g.m.textoAlternativo ?? g.m.legenda ?? '')">
                        <img [src]="g.m.url" [alt]="g.m.textoAlternativo ?? ''" loading="lazy" decoding="async"
                             referrerpolicy="no-referrer" />
                      </button>
                    </li>
                  }
                </ul>
              </section>
            }
          </article>

          <aside class="ficha" aria-label="Ficha do verbete">
            @if (secoes().length > 1) {
              <nav class="sumario" aria-label="Nesta página">
                <p class="rotulo">Nesta página</p>
                <ol>
                  @for (s of secoes(); track s.id) {
                    <li><a [href]="'#' + s.id" (click)="irPara($event, s.id)">{{ s.texto }}</a></li>
                  }
                </ol>
              </nav>
            }
            <dl class="dados">
              <div>
                <dt>Data</dt>
                <dd>
                  {{ data(e) }}
                  @if (e.notaData) {
                    <small class="nota-data">{{ e.notaData }}</small>
                  }
                </dd>
              </div>
              <div>
                <dt>Período</dt>
                <dd>
                  <a [routerLink]="['/periodo', e.periodoSlug]">{{ periodo()?.nome ?? e.periodoSlug }}</a>
                  @if (periodo(); as p) {
                    <small>{{ faixa(p) }}</small>
                  }
                </dd>
              </div>
              <div>
                <dt>Categoria</dt>
                <dd>{{ rotulo(e.categoria) }}</dd>
              </div>
            </dl>
            @if (e.personagens.length > 0) {
              <p class="rotulo">Pessoas e organizações</p>
              <ul class="chips">
                @for (p of e.personagens; track p.slug) {
                  <li><a class="chip" [routerLink]="['/personagem', p.slug]">{{ p.nome }}</a></li>
                }
              </ul>
            }
            @if (e.tecnologias.length > 0) {
              <p class="rotulo">Tecnologias</p>
              <ul class="chips">
                @for (t of e.tecnologias; track t.slug) {
                  <li><a class="chip" [routerLink]="['/tecnologia', t.slug]">{{ t.nome }}</a></li>
                }
              </ul>
            }
          </aside>
        </div>

        @if (e.anterior || e.proximo) {
          <nav class="no-periodo" aria-label="Verbete anterior e seguinte na linha do tempo">
            @if (e.anterior; as a) {
              <a class="cartao vizinho" [routerLink]="['/evento', a.slug]" rel="prev" [attr.data-periodo]="a.periodoSlug">
                <span class="rotulo">← Anterior na linha do tempo</span>
                <span class="data">{{ data(a) }}</span>
                <span class="nome-vizinho">{{ a.titulo }}</span>
              </a>
            } @else {
              <span></span>
            }
            @if (e.proximo; as n) {
              <a class="cartao vizinho direita" [routerLink]="['/evento', n.slug]" rel="next" [attr.data-periodo]="n.periodoSlug">
                <span class="rotulo">Próximo na linha do tempo →</span>
                <span class="data">{{ data(n) }}</span>
                <span class="nome-vizinho">{{ n.titulo }}</span>
              </a>
            }
          </nav>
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

        @if (e.midias.length > 0) {
          <section class="creditos" aria-labelledby="t-creditos">
            <h2 id="t-creditos">Créditos das imagens</h2>
            <ol>
              @for (m of e.midias; track $index) {
                <li>
                  {{ m.legenda ?? m.textoAlternativo }} {{ m.credito }}@if (m.licenca) { · {{ m.licenca }} }
                  @if (m.fonteUrl) {
                    · <a [href]="m.fonteUrl" target="_blank" rel="noopener noreferrer">origem</a>
                  }
                  @if (m.provisoria) {
                    <strong class="aviso-provisorio"> (uso acadêmico provisório: substituir antes de publicar)</strong>
                  }
                </li>
              }
            </ol>
          </section>
        }

        <app-visor [midias]="e.midias" [(indice)]="visor" />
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
  protected readonly faixa = faixaDoPeriodo;
  protected readonly data = dataDoEvento;
  protected readonly visor = signal(-1);

  protected readonly evento = toSignal(
    toObservable(this.slug).pipe(
      tap((s) => this.interacoes.registrar('ABRIR_EVENTO', 'evento', 'EVENTO', s)),
      tap(() => this.visor.set(-1)),
      switchMap((s) => comEstado(this.api.evento(s))),
      tap((e) => {
        if (e.dados) {
          this.titulo.setTitle(`${e.dados.titulo} · Museu do Software`);
        }
      }),
    ),
    { initialValue: ESTADO_VAZIO },
  );

  private readonly periodos = toSignal(this.api.periodos().pipe(catchError(() => of([] as Periodo[]))), {
    initialValue: [] as Periodo[],
  });

  protected readonly periodo = computed(() =>
    this.periodos().find((p) => p.slug === this.evento().dados?.periodoSlug),
  );

  private readonly blocos = computed(() => analisar(this.evento().dados?.texto ?? null));

  protected readonly secoes = computed(() =>
    this.blocos().flatMap((b) => (b.tipo === 'titulo' ? [{ id: b.id, texto: b.texto }] : [])),
  );

  /** Imagens que nao foram posicionadas no texto aparecem na galeria. */
  protected readonly galeria = computed(() => {
    const usadas = new Set(
      this.blocos().flatMap((b) => (b.tipo === 'imagem' ? [b.indice] : b.tipo === 'comparar' ? [b.a, b.b] : [])),
    );
    return (this.evento().dados?.midias ?? []).map((m, indice) => ({ m, indice })).filter((g) => !usadas.has(g.indice));
  });

  /** Rolagem suave ate a secao sem trocar a rota (a pagina usa roteamento por caminho, nao por ancora). */
  protected irPara(e: Event, id: string): void {
    e.preventDefault();
    const alvo = document.getElementById(id);
    if (alvo) {
      const reduzido = matchMedia('(prefers-reduced-motion: reduce)').matches;
      alvo.scrollIntoView({ behavior: reduzido ? 'auto' : 'smooth', block: 'start' });
      alvo.setAttribute('tabindex', '-1');
      alvo.focus({ preventScroll: true });
    }
  }
}
