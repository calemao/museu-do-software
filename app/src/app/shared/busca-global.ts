import {
  Component,
  ElementRef,
  computed,
  effect,
  inject,
  signal,
  untracked,
  viewChild,
} from '@angular/core';
import { toObservable, toSignal } from '@angular/core/rxjs-interop';
import { Router } from '@angular/router';
import { catchError, debounceTime, distinctUntilChanged, map, of, startWith, switchMap } from 'rxjs';
import { ApiService } from '../core/api.service';
import { BuscaGlobalService } from '../core/busca-global.service';
import { InteracaoService } from '../core/interacao.service';
import { Busca, ExposicaoResumo, Periodo } from '../core/models';
import { faixaDoPeriodo, dataDoEvento, rotuloCategoria } from '../core/rotulos';
import { normalizar, partes } from './destaque-termo';

interface Item {
  id: string;
  grupo: string;
  titulo: string;
  meta: string;
  link: string[];
  periodo?: string;
}

type Resultado =
  | { estado: 'vazio' }
  | { estado: 'carregando' }
  | { estado: 'erro' }
  | { estado: 'ok'; busca: Busca };

const MAX_POR_GRUPO = 5;

/**
 * Painel de busca do acervo (padrao "combobox" com lista de opcoes).
 * Usa <dialog> nativo: foco preso no painel, Esc fecha e o foco volta ao botao que abriu.
 */
@Component({
  selector: 'app-busca-global',
  styleUrl: './busca-global.scss',
  template: `
    <dialog #dialogo class="painel-busca" aria-label="Buscar no acervo"
            (close)="aoFechar()" (click)="cliqueFora($event)">
      <div class="caixa">
        <div class="campo">
          <svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="11" cy="11" r="6.5" /><path d="m20 20-4.2-4.2" /></svg>
          <input #campo type="search" role="combobox" aria-autocomplete="list" aria-controls="busca-opcoes"
                 [attr.aria-expanded]="itens().length > 0"
                 [attr.aria-activedescendant]="ativo() >= 0 ? itens()[ativo()]?.id : null"
                 placeholder="Verbetes, pessoas, tecnologias, percursos…" autocomplete="off" spellcheck="false"
                 [value]="termo()" (input)="digitar(campo.value)" (keydown)="teclas($event)" />
          @if (resultado().estado === 'carregando') {
            <span class="girando" aria-hidden="true"></span>
          }
          <button type="button" class="fechar" (click)="fechar()">
            <span class="sr-only">Fechar busca</span>
            <kbd aria-hidden="true">Esc</kbd>
          </button>
        </div>

        <p class="sr-only" role="status" aria-live="polite">{{ anuncio() }}</p>

        <div class="corpo">
          @if (termo().trim().length < 2) {
            <p class="titulo-grupo">Explorar</p>
            <ul class="atalhos">
              @for (p of periodos(); track p.slug) {
                <li [attr.data-periodo]="p.slug">
                  <button type="button" (click)="ir(['/periodo', p.slug])">
                    <span class="ponto"></span>{{ p.nome }}<small>{{ faixa(p) }}</small>
                  </button>
                </li>
              }
            </ul>
            <p class="dica">Digite ao menos 2 letras para buscar em todo o acervo.</p>
          } @else if (resultado().estado === 'erro') {
            <p class="msg erro">Não foi possível buscar agora. Tente de novo em instantes.</p>
          } @else {
            <ul id="busca-opcoes" role="listbox" aria-label="Resultados">
              @for (item of itens(); track item.id; let i = $index) {
                @if (i === 0 || itens()[i - 1].grupo !== item.grupo) {
                  <li role="presentation" class="titulo-grupo">{{ item.grupo }}</li>
                }
                <li role="option" [id]="item.id" [attr.aria-selected]="i === ativo()"
                    [attr.data-periodo]="item.periodo" class="opcao"
                    (click)="ir(item.link)" (pointermove)="ativo.set(i)">
                  <span class="opcao-titulo">
                    @for (pt of realce(item.titulo); track $index) {
                      @if (pt.m) {<mark>{{ pt.t }}</mark>} @else {{{ pt.t }}}
                    }
                  </span>
                  <span class="opcao-meta">{{ item.meta }}</span>
                </li>
              }
            </ul>
            @if (resultado().estado === 'ok' && itens().length === 0) {
              <p class="msg">Nada encontrado para “{{ termo().trim() }}”. Tente outro termo ou um ano.</p>
            }
          }
        </div>

        <footer class="rodape-busca">
          <span><kbd>↑</kbd><kbd>↓</kbd> navegar</span>
          <span><kbd>Enter</kbd> abrir</span>
          @if (termo().trim().length >= 2) {
            <button type="button" class="ver-todos" (click)="verTodos()">Ver todos os resultados →</button>
          }
        </footer>
      </div>
    </dialog>
  `,
  host: { '(document:keydown)': 'atalho($event)' },
})
export class BuscaGlobal {
  private readonly api = inject(ApiService);
  private readonly router = inject(Router);
  private readonly interacoes = inject(InteracaoService);
  protected readonly servico = inject(BuscaGlobalService);

