import { Component, computed, signal } from '@angular/core';

interface Quadro {
  n: number;
  resultado?: number;
}

const N = 4;

/** Pilha de chamadas de fatorial(4): cada chamada empilha um quadro; ao voltar, os quadros saem. */
@Component({
  selector: 'app-recursao',
  template: `
    <section class="interativo" aria-labelledby="t-rec">
      <p class="rotulo">Experimente</p>
      <h3 id="t-rec">A pilha de uma função recursiva</h3>
      <p class="explica">
        <code>fatorial(n)</code> chama <code>fatorial(n − 1)</code> até chegar a 1. Cada chamada ganha seu próprio espaço na pilha.
      </p>

      <pre class="codigo-etapa">fatorial(n):
  se n = 1, devolva 1
  senão, devolva n × fatorial(n − 1)</pre>

      <ol class="pilha" aria-label="Pilha de chamadas">
        @for (q of pilhaInvertida(); track q.n) {
          <li class="quadro" [class.topo]="q.n === topo()">
            <code>fatorial({{ q.n }})</code>
            <span>{{ q.resultado === undefined ? 'esperando…' : '= ' + q.resultado }}</span>
          </li>
        } @empty {
          <li class="vazia">pilha vazia</li>
        }
      </ol>

      <p class="descricao" aria-live="polite">{{ mensagem() }}</p>

      <div class="botoes">
        <button type="button" class="botao" (click)="passo()" [disabled]="fim()">Próximo passo</button>
        <button type="button" class="botao secundario" (click)="reiniciar()" [disabled]="t() === 0">Recomeçar</button>
      </div>
      <p class="nota">Sem a pilha, como no FORTRAN dos anos 1960, a segunda chamada apagaria os dados da primeira.</p>
    </section>
  `,
  styleUrls: ['./interativo.scss'],
  styles: `
    .codigo-etapa { margin: 0 0 1rem; padding: 0.6rem 0.8rem; border-radius: var(--raio); background: #0b1016; color: #dce8e9; font-family: var(--fonte-codigo); font-size: 0.82rem; white-space: pre-wrap; }
    .pilha { display: grid; gap: 0.35rem; margin: 0; padding: 0; list-style: none; max-width: 22rem; min-height: 9rem; align-content: end; }
    .quadro { display: flex; justify-content: space-between; gap: 1rem; padding: 0.45rem 0.8rem; border: 2px solid var(--cor-borda-forte); border-radius: var(--raio); background: var(--cor-fundo); font-size: 0.9rem; }
    .quadro.topo { border-color: var(--cor-periodo, var(--cor-acento)); background: color-mix(in srgb, var(--cor-periodo, var(--cor-acento)) 12%, var(--cor-fundo)); }
    .vazia { color: var(--cor-suave); font-size: 0.85rem; }
  `,
})
export class Recursao {
  /** Passos: 1..N empilham; N+1..2N desempilham devolvendo resultados. */
  protected readonly t = signal(0);
  protected readonly fim = computed(() => this.t() >= 2 * N);

  private readonly pilha = computed<Quadro[]>(() => {
    const t = this.t();
    if (t <= N) {
      return Array.from({ length: t }, (_, i) => ({ n: N - i, resultado: t === N && i === N - 1 ? 1 : undefined }));
    }
    const saidas = t - N;
    const tamanho = N - saidas;
    const quadros: Quadro[] = Array.from({ length: tamanho }, (_, i) => ({ n: N - i }));
    if (tamanho > 0) {
      const topo = quadros[tamanho - 1];
      topo.resultado = fatorial(topo.n);
    }
    return quadros;
  });

  protected readonly pilhaInvertida = computed(() => [...this.pilha()].reverse());
  protected readonly topo = computed(() => this.pilha().at(-1)?.n);

  protected readonly mensagem = computed(() => {
    const t = this.t();
    if (t === 0) {
      return 'Clique em "Próximo passo" para chamar fatorial(4).';
    }
    if (t === 1) {
      return `Chamada inicial: fatorial(${N}) entra na pilha.`;
    }
    if (t < N) {
      return `fatorial(${N - t + 2}) chamou fatorial(${N - t + 1}): um novo quadro foi empilhado.`;
    }
    if (t === N) {
      return 'fatorial(1) é o caso base: devolve 1 sem chamar mais ninguém.';
    }
    if (this.fim()) {
      return `Todos os quadros saíram da pilha. Resultado: fatorial(${N}) = ${fatorial(N)}.`;
    }
    const n = this.topo() ?? 1;
    return `O quadro de cima foi removido; fatorial(${n}) usa o valor devolvido e calcula ${n} × ${fatorial(n - 1)} = ${fatorial(n)}.`;
  });

  protected passo(): void {
    if (!this.fim()) {
      this.t.update((v) => v + 1);
    }
  }

  protected reiniciar(): void {
    this.t.set(0);
  }
}

function fatorial(n: number): number {
  return n <= 1 ? 1 : n * fatorial(n - 1);
}
