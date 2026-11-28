import { Component, computed, signal } from '@angular/core';

type Etapa = 'fonte' | 'javac' | 'bytecode' | 'jvm';
type Sistema = 'Windows' | 'Linux' | 'macOS';

interface Passo {
  id: Etapa;
  nome: string;
  sub: string;
  texto: string;
}

const PASSOS: Passo[] = [
  { id: 'fonte', nome: 'Código-fonte', sub: 'Soma.java', texto: 'O programador escreve o programa em Java, num arquivo de texto. No exemplo, um programa que soma os números de 1 a 100 (o código completo aparece logo abaixo).' },
  { id: 'javac', nome: 'Compilador javac', sub: 'javac Soma.java', texto: 'O compilador não gera código para um processador específico. Ele traduz o Java para bytecode, um conjunto de instruções de uma máquina virtual.' },
  { id: 'bytecode', nome: 'Bytecode', sub: 'Soma.class', texto: 'O arquivo .class é o mesmo para qualquer sistema. Todo .class começa com os bytes CA FE BA BE, uma marca escolhida pela equipe do Java.' },
  { id: 'jvm', nome: 'JVM', sub: 'java Soma', texto: 'Cada sistema tem a sua própria Máquina Virtual Java. É ela que interpreta o bytecode e compila os trechos mais usados para o processador real, durante a execução.' },
];

/** Instrucoes reais geradas pelo javac (JDK 21) para o laco do exemplo, obtidas com "javap -c Soma". */
const BYTECODE = [
  ['0', 'iconst_0', 'soma = 0'],
  ['2', 'iconst_1', 'i = 1'],
  ['5', 'bipush 100', 'compara i com 100'],
  ['7', 'if_icmpgt 20', 'se i > 100, sai do laço'],
  ['12', 'iadd', 'soma + i'],
  ['14', 'iinc 2, 1', 'i++'],
  ['17', 'goto 4', 'volta ao teste'],
  ['24', 'invokevirtual println', 'imprime o resultado'],
];

const SISTEMAS: Sistema[] = ['Windows', 'Linux', 'macOS'];

/** Do .java ao resultado: um mesmo bytecode executado por JVMs de sistemas diferentes. */
@Component({
  selector: 'app-jvm',
  template: `
    <section class="interativo" aria-labelledby="t-jvm">
      <p class="rotulo">Explore o caminho</p>
      <h3 id="t-jvm">Escreva uma vez, execute em qualquer lugar</h3>
      <p class="explica">Clique ou toque em cada etapa e escolha em qual sistema executar o mesmo arquivo <code>.class</code>.</p>

      <ol class="trilha">
        @for (p of passos; track p.id; let ultimo = $last) {
          <li>
            <button type="button" [class]="'peca ' + p.id" [attr.aria-pressed]="etapa() === p.id"
                    (click)="etapa.set(p.id)" (mouseenter)="etapa.set(p.id)" (focus)="etapa.set(p.id)">
              <span class="nome">{{ p.nome }}</span>
              <span class="sub">{{ p.sub }}</span>
            </button>
            @if (!ultimo) {<span class="seta" aria-hidden="true">→</span>}
          </li>
        }
      </ol>

      <div class="sistemas" role="group" aria-label="Sistema onde a JVM executa o bytecode">
        @for (s of sistemas; track s) {
          <button type="button" class="peca sistema" [attr.aria-pressed]="sistema() === s" (click)="escolher(s)">
            <span class="nome">JVM para {{ s }}</span>
            <span class="sub">mesmo Soma.class</span>
          </button>
        }
      </div>

      <p class="descricao" aria-live="polite"><strong>{{ atual().nome }}.</strong> {{ texto() }}</p>

      @if (etapa() === 'bytecode' || etapa() === 'jvm') {
        <figure class="listagem">
          <figcaption>Trecho do bytecode do laço (<code>javap -c Soma</code>)</figcaption>
          <table>
            <tbody>
              @for (l of bytecode; track l[0]) {
                <tr><td class="pos">{{ l[0] }}</td><td><code>{{ l[1] }}</code></td><td class="sub">{{ l[2] }}</td></tr>
              }
            </tbody>
          </table>
        </figure>
      }
      <p class="nota">Saída nos três sistemas: <code>5050</code>. Instruções obtidas compilando o exemplo com o JDK 21.</p>
    </section>
  `,
  styleUrls: ['./interativo.scss', './jvm.scss'],
})
export class Jvm {
  protected readonly passos = PASSOS;
  protected readonly sistemas = SISTEMAS;
  protected readonly bytecode = BYTECODE;
  protected readonly etapa = signal<Etapa>('bytecode');
  protected readonly sistema = signal<Sistema>('Windows');
  protected readonly atual = computed(() => PASSOS.find((p) => p.id === this.etapa()) ?? PASSOS[2]);
  protected readonly texto = computed(() =>
    this.etapa() === 'jvm'
      ? `${this.atual().texto} Agora, a JVM para ${this.sistema()} executa o bytecode e imprime 5050.`
      : this.atual().texto,
  );

  protected escolher(s: Sistema): void {
    this.sistema.set(s);
    this.etapa.set('jvm');
  }
}
