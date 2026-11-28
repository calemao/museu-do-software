import { Component, input } from '@angular/core';

/** Ilustracoes originais (formas geometricas) que evocam cada epoca. Decorativas: aria-hidden. */
@Component({
  selector: 'app-periodo-icone',
  template: `
    <svg viewBox="0 0 64 64" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round"
         stroke-linejoin="round" aria-hidden="true" focusable="false">
      @switch (slug()) {
        @case ('primordios') {
          <!-- cartao perfurado -->
          <path d="M10 16h38l6 6v26a2 2 0 0 1-2 2H10a2 2 0 0 1-2-2V18a2 2 0 0 1 2-2Z" />
          @for (x of [16, 24, 32, 40, 48]; track x) {
            <rect [attr.x]="x - 2" y="26" width="4" height="7" rx="1" />
          }
          @for (x of [16, 32, 40]; track x) {
            <rect [attr.x]="x - 2" y="38" width="4" height="7" rx="1" />
          }
        }
        @case ('fundacao') {
          <!-- carretel de fita magnetica -->
          <circle cx="32" cy="32" r="22" />
          <circle cx="32" cy="32" r="5" />
          @for (a of [0, 120, 240]; track a) {
            <circle [attr.cx]="32 + 12 * cosseno(a)" [attr.cy]="32 + 12 * seno(a)" r="4.5" />
          }
        }
        @case ('expansao') {
          <!-- disquete -->
          <path d="M10 10h38l6 6v36a2 2 0 0 1-2 2H10a2 2 0 0 1-2-2V12a2 2 0 0 1 2-2Z" />
          <path d="M20 10v14h22V10" />
          <rect x="18" y="36" width="28" height="18" rx="1.5" />
          <path d="M34 14v6" />
        }
        @case ('internet') {
          <!-- globo / rede -->
          <circle cx="32" cy="32" r="22" />
          <ellipse cx="32" cy="32" rx="9" ry="22" />
          <path d="M10 32h44M13 20h38M13 44h38" />
        }
        @default {
          <!-- chip / nuvem de dados -->
          <rect x="18" y="18" width="28" height="28" rx="3" />
          <rect x="26" y="26" width="12" height="12" rx="1.5" />
          @for (p of [24, 32, 40]; track p) {
            <path [attr.d]="'M' + p + ' 18V9M' + p + ' 55v-9M18 ' + p + 'H9M55 ' + p + 'h-9'" />
          }
        }
      }
    </svg>
  `,
  styles: `
    :host {
      display: inline-block;
      line-height: 0;
    }

    svg {
      width: 100%;
      height: auto;
    }
  `,
})
export class PeriodoIcone {
  readonly slug = input.required<string>();

  protected cosseno(graus: number): number {
    return Math.cos(((graus - 90) * Math.PI) / 180);
  }

  protected seno(graus: number): number {
    return Math.sin(((graus - 90) * Math.PI) / 180);
  }
}
