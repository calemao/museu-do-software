import { Component, computed, inject, linkedSignal } from '@angular/core';
import { toSignal } from '@angular/core/rxjs-interop';
import { RouterLink } from '@angular/router';
import { ApiService } from '../core/api.service';
import { emOrdemCronologica } from '../core/rotulos';
import { ESTADO_VAZIO, comEstado } from '../core/estado';
import { BuscaGlobalService } from '../core/busca-global.service';
import { InteracaoService } from '../core/interacao.service';
import { Carga } from '../shared/carga';
import { Computador } from '../shared/computador';
import { EventoCard } from '../shared/evento-card';
import { LinhaPeriodos } from '../shared/linha-periodos';
import { PixelIcone } from '../shared/pixel-icone';
import { Revelar } from '../shared/revelar';

@Component({
  selector: 'app-home',
  imports: [RouterLink, Carga, Computador, EventoCard, LinhaPeriodos, PixelIcone, Revelar],
  styleUrl: './home.scss',
  template: `
    <section class="heroi" aria-labelledby="titulo-heroi">
      <div class="pixels" aria-hidden="true">
        @for (px of pixels; track px.nome) {
          <app-pixel-icone [nome]="px.nome" [class]="'px ' + px.pos" />
        }
      </div>

      <p class="rotulo">Arquivo vivo · Do cartão perfurado à IA</p>
      <h1 id="titulo-heroi">A história por trás de <em>cada linha de código.</em></h1>
      <p class="lead">
        Uma viagem por cinco períodos, com as pessoas, as linguagens e os sistemas que fizeram o software
        acontecer, e com destaque para o Brasil.
      </p>
      <div class="acoes">
        <a class="botao" routerLink="/linha-do-tempo">Explorar a linha do tempo</a>
        <a class="botao secundario" routerLink="/exposicoes">Ver percursos guiados</a>
      </div>

      <div class="palco">
        <app-computador class="heroi-arte" />
        <div class="pedestal" aria-hidden="true"></div>
      </div>

      @if (periodos().dados; as lista) {
        <nav class="regua" aria-label="Ir para um período">
          <ol>
            @for (p of lista; track p.slug) {
              <li [attr.data-periodo]="p.slug">
                <a [routerLink]="['/periodo', p.slug]">
                  <span class="ano">{{ p.anoInicio ?? 'antes de 1950' }}</span>
                  <span class="nome">{{ p.nome }}</span>
                </a>
              </li>
            }
          </ol>
        </nav>
      }
    </section>

    <div class="busca-faixa">
      <button type="button" class="busca-falsa" (click)="busca.abrir()" aria-haspopup="dialog">
        <svg viewBox="0 0 24 24" aria-hidden="true" focusable="false"><circle cx="11" cy="11" r="6.5" /><path d="m20 20-4.2-4.2" /></svg>
        <span>Buscar verbetes, pessoas, tecnologias…</span>
        <kbd aria-hidden="true">/</kbd>
      </button>
    </div>

    @if (numeros(); as n) {
      <dl class="acervo" aria-label="O acervo em números">
        @for (item of n; track item.rotulo) {
          <div>
            <dt>{{ item.rotulo }}</dt>
            <dd>{{ item.valor }}</dd>
          </div>
        }
      </dl>
    }

    <section class="bloco" appRevelar aria-labelledby="titulo-periodos">
      <p class="rotulo">Linha do tempo</p>
      <h2 id="titulo-periodos">Cinco períodos da história</h2>
      <app-carga [estado]="periodos()">
        @if (periodos().dados; as lista) {
          <app-linha-periodos [periodos]="lista" [contagem]="contagem()" [(selecionado)]="selecionado" />

          @for (p of [periodoAtual()]; track p?.slug) {
            @if (p) {
              <section class="painel" animate.enter="painel-entra" [attr.data-periodo]="p.slug"
                       aria-live="polite" [attr.aria-label]="'Destaques de ' + p.nome">
                <div class="painel-cabeca">
                  <div>
                    <h3>{{ p.nome }}</h3>
                    @if (p.descricao) {
                      <p class="lead">{{ p.descricao }}</p>
                    }
                  </div>
                  <a class="botao secundario" [routerLink]="['/periodo', p.slug]">
                    Abrir o período
                    <span aria-hidden="true">→</span>
                  </a>
                </div>
                <div class="grade">
                  @for (e of destaques(); track e.slug) {
                    <app-evento-card [evento]="e" />
                  } @empty {
                    <p class="msg">Ainda não há verbetes neste período.</p>
                  }
                </div>
              </section>
            }
          }
        }
      </app-carga>
    </section>

    <section class="bloco" appRevelar aria-labelledby="titulo-expo">
      <p class="rotulo">Exposições</p>
      <h2 id="titulo-expo">Percursos guiados</h2>
      <app-carga [estado]="exposicoes()">
        @if (exposicoes().dados; as lista) {
          <ul class="grade">
            @for (x of lista; track x.slug) {
              <li class="cartao destaque">
                <p class="cartao-topo">
                  <span class="data">Percurso {{ x.ordem }}</span>
                  <span class="categoria">Exposição</span>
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
        }
      </app-carga>
    </section>
  `,
})
export class HomePagina {
  private readonly api = inject(ApiService);
  private readonly interacoes = inject(InteracaoService);
  protected readonly busca = inject(BuscaGlobalService);

