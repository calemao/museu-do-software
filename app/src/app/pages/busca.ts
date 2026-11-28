import { Component, computed, inject, input } from '@angular/core';
import { toObservable, toSignal } from '@angular/core/rxjs-interop';
import { Router, RouterLink } from '@angular/router';
import { of, switchMap, tap } from 'rxjs';
import { ApiService } from '../core/api.service';
import { ESTADO_VAZIO, Estado, comEstado } from '../core/estado';
import { InteracaoService } from '../core/interacao.service';
import { Busca } from '../core/models';
import { rotuloCategoria, vida } from '../core/rotulos';
import { Carga } from '../shared/carga';
import { EventoCard } from '../shared/evento-card';

@Component({
  selector: 'app-busca',
  imports: [RouterLink, Carga, EventoCard],
  template: `
    <h1>Busca</h1>
    <form class="busca" role="search" (submit)="buscar($event, campo.value)">
      <label for="campo-busca">Termo (mínimo 2 letras)</label>
      <div class="linha">
        <input #campo id="campo-busca" name="q" type="search" minlength="2" autocomplete="off"
               [value]="q() ?? ''" />
        <button class="botao" type="submit">Buscar</button>
      </div>
    </form>

    @if (curto()) {
      <p class="msg erro" role="alert">Digite pelo menos 2 letras.</p>
    }

    @let estado = resultado();
    @if (q() && !curto()) {
      <app-carga [estado]="estado">
        @if (estado.dados; as r) {
          @if (r.eventos.length + r.personagens.length + r.tecnologias.length === 0) {
            <p class="msg" role="status">Nada encontrado para “{{ r.termo }}”.</p>
          } @else {
            <p class="msg" role="status">Resultados para “{{ r.termo }}”.</p>
          }
          @if (r.eventos.length > 0) {
            <section class="bloco" aria-labelledby="r-ev">
              <div class="bloco-cabeca">
                <h2 id="r-ev">Verbetes</h2>
                <div class="alternar" role="group" aria-label="Ordem dos verbetes">
                  <button type="button" class="botao-alternar" [attr.aria-pressed]="!cronologica()"
                          (click)="ordenar('relevancia')">Relevância</button>
                  <button type="button" class="botao-alternar" [attr.aria-pressed]="cronologica()"
                          (click)="ordenar('cronologica')">Cronológica</button>
                </div>
              </div>
              <div class="grade">
                @for (e of r.eventos; track e.slug) {
                  <app-evento-card [evento]="e" />
                }
              </div>
            </section>
          }
          @if (r.personagens.length > 0) {
            <section class="bloco" aria-labelledby="r-pe">
              <h2 id="r-pe">Pessoas e organizações</h2>
              <ul class="grade">
                @for (p of r.personagens; track p.slug) {
                  <li class="cartao">
                    <p class="cartao-topo">
                      <span class="data">{{ vida(p) }}</span>
                      <span class="categoria">{{ p.tipo === 'ORGANIZACAO' ? 'Organização' : 'Pessoa' }}</span>
                    </p>
                    <h3><a [routerLink]="['/personagem', p.slug]">{{ p.nome }}</a></h3>
                  </li>
                }
              </ul>
            </section>
          }
          @if (r.tecnologias.length > 0) {
            <section class="bloco" aria-labelledby="r-te">
              <h2 id="r-te">Tecnologias</h2>
              <ul class="grade">
                @for (t of r.tecnologias; track t.slug) {
                  <li class="cartao">
                    <p class="cartao-topo">
                      <span class="data">{{ t.anoCriacao ?? 'Sem data' }}</span>
                      <span class="categoria">{{ rotulo(t.categoria) }}</span>
                    </p>
                    <h3><a [routerLink]="['/tecnologia', t.slug]">{{ t.nome }}</a></h3>
                  </li>
                }
              </ul>
            </section>
          }
        }
      </app-carga>
    }
  `,
})
export class BuscaPagina {
  private readonly api = inject(ApiService);
  private readonly router = inject(Router);
  private readonly interacoes = inject(InteracaoService);

  /** Vem da query string ?q= (ligada pelo roteador). */
  readonly q = input<string | undefined>();
  /** ?ordem=cronologica ordena os verbetes do mais antigo ao mais recente; o padrao e a relevancia. */
  readonly ordem = input<string | undefined>();
  protected readonly cronologica = computed(() => this.ordem() === 'cronologica');
  protected readonly vida = vida;
  protected readonly rotulo = rotuloCategoria;

  protected curto(): boolean {
    const termo = this.q();
    return termo !== undefined && termo.trim().length < 2;
  }

  protected readonly resultado = toSignal(
    toObservable(computed(() => ({ termo: this.q(), ordem: this.cronologica() }))).pipe(
      switchMap(({ termo, ordem }) => {
        const limpo = (termo ?? '').trim();
        if (limpo.length < 2) {
          return of<Estado<Busca>>({ carregando: false, erro: null, dados: null });
        }
        return comEstado(this.api.busca(limpo, ordem ? 'cronologica' : 'relevancia')).pipe(
          tap((e) => {
            if (!e.carregando) {
              this.interacoes.registrar('BUSCAR', 'busca', 'BUSCA', limpo);
            }
          }),
        );
      }),
    ),
    { initialValue: ESTADO_VAZIO as Estado<Busca> },
  );

  protected buscar(evento: Event, termo: string): void {
    evento.preventDefault();
    const ordem = this.cronologica() ? 'cronologica' : null;
    void this.router.navigate(['/busca'], { queryParams: { q: termo.trim(), ordem } });
  }

  protected ordenar(ordem: 'relevancia' | 'cronologica'): void {
    void this.router.navigate(['/busca'], {
      queryParams: { ordem: ordem === 'cronologica' ? 'cronologica' : null },
      queryParamsHandling: 'merge',
    });
  }
}