  private readonly dialogo = viewChild.required<ElementRef<HTMLDialogElement>>('dialogo');
  private readonly campo = viewChild.required<ElementRef<HTMLInputElement>>('campo');

  protected readonly termo = signal('');
  protected readonly ativo = signal(-1);
  protected readonly faixa = faixaDoPeriodo;

  protected readonly periodos = toSignal(this.api.periodos().pipe(catchError(() => of([] as Periodo[]))), {
    initialValue: [] as Periodo[],
  });
  private readonly exposicoes = toSignal(
    this.api.exposicoes().pipe(catchError(() => of([] as ExposicaoResumo[]))),
    { initialValue: [] as ExposicaoResumo[] },
  );

  protected readonly resultado = toSignal(
    toObservable(this.termo).pipe(
      map((t) => t.trim()),
      debounceTime(200),
      distinctUntilChanged(),
      switchMap((t) =>
        t.length < 2
          ? of<Resultado>({ estado: 'vazio' })
          : this.api.busca(t).pipe(
              map((busca): Resultado => ({ estado: 'ok', busca })),
              catchError(() => of<Resultado>({ estado: 'erro' })),
              startWith<Resultado>({ estado: 'carregando' }),
            ),
      ),
    ),
    { initialValue: { estado: 'vazio' } as Resultado },
  );

  /** Ultimo resultado valido: evita a lista "piscar" enquanto a proxima busca carrega. */
  private ultimo: Busca | null = null;

  protected readonly itens = computed<Item[]>(() => {
    const r = this.resultado();
    const q = this.termo().trim();
    if (q.length < 2) {
      return [];
    }
    if (r.estado === 'ok') {
      this.ultimo = r.busca;
    }
    const b = r.estado === 'ok' ? r.busca : r.estado === 'carregando' ? this.ultimo : null;
    if (!b) {
      return [];
    }
    const nq = normalizar(q);
    const expos = this.exposicoes().filter((x) => normalizar(`${x.titulo} ${x.descricao ?? ''}`).includes(nq));
    return [
      ...b.eventos.slice(0, MAX_POR_GRUPO).map((e) => ({
        id: `op-ev-${e.slug}`,
        grupo: 'Verbetes',
        titulo: e.titulo,
        meta: `${dataDoEvento(e)} · ${rotuloCategoria(e.categoria)}${e.brasil ? ' · Brasil' : ''}`,
        link: ['/evento', e.slug],
        periodo: e.periodoSlug,
      })),
      ...expos.slice(0, MAX_POR_GRUPO).map((x) => ({
        id: `op-ex-${x.slug}`,
        grupo: 'Percursos guiados',
        titulo: x.titulo,
        meta: 'Exposição',
        link: ['/exposicao', x.slug],
      })),
      ...b.personagens.slice(0, MAX_POR_GRUPO).map((p) => ({
        id: `op-pe-${p.slug}`,
        grupo: 'Pessoas e organizações',
        titulo: p.nome,
        meta: [p.tipo === 'ORGANIZACAO' ? 'Organização' : 'Pessoa', p.pais].filter(Boolean).join(' · '),
        link: ['/personagem', p.slug],
      })),
      ...b.tecnologias.slice(0, MAX_POR_GRUPO).map((t) => ({
        id: `op-te-${t.slug}`,
        grupo: 'Tecnologias',
        titulo: t.nome,
        meta: [rotuloCategoria(t.categoria), t.anoCriacao].filter(Boolean).join(' · '),
        link: ['/tecnologia', t.slug],
      })),
    ];
  });

