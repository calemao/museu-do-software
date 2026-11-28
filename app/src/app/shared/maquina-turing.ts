import { Component, OnDestroy, computed, signal } from '@angular/core';

type Simbolo = '0' | '1' | ' ';
type Estado = 'q0' | 'q1' | 'fim';
interface Regra {
  escreve: Simbolo;
  move: -1 | 0 | 1;
  proximo: Estado;
}

/**
 * Maquina de Turing que soma 1 a um numero binario.
 * q0: anda para a direita ate o primeiro branco; q1: volta somando (1 vira 0 e "vai um"; 0 ou branco vira 1 e para).
 */
const TABELA: Record<'q0' | 'q1', Record<Simbolo, Regra>> = {
  q0: {
    '0': { escreve: '0', move: 1, proximo: 'q0' },
    '1': { escreve: '1', move: 1, proximo: 'q0' },
    ' ': { escreve: ' ', move: -1, proximo: 'q1' },
  },
  q1: {
    '1': { escreve: '0', move: -1, proximo: 'q1' },
    '0': { escreve: '1', move: 0, proximo: 'fim' },
    ' ': { escreve: '1', move: 0, proximo: 'fim' },
  },
};

const ENTRADA = '1011';
const MARGEM = 2;

@Component({
  selector: 'app-maquina-turing',
  template: `
    <section class="maquina" aria-labelledby="t-maquina">
      <header>
        <p class="rotulo">Experimente</p>
        <h3 id="t-maquina">Uma máquina de Turing que soma 1</h3>
        <p class="explica">
          A fita guarda o número binário <code>{{ entrada }}</code> ({{ decimal(entrada) }}). A cabeça lê um símbolo por
          vez e consulta a tabela: o estado atual e o símbolo lido dizem o que escrever, para onde andar e qual o próximo
          estado.
        </p>
      </header>

      <div class="fita" role="img" [attr.aria-label]="descricaoFita()">
        @for (c of fita(); track $index) {
          <span class="celula" [class.cabeca]="$index === cabeca()">{{ c === ' ' ? '□' : c }}</span>
        }
      </div>

      <div class="painel">
        <dl>
          <div><dt>Estado</dt><dd><code>{{ estado() }}</code></dd></div>
          <div><dt>Passos</dt><dd>{{ passos() }}</dd></div>
          <div><dt>Na fita</dt><dd><code>{{ valor() }}</code> = {{ decimal(valor()) }}</dd></div>
        </dl>
        <div class="botoes">
          <button type="button" class="botao" (click)="passo()" [disabled]="estado() === 'fim'">Próximo passo</button>
          <button type="button" class="botao secundario" (click)="alternar()" [disabled]="estado() === 'fim'">
            {{ rodando() ? 'Pausar' : 'Executar' }}
          </button>
          <button type="button" class="botao secundario" (click)="reiniciar()">Recomeçar</button>
        </div>
      </div>

      <table class="tabela-regras">
        <caption>Tabela de instruções</caption>
        <thead>
          <tr><th scope="col">Estado</th><th scope="col">Lê</th><th scope="col">Escreve</th><th scope="col">Move</th><th scope="col">Vai para</th></tr>
        </thead>
        <tbody>
          @for (r of regras; track $index) {
            <tr [class.ativa]="r.estado === estado() && r.le === simboloAtual()">
              <td><code>{{ r.estado }}</code></td>
              <td>{{ r.le === ' ' ? '□' : r.le }}</td>
              <td>{{ r.escreve === ' ' ? '□' : r.escreve }}</td>
              <td>{{ r.move === 1 ? 'direita' : r.move === -1 ? 'esquerda' : 'fica' }}</td>
              <td><code>{{ r.proximo }}</code></td>
            </tr>
          }
        </tbody>
      </table>
      <p class="sr-only" aria-live="polite">{{ anuncio() }}</p>
    </section>
  `,
  styleUrl: './maquina-turing.scss',
})
export class MaquinaTuring implements OnDestroy {
  protected readonly entrada = ENTRADA;
  protected readonly regras = (['q0', 'q1'] as const).flatMap((estado) =>
    (Object.keys(TABELA[estado]) as Simbolo[]).map((le) => ({ estado, le, ...TABELA[estado][le] })),
  );

  protected readonly fita = signal<Simbolo[]>([]);
  protected readonly cabeca = signal(0);
  protected readonly estado = signal<Estado>('q0');
  protected readonly passos = signal(0);
  protected readonly rodando = signal(false);
  private relogio?: ReturnType<typeof setInterval>;

  protected readonly simboloAtual = computed(() => this.fita()[this.cabeca()] ?? ' ');
  protected readonly valor = computed(() => this.fita().join('').trim());
  protected readonly descricaoFita = computed(
    () => `Fita: ${this.fita().map((c) => (c === ' ' ? 'branco' : c)).join(', ')}. Cabeça na posição ${this.cabeca() + 1}.`,
  );
  protected readonly anuncio = computed(() =>
    this.estado() === 'fim' ? `Fim: a fita agora mostra ${this.valor()}, que vale ${this.decimal(this.valor())}.` : '',
  );

  constructor() {
    this.reiniciar();
  }

  protected decimal(bin: string): number {
    return parseInt(bin || '0', 2);
  }

  protected passo(): void {
    const e = this.estado();
    if (e === 'fim') {
      return;
    }
    const regra = TABELA[e][this.simboloAtual()];
    const fita = [...this.fita()];
    fita[this.cabeca()] = regra.escreve;
    let pos = this.cabeca() + regra.move;
    if (pos < 0) {
      fita.unshift(' ');
      pos = 0;
    }
    if (pos >= fita.length) {
      fita.push(' ');
    }
    this.fita.set(fita);
    this.cabeca.set(pos);
    this.estado.set(regra.proximo);
    this.passos.update((n) => n + 1);
    if (regra.proximo === 'fim') {
      this.parar();
    }
  }

  protected alternar(): void {
    if (this.rodando()) {
      this.parar();
      return;
    }
    const reduzido = matchMedia('(prefers-reduced-motion: reduce)').matches;
    this.rodando.set(true);
    this.relogio = setInterval(() => this.passo(), reduzido ? 900 : 550);
  }

  protected reiniciar(): void {
    this.parar();
    const branco = Array<Simbolo>(MARGEM).fill(' ');
    this.fita.set([...branco, ...(ENTRADA.split('') as Simbolo[]), ...branco]);
    this.cabeca.set(MARGEM);
    this.estado.set('q0');
    this.passos.set(0);
  }

  private parar(): void {
    clearInterval(this.relogio);
    this.rodando.set(false);
  }

  ngOnDestroy(): void {
    this.parar();
  }
}
