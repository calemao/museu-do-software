import { Component, computed, inject, input } from '@angular/core';
import { toObservable, toSignal } from '@angular/core/rxjs-interop';
import { Title } from '@angular/platform-browser';
import { RouterLink } from '@angular/router';
import { switchMap, tap } from 'rxjs';
import { ApiService } from '../core/api.service';
import { ESTADO_VAZIO, comEstado } from '../core/estado';
import { InteracaoService } from '../core/interacao.service';
import { paragrafos, vida } from '../core/rotulos';
import { Carga } from '../shared/carga';
import { EventoCard } from '../shared/evento-card';
import { FontesLista } from '../shared/fontes-lista';

@Component({
  selector: 'app-personagens',
  imports: [RouterLink, Carga],
  template: `
    <h1>Pessoas e organizações</h1>
    <p class="lead">Quem fez a história do software acontecer, no mundo e no Brasil.</p>
    <app-carga [estado]="lista()">
      @for (grupo of grupos(); track grupo.titulo) {
        <section class="bloco" [attr.aria-labelledby]="grupo.id">
          <h2 [id]="grupo.id">{{ grupo.titulo }}</h2>
          <ul class="grade">
            @for (p of grupo.itens; track p.slug) {
              <li class="cartao">
                <p class="cartao-topo">
                  <span class="data">{{ vida(p) }}</span>
                  <span class="categoria">{{ p.tipo === 'ORGANIZACAO' ? 'Organização' : 'Pessoa' }}</span>
                </p>
                <h3><a [routerLink]="['/personagem', p.slug]">{{ p.nome }}</a></h3>
                <div class="cartao-rodape">
                  <span class="resumo">{{ p.pais ?? '' }}</span>
                  <span class="seta" aria-hidden="true">→</span>
                </div>
              </li>
            }
          </ul>
        </section>
      }
    </app-carga>
  `,
})
export class PersonagensPagina {
  private readonly api = inject(ApiService);
  private readonly interacoes = inject(InteracaoService);

  protected readonly lista = toSignal(comEstado(this.api.personagens()), { initialValue: ESTADO_VAZIO });
  protected readonly vida = vida;

  protected readonly grupos = computed(() => {
    const todos = this.lista().dados ?? [];
    return [
      { id: 'g-pessoas', titulo: 'Pessoas', itens: todos.filter((p) => p.tipo === 'PESSOA') },
      { id: 'g-orgs', titulo: 'Organizações', itens: todos.filter((p) => p.tipo === 'ORGANIZACAO') },
    ].filter((g) => g.itens.length > 0);
  });

  constructor() {
    this.interacoes.registrar('ABRIR_TELA', 'personagens');
  }
}

@Component({
  selector: 'app-personagem',
  imports: [RouterLink, Carga, EventoCard, FontesLista],
  template: `
    @let estado = personagem();
    <app-carga [estado]="estado">
      @if (estado.dados; as p) {
        <nav aria-label="Trilha de navegação" class="trilha">
          <a routerLink="/personagens">Pessoas e organizações</a>
        </nav>
        <h1>{{ p.nome }}</h1>
        <ul class="etiquetas" aria-label="Classificação">
          <li class="etiqueta">{{ p.tipo === 'ORGANIZACAO' ? 'Organização' : 'Pessoa' }}</li>
          @if (p.pais) {
            <li class="etiqueta">{{ p.pais }}</li>
          }
        </ul>
        <p class="faixa">{{ vida(p) }}</p>
        @for (par of paragrafos(p.biografia); track $index) {
          <p>{{ par }}</p>
        }
        @if (p.eventos.length > 0) {
          <section class="bloco" aria-labelledby="t-ev">
            <h2 id="t-ev">Verbetes relacionados</h2>
            <div class="grade">
              @for (e of p.eventos; track e.slug) {
                <app-evento-card [evento]="e" />
              }
            </div>
          </section>
        }
        <app-fontes-lista [fontes]="p.fontes" tela="personagem" />
      }
    </app-carga>
  `,
})
export class PersonagemPagina {
  private readonly api = inject(ApiService);
  private readonly interacoes = inject(InteracaoService);
  private readonly titulo = inject(Title);

  readonly slug = input.required<string>();
  protected readonly vida = vida;
  protected readonly paragrafos = paragrafos;

  protected readonly personagem = toSignal(
    toObservable(this.slug).pipe(
      tap((s) => this.interacoes.registrar('ABRIR_PERSONAGEM', 'personagem', 'PERSONAGEM', s)),
      switchMap((s) => comEstado(this.api.personagem(s))),
      tap((e) => {
        if (e.dados) {
          this.titulo.setTitle(`${e.dados.nome} · Museu do Software`);
        }
      }),
    ),
    { initialValue: ESTADO_VAZIO },
  );
}