  protected readonly anuncio = computed(() => {
    if (this.termo().trim().length < 2 || this.resultado().estado !== 'ok') {
      return '';
    }
    const n = this.itens().length;
    return n === 0 ? 'Nenhum resultado' : `${n} ${n === 1 ? 'resultado' : 'resultados'}`;
  });

  constructor() {
    effect(() => {
      const aberta = this.servico.aberta();
      const d = this.dialogo().nativeElement;
      if (aberta && !d.open) {
        untracked(() => this.digitar(this.servico.termoInicial()));
        this.campo().nativeElement.value = untracked(() => this.servico.termoInicial());
        d.showModal();
        queueMicrotask(() => this.campo().nativeElement.select());
      } else if (!aberta && d.open) {
        d.close();
      }
    });
    // ao mudar a lista, a primeira opcao fica pre-selecionada (Enter abre direto)
    effect(() => this.ativo.set(this.itens().length ? 0 : -1));
  }

  protected realce(texto: string) {
    return partes(texto, this.termo());
  }

  protected digitar(valor: string): void {
    this.termo.set(valor);
  }

  protected atalho(e: KeyboardEvent): void {
    const alvo = e.target as HTMLElement;
    const editando = alvo.isContentEditable || ['INPUT', 'TEXTAREA', 'SELECT'].includes(alvo.tagName);
    if (((e.ctrlKey || e.metaKey) && e.key.toLowerCase() === 'k') || (e.key === '/' && !editando)) {
      e.preventDefault();
      this.servico.abrir();
    }
  }

  protected teclas(e: KeyboardEvent): void {
    const n = this.itens().length;
    if (e.key === 'Escape') {
      // em type=search o navegador usaria o 1o Esc so para limpar o campo
      e.preventDefault();
      this.fechar();
    } else if (e.key === 'ArrowDown' && n) {
      e.preventDefault();
      this.ativo.update((i) => (i + 1) % n);
      this.rolarAteAtivo();
    } else if (e.key === 'ArrowUp' && n) {
      e.preventDefault();
      this.ativo.update((i) => (i - 1 + n) % n);
      this.rolarAteAtivo();
    } else if (e.key === 'Enter') {
      e.preventDefault();
      const item = this.itens()[this.ativo()];
      if (item) {
        this.ir(item.link);
      } else if (this.termo().trim().length >= 2) {
        this.verTodos();
      }
    }
  }

  private rolarAteAtivo(): void {
    const item = this.itens()[this.ativo()];
    queueMicrotask(() => item && document.getElementById(item.id)?.scrollIntoView({ block: 'nearest' }));
  }

  protected ir(link: string[]): void {
    const q = this.termo().trim();
    if (q.length >= 2) {
      this.interacoes.registrar('BUSCAR', 'busca-global', 'BUSCA', q.slice(0, 120));
    }
    this.fechar();
    void this.router.navigate(link);
  }

  protected verTodos(): void {
    const q = this.termo().trim();
    this.fechar();
    void this.router.navigate(['/busca'], { queryParams: { q } });
  }

  protected fechar(): void {
    this.servico.fechar();
  }

  /** Ao fechar (Esc, clique fora, navegacao), o painel volta limpo para a proxima abertura. */
  protected aoFechar(): void {
    this.servico.fechar();
    this.termo.set('');
    this.campo().nativeElement.value = '';
  }

  /** Clique no fundo escurecido (fora da caixa) fecha o painel. */
  protected cliqueFora(e: MouseEvent): void {
    if (e.target === this.dialogo().nativeElement) {
      this.fechar();
    }
  }
}
