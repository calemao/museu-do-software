import { Component, input, output, signal } from '@angular/core';
import { Midia } from '../core/models';

/**
 * Figura de um verbete: imagem com legenda e credito. Clicar (ou Enter) abre o visor ampliado.
 * Retratos (mais altos que largos) ficam ao lado do texto em telas largas. Se a imagem falhar, a figura some.
 */
@Component({
  selector: 'app-figura',
  host: { '[class.retrato]': 'retrato()', '[class.falhou]': 'falhou()' },
  template: `
    @let m = midia();
    <figure>
      <button type="button" class="moldura" (click)="ampliar.emit()"
              [attr.aria-label]="'Ampliar imagem: ' + (m.textoAlternativo ?? m.legenda ?? '')">
        <img [src]="m.url" [alt]="m.textoAlternativo ?? ''" loading="lazy" decoding="async"
             referrerpolicy="no-referrer" (load)="carregou($event)" (error)="falhou.set(true)" />
        <span class="lupa" aria-hidden="true">
          <svg viewBox="0 0 24 24"><circle cx="11" cy="11" r="6" /><path d="m20 20-4.5-4.5M11 8v6M8 11h6" /></svg>
        </span>
      </button>
      <figcaption>
        @if (rotulo()) {
          <span class="rotulo-figura">{{ rotulo() }}</span>
        }
        @if (m.legenda) {
          <span class="legenda">{{ m.legenda }}</span>
        }
        <span class="credito">
          {{ m.credito }}@if (m.licenca) { · {{ m.licenca }} }
          @if (m.fonteUrl) {
            · <a [href]="m.fonteUrl" target="_blank" rel="noopener noreferrer">origem<span class="sr-only"> (abre em nova aba)</span></a>
          }
          @if (m.provisoria) {
            <span class="provisoria" title="Imagem protegida por direitos autorais, usada provisoriamente no ambiente acadêmico">uso acadêmico provisório</span>
          }
        </span>
      </figcaption>
    </figure>
  `,
  styleUrl: './figura.scss',
})
export class Figura {
  readonly midia = input.required<Midia>();
  readonly rotulo = input<string>();
  readonly ampliar = output<void>();

  protected readonly retrato = signal(false);
  protected readonly falhou = signal(false);

  protected carregou(e: Event): void {
    const img = e.target as HTMLImageElement;
    this.retrato.set(img.naturalHeight > img.naturalWidth * 1.1);
  }
}
