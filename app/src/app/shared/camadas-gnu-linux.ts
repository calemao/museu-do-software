import { NgTemplateOutlet } from '@angular/common';
import { Component, computed, signal } from '@angular/core';

interface Camada {
  id: string;
  nome: string;
  exemplos: string;
  texto: string;
  /** Como a mesma camada aparece num celular Android (kernel Linux, mas sem o sistema GNU). */
  android: { nome: string; exemplos: string; texto: string };
}

const CAMADAS: Camada[] = [
  {
    id: 'apps',
    nome: 'Aplicativos',
    exemplos: 'navegador, editor de texto, servidor web',
    texto: 'Programas que o usuário usa. Numa distribuição, vêm de projetos independentes e são instalados pelo gerenciador de pacotes.',
    android: { nome: 'Aplicativos Android', exemplos: 'apps da Play Store', texto: 'Apps escritos para o Android, distribuídos em lojas. Eles não conversam com ferramentas GNU.' },
  },
  {
    id: 'gnu',
    nome: 'Ferramentas e bibliotecas GNU',
    exemplos: 'bash, coreutils, glibc, GCC',
    texto: 'A contribuição do Projeto GNU: o shell, os comandos básicos, a biblioteca C (glibc) e o compilador. É o que faz o conjunto funcionar como um sistema do tipo Unix.',
    android: { nome: 'Bibliotecas do Android', exemplos: 'Bionic, ART', texto: 'O Android usa bibliotecas próprias, como a Bionic no lugar da glibc, e o ambiente ART para rodar os apps. Por isso não costuma ser chamado de GNU/Linux.' },
  },
  {
    id: 'kernel',
    nome: 'Kernel Linux',
    exemplos: 'processos, memória, arquivos, drivers',
    texto: 'O núcleo criado por Linus Torvalds em 1991. Controla o hardware e reparte o tempo do processador e a memória entre os programas. Sozinho, não é um sistema completo.',
    android: { nome: 'Kernel Linux', exemplos: 'adaptado para celulares', texto: 'A camada em comum: o Android também roda sobre o kernel Linux, com modificações para dispositivos móveis.' },
  },
  {
    id: 'hw',
    nome: 'Hardware',
    exemplos: 'processador, memória, disco, rede',
    texto: 'A máquina física. Só o kernel fala diretamente com ela; os programas pedem os serviços ao kernel.',
    android: { nome: 'Hardware do celular', exemplos: 'processador ARM, tela, rádio', texto: 'O hardware do aparelho, controlado pelo kernel e pelos drivers do fabricante.' },
  },
];

/** Camadas de um sistema GNU/Linux: kernel, ferramentas GNU e distribuição. Com comparação ao Android. */
@Component({
  selector: 'app-camadas-gnu-linux',
  imports: [NgTemplateOutlet],
  template: `
    <section class="interativo" aria-labelledby="t-camadas">
      <p class="rotulo">Explore as camadas</p>
      <h3 id="t-camadas">GNU, Linux e distribuição: quem faz o quê</h3>
      <p class="explica">Clique ou toque em cada camada. A chave abaixo compara com um celular Android.</p>

      <div class="pilha" [class.modo-android]="android()">
        <div class="distro">
          <ol class="camadas">
            @for (c of software; track c.id) {
              <li><ng-container *ngTemplateOutlet="peca; context: { $implicit: c }" /></li>
            }
          </ol>
          <div class="chave-distro" aria-hidden="true">
            <span>{{ android() ? 'Sistema Android' : 'Distribuição' }}</span>
          </div>
        </div>
        <ng-container *ngTemplateOutlet="peca; context: { $implicit: hardware }" />
      </div>

      <ng-template #peca let-c>
        <button type="button" [class]="'peca camada ' + c.id" [attr.aria-pressed]="ativa() === c.id"
                (click)="ativa.set(c.id)" (mouseenter)="ativa.set(c.id)" (focus)="ativa.set(c.id)">
          <span class="nome">{{ android() ? c.android.nome : c.nome }}</span>
          <span class="sub">{{ android() ? c.android.exemplos : c.exemplos }}</span>
        </button>
      </ng-template>

      <p class="descricao" aria-live="polite"><strong>{{ titulo() }}.</strong> {{ texto() }}</p>

      <div class="botoes">
        <button type="button" class="botao secundario" [attr.aria-pressed]="android()" (click)="android.set(!android())">
          {{ android() ? 'Voltar ao GNU/Linux' : 'Comparar com o Android' }}
        </button>
      </div>
      <p class="nota">
        Uma distribuição (Debian, Fedora, Ubuntu...) junta o kernel, as ferramentas GNU, os aplicativos e um instalador com gerenciador de pacotes.
      </p>
    </section>
  `,
  styleUrls: ['./interativo.scss', './camadas-gnu-linux.scss'],
})
export class CamadasGnuLinux {
  protected readonly software = CAMADAS.slice(0, 3);
  protected readonly hardware = CAMADAS[3];
  protected readonly ativa = signal('kernel');
  protected readonly android = signal(false);
  private readonly atual = computed(() => CAMADAS.find((c) => c.id === this.ativa()) ?? CAMADAS[2]);
  protected readonly titulo = computed(() => (this.android() ? this.atual().android.nome : this.atual().nome));
  protected readonly texto = computed(() => (this.android() ? this.atual().android.texto : this.atual().texto));
}