  protected readonly periodos = toSignal(comEstado(this.api.periodos()), { initialValue: ESTADO_VAZIO });
  protected readonly exposicoes = toSignal(comEstado(this.api.exposicoes()), { initialValue: ESTADO_VAZIO });
  private readonly eventos = toSignal(comEstado(this.api.eventos()), { initialValue: ESTADO_VAZIO });
  private readonly personagens = toSignal(comEstado(this.api.personagens()), { initialValue: ESTADO_VAZIO });
  private readonly tecnologias = toSignal(comEstado(this.api.tecnologias()), { initialValue: ESTADO_VAZIO });
  private readonly fontes = toSignal(comEstado(this.api.fontes()), { initialValue: ESTADO_VAZIO });

  /** Icones decorativos em volta do heroi (so em telas largas). */
  protected readonly pixels = [
    { nome: 'janela', pos: 'p1' },
    { nome: 'disquete', pos: 'p2' },
    { nome: 'ampulheta', pos: 'p3' },
    { nome: 'pasta', pos: 'p4' },
    { nome: 'cartao', pos: 'p5' },
    { nome: 'seta', pos: 'p6' },
  ];

  /** Periodo exibido no painel: comeca no primeiro. */
  protected readonly selecionado = linkedSignal(() => this.periodos().dados?.[0]?.slug ?? '');

  protected readonly periodoAtual = computed(() =>
    (this.periodos().dados ?? []).find((p) => p.slug === this.selecionado()),
  );

  protected readonly contagem = computed(() => {
    const total: Record<string, number> = {};
    for (const e of this.eventos().dados ?? []) {
      total[e.periodoSlug] = (total[e.periodoSlug] ?? 0) + 1;
    }
    return total;
  });

  /**
   * Ate 3 verbetes do periodo; os do Brasil entram primeiro na escolha, para dar visibilidade ao recorte
   * nacional, mas a exibicao segue a ordem cronologica.
   */
  protected readonly destaques = computed(() => {
    const doPeriodo = (this.eventos().dados ?? []).filter((e) => e.periodoSlug === this.selecionado());
    return emOrdemCronologica([...doPeriodo.filter((e) => e.brasil), ...doPeriodo.filter((e) => !e.brasil)].slice(0, 3));
  });

  /** Totais reais do acervo (so aparecem quando todas as listas carregaram). */
  protected readonly numeros = computed(() => {
    const dados = [this.eventos().dados, this.personagens().dados, this.tecnologias().dados, this.fontes().dados];
    if (dados.some((d) => !d)) {
      return null;
    }
    const [e, p, t, f] = dados as unknown[][];
    return [
      { rotulo: 'Verbetes', valor: e.length },
      { rotulo: 'Pessoas e organizações', valor: p.length },
      { rotulo: 'Tecnologias', valor: t.length },
      { rotulo: 'Fontes', valor: f.length },
    ];
  });

  constructor() {
    this.interacoes.registrar('ABRIR_TELA', 'home');
  }

}
