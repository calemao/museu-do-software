import { Component, booleanAttribute, computed, input, model } from '@angular/core';
import { faixaDoPeriodo } from '../core/rotulos';
import { Periodo } from '../core/models';
import { PeriodoIcone } from './periodo-icone';

/**
 * Linha do tempo interativa dos cinco periodos: trilho horizontal no desktop, vertical no celular.
 * `selecionado` e o slug escolhido ('' = nenhum). Com `alternavel`, clicar de novo no periodo ativo limpa a escolha.
 */
@Component({
  selector: 'app-linha-periodos',
  imports: [PeriodoIcone],
  template: `
    <ol class="trilho" aria-label="Períodos da história do software">
      @for (p of periodos(); track p.slug; let i = $index) {
        <li [attr.data-periodo]="p.slug" [class.passado]="i < indice()" [class.atual]="i === indice()">
          <button type="button" class="no" [attr.aria-pressed]="selecionado() === p.slug" (click)="escolher(p.slug)">
            <span class="marco"><app-periodo-icone [slug]="p.slug" /></span>
            <span class="texto">
              <span class="ano">{{ faixa(p) }}</span>
              <span class="nome">{{ p.nome }}</span>
              @if (contagem()[p.slug]; as n) {
                <span class="n">{{ n }} {{ n === 1 ? 'verbete' : 'verbetes' }}</span>
              }
            </span>
          </button>
        </li>
      }
    </ol>
  `,
  styleUrl: './linha-periodos.scss',
})
export class LinhaPeriodos {
  readonly periodos = input.required<Periodo[]>();
  readonly contagem = input<Record<string, number>>({});
  readonly alternavel = input(false, { transform: booleanAttribute });
  readonly selecionado = model<string>('');

  protected readonly faixa = faixaDoPeriodo;
  protected readonly indice = computed(() => this.periodos().findIndex((p) => p.slug === this.selecionado()));

  protected escolher(slug: string): void {
    this.selecionado.set(this.alternavel() && this.selecionado() === slug ? '' : slug);
  }
}
