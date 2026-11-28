import { Component, computed, signal } from '@angular/core';

interface Passo {
  candidatos: { token: string; p: number }[];
}

const PROMPT = ['O', ' Pix', ' foi', ' criado', ' pelo'];

/** Probabilidades ILUSTRATIVAS, escritas a mao para explicar a ideia; nao vem de nenhum modelo real. */
const PASSOS: Passo[] = [
  { candidatos: [{ token: ' Banco', p: 0.82 }, { token: ' governo', p: 0.09 }, { token: ' BC', p: 0.05 }, { token: ' Brasil', p: 0.04 }] },
  { candidatos: [{ token: ' Central', p: 0.93 }, { token: ' do', p: 0.04 }, { token: ' Nacional', p: 0.02 }, { token: ' Mundial', p: 0.01 }] },
  { candidatos: [{ token: ' do', p: 0.71 }, { token: '.', p: 0.17 }, { token: ' em', p: 0.08 }, { token: ' brasileiro', p: 0.04 }] },
  { candidatos: [{ token: ' Brasil', p: 0.95 }, { token: ' país', p: 0.03 }, { token: ' governo', p: 0.02 }] },
  { candidatos: [{ token: '.', p: 0.62 }, { token: ' em', p: 0.28 }, { token: ',', p: 0.1 }] },
];

/** Como um modelo de linguagem gera texto: tokens, probabilidades do proximo token e repeticao. */
@Component({
  selector: 'app-fluxo-llm',
  template: `
    <section class="interativo" aria-labelledby="t-llm">
      <p class="rotulo">Experimente</p>
      <h3 id="t-llm">Um token de cada vez</h3>
      <p class="explica">
        O texto é dividido em tokens. A cada passo, o modelo calcula a probabilidade de cada token seguinte, escolhe um,
        acrescenta ao texto e repete.
      </p>

      <div class="texto" role="group" aria-label="Texto até agora, dividido em tokens">
        @for (t of prompt; track $index) {<span class="token">{{ visivel(t) }}</span>}
        @for (t of gerados(); track $index) {<span class="token gerado">{{ visivel(t) }}</span>}
        @if (!fim()) {<span class="cursor" aria-hidden="true">▍</span>}
      </div>

      @if (!fim()) {
        <figure class="candidatos">
          <figcaption>Próximo token: probabilidades <strong>ilustrativas</strong></figcaption>
          <ul>
            @for (c of passo().candidatos; track c.token; let primeiro = $first) {
              <li [class.escolhido]="primeiro">
                <code>{{ visivel(c.token) }}</code>
                <span class="barra" aria-hidden="true"><span [style.width.%]="c.p * 100"></span></span>
                <span class="pct">{{ (c.p * 100).toFixed(0) }}%</span>
              </li>
            }
          </ul>
        </figure>
      }

      <p class="descricao" aria-live="polite">{{ mensagem() }}</p>

      <div class="botoes">
        <button type="button" class="botao" (click)="gerar()" [disabled]="fim()">Gerar próximo token</button>
        <button type="button" class="botao secundario" (click)="n.set(0)" [disabled]="n() === 0">Recomeçar</button>
      </div>
      <p class="nota">
        Simplificação didática: os números foram escritos para este exemplo, e tokens reais muitas vezes são pedaços de
        palavras. Modelos reais nem sempre escolhem o mais provável; costumam sortear entre os candidatos, o que faz a
        mesma pergunta gerar respostas diferentes.
      </p>
    </section>
  `,
  styleUrls: ['./interativo.scss', './fluxo-llm.scss'],
})
export class FluxoLlm {
  protected readonly prompt = PROMPT;
  protected readonly n = signal(0);
  protected readonly fim = computed(() => this.n() >= PASSOS.length);
  protected readonly passo = computed(() => PASSOS[Math.min(this.n(), PASSOS.length - 1)]);
  protected readonly gerados = computed(() => PASSOS.slice(0, this.n()).map((p) => p.candidatos[0].token));
  protected readonly mensagem = computed(() => {
    if (this.n() === 0) {
      return `O texto de entrada tem ${PROMPT.length} tokens. O modelo ainda não escreveu nada.`;
    }
    if (this.fim()) {
      return 'O modelo gerou um token de fim de frase e parou. Note que ele não consultou nenhuma base de fatos: a frase saiu das probabilidades aprendidas no treinamento.';
    }
    const ultimo = this.gerados()[this.n() - 1].trim();
    return `Escolhido "${ultimo}", o mais provável. Ele entra no texto, e o cálculo recomeça para o próximo token.`;
  });

  protected gerar(): void {
    if (!this.fim()) {
      this.n.update((v) => v + 1);
    }
  }

  protected visivel(t: string): string {
    return t.replace(/^ /, '·');
  }
}
