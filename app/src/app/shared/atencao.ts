import { Component, computed, signal } from '@angular/core';

const PALAVRAS = ['O', 'robô', 'pegou', 'a', 'caixa', 'porque', 'ela', 'era', 'leve'];

/** Pesos ILUSTRATIVOS, escritos a mao: nao vem de um modelo treinado. */
const PESOS: Record<number, number[]> = {
  6: [0.02, 0.18, 0.05, 0.03, 0.55, 0.04, 0.05, 0.03, 0.05],
  1: [0.08, 0.4, 0.3, 0.02, 0.1, 0.02, 0.03, 0.02, 0.03],
  8: [0.01, 0.06, 0.04, 0.02, 0.45, 0.03, 0.2, 0.09, 0.1],
};

/** Mostra a ideia da autoatencao: cada palavra distribui "atencao" entre as outras. */
@Component({
  selector: 'app-atencao',
  template: `
    <section class="interativo" aria-labelledby="t-atencao">
      <p class="rotulo">Ilustração explicativa</p>
      <h3 id="t-atencao">Para onde cada palavra "olha"</h3>
      <p class="explica">Escolha uma palavra destacada. A intensidade da cor indica quanta atenção ela dá a cada uma das outras.</p>

      <div class="frase" role="group" aria-label="Frase de exemplo">
        @for (p of palavras; track $index; let i = $index) {
          <button type="button" class="palavra" [class.escolhivel]="temPesos(i)" [disabled]="!temPesos(i)"
                  [attr.aria-pressed]="foco() === i" (click)="foco.set(i)" (mouseenter)="temPesos(i) && foco.set(i)"
                  [style.--peso]="peso(i)">{{ p }}</button>
        }
      </div>

      <p class="descricao" aria-live="polite">{{ mensagem() }}</p>
      <p class="nota">Pesos inventados para explicar a ideia. Em um Transformer real, há vários conjuntos de pesos (várias "cabeças" de atenção) em cada camada.</p>
    </section>
  `,
  styleUrls: ['./interativo.scss'],
  styles: `
    .frase { display: flex; flex-wrap: wrap; gap: 0.4rem; }
    .palavra {
      padding: 0.35rem 0.6rem; border: 2px solid var(--cor-borda); border-radius: 0.45rem; font: inherit; font-family: var(--fonte-codigo);
      color: var(--cor-texto); cursor: default;
      background: color-mix(in srgb, var(--cor-periodo, var(--cor-acento)) calc(var(--peso, 0) * 100%), var(--cor-fundo));
    }
    .palavra:disabled { opacity: 1; }
    .palavra.escolhivel { cursor: pointer; border-style: dashed; border-color: var(--cor-borda-forte); }
    .palavra[aria-pressed='true'] { border-style: solid; border-color: var(--cor-historia); }
    .palavra:focus-visible { outline: 3px solid var(--cor-foco); outline-offset: 2px; }
    @media (pointer: coarse) { .palavra { min-width: 2.75rem; min-height: 2.75rem; } }
  `,
})
export class Atencao {
  protected readonly palavras = PALAVRAS;
  protected readonly foco = signal(6);
  private readonly pesos = computed(() => PESOS[this.foco()] ?? []);

  protected temPesos(i: number): boolean {
    return i in PESOS;
  }

  protected peso(i: number): number {
    return Math.min(1, (this.pesos()[i] ?? 0) * 1.6);
  }

  protected readonly mensagem = computed(() => {
    const p = this.pesos();
    let maior = -1;
    p.forEach((v, i) => {
      if (i !== this.foco() && (maior < 0 || v > p[maior])) {
        maior = i;
      }
    });
    return `"${PALAVRAS[this.foco()]}" dá mais atenção a "${PALAVRAS[maior]}" (${Math.round(p[maior] * 100)}%).`;
  });
}
