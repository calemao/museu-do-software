import { Component, ElementRef, effect, input, model, viewChild } from '@angular/core';
import { Midia } from '../core/models';

/** Visor de imagens em tela cheia (dialog nativo): setas trocam a imagem, Esc fecha. */
@Component({
  selector: 'app-visor',
  template: `
    <dialog #dialogo class="visor" aria-label="Imagem ampliada" (close)="indice.set(-1)" (click)="fora($event)"
            (keydown)="teclas($event)">
      @if (atual(); as m) {
        <div class="palco-visor">
          <img [src]="m.url" [alt]="m.textoAlternativo ?? ''" referrerpolicy="no-referrer" />
        </div>
        <div class="barra">
          <div class="texto">
            @if (m.legenda) {
              <p class="legenda">{{ m.legenda }}</p>
            }
            <p class="credito">
              {{ m.credito }}@if (m.licenca) { · {{ m.licenca }} }
              @if (m.fonteUrl) {
                · <a [href]="m.fonteUrl" target="_blank" rel="noopener noreferrer">ver origem</a>
              }
            </p>
          </div>
          <div class="controles-visor">
            @if (midias().length > 1) {
              <span class="contador">{{ indice() + 1 }} / {{ midias().length }}</span>
              <button type="button" (click)="mover(-1)" aria-label="Imagem anterior">←</button>
              <button type="button" (click)="mover(1)" aria-label="Próxima imagem">→</button>
            }
            <button type="button" (click)="indice.set(-1)" aria-label="Fechar">✕</button>
          </div>
        </div>
      }
    </dialog>
  `,
  styleUrl: './visor.scss',
})
export class Visor {
  readonly midias = input.required<Midia[]>();
  /** Indice da imagem aberta; -1 = fechado. */
  readonly indice = model(-1);

  private readonly dialogo = viewChild.required<ElementRef<HTMLDialogElement>>('dialogo');

  protected atual(): Midia | undefined {
    return this.midias()[this.indice()];
  }

  constructor() {
    effect(() => {
      const d = this.dialogo().nativeElement;
      const aberto = this.indice() >= 0;
      if (aberto && !d.open) {
        d.showModal();
      } else if (!aberto && d.open) {
        d.close();
      }
    });
  }

  protected mover(passo: number): void {
    const n = this.midias().length;
    this.indice.update((i) => (i + passo + n) % n);
  }

  protected teclas(e: KeyboardEvent): void {
    if (e.key === 'ArrowRight') {
      this.mover(1);
    } else if (e.key === 'ArrowLeft') {
      this.mover(-1);
    }
  }

  protected fora(e: MouseEvent): void {
    if (e.target === this.dialogo().nativeElement || (e.target as Element).classList.contains('palco-visor')) {
      this.indice.set(-1);
    }
  }
}
