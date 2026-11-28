import { Component, computed, input } from '@angular/core';

/** Icones em pixel (8x8 a 10x10), desenhos originais e genericos que evocam interfaces antigas. Decorativos. */
const DESENHOS: Record<string, string[]> = {
  disquete: ['#########.', '#..###..##', '#..###..##', '#.......##', '##########', '#........#', '#.######.#', '#.######.#', '#.######.#', '##########'],
  ampulheta: ['########', '#......#', '.#....#.', '..#..#..', '...##...', '..#..#..', '.#.##.#.', '#.####.#', '########'],
  pasta: ['###.......', '#..######.', '#........#', '##########', '#........#', '#........#', '#........#', '##########'],
  seta: ['#.......', '##......', '#.#.....', '#..#....', '#...#...', '#....#..', '#..###..', '#.#.....', '##......'],
  janela: ['##########', '#.#.#....#', '##########', '#........#', '#.####...#', '#........#', '#.######.#', '#........#', '##########'],
  cartao: ['.#########', '#........#', '#.#.##.#.#', '#........#', '#.##.#.#.#', '#........#', '#.#.#.##.#', '##########'],
};

@Component({
  selector: 'app-pixel-icone',
  template: `
    <svg [attr.viewBox]="caixa()" shape-rendering="crispEdges" aria-hidden="true" focusable="false">
      @for (q of quadrados(); track $index) {
        <rect [attr.x]="q[0]" [attr.y]="q[1]" width="1" height="1" />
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
      fill: currentcolor;
    }
  `,
})
export class PixelIcone {
  readonly nome = input.required<string>();

  private readonly desenho = computed(() => DESENHOS[this.nome()] ?? DESENHOS['janela']);
  protected readonly caixa = computed(() => `0 0 ${this.desenho()[0].length} ${this.desenho().length}`);
  protected readonly quadrados = computed(() =>
    this.desenho().flatMap((linha, y) => [...linha].flatMap((c, x) => (c === '#' ? [[x, y]] : []))),
  );
}
