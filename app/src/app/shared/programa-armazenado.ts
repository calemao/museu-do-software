import { Component, computed, signal } from '@angular/core';

interface Parte {
  id: string;
  sigla: string;
  nome: string;
  texto: string;
  area: string;
}

/** As seis partes do computador descritas no First Draft of a Report on the EDVAC (1945). Clique para ler cada uma. */
const PARTES: Parte[] = [
  { id: 'i', sigla: 'I', nome: 'Entrada', area: 'entrada', texto: 'Leva dados e instruções do mundo exterior para a memória.' },
  { id: 'cc', sigla: 'CC', nome: 'Controle central', area: 'controle', texto: 'Busca a próxima instrução na memória, interpreta e coordena as outras partes. Como as instruções estão na memória, trocar de programa é só carregar outros números.' },
  { id: 'ca', sigla: 'CA', nome: 'Aritmética central', area: 'aritmetica', texto: 'Faz as contas, em binário, sobre os números trazidos da memória.' },
  { id: 'm', sigla: 'M', nome: 'Memória', area: 'memoria', texto: 'O ponto central da proposta: uma única memória guarda os dados e também o programa.' },
  { id: 'o', sigla: 'O', nome: 'Saída', area: 'saida', texto: 'Devolve os resultados ao mundo exterior.' },
  { id: 'r', sigla: 'R', nome: 'Memória externa', area: 'externa', texto: 'Armazenamento maior e mais lento, fora da máquina principal.' },
];

@Component({
  selector: 'app-programa-armazenado',
  template: `
    <section class="arquitetura" aria-labelledby="t-arq">
      <p class="rotulo">Explore o diagrama</p>
      <h3 id="t-arq">As seis partes do computador no relatório de 1945</h3>
      <div class="diagrama">
        @for (p of partes; track p.id) {
          <button type="button" class="parte" [class]="'parte ' + p.area" [attr.aria-pressed]="ativa() === p.id"
                  (click)="ativa.set(p.id)" (mouseenter)="ativa.set(p.id)" (focus)="ativa.set(p.id)">
            <span class="sigla">{{ p.sigla }}</span>
            <span class="nome">{{ p.nome }}</span>
            @if (p.id === 'm') {
              <span class="conteudo-memoria"><span>programa</span><span>dados</span></span>
            }
          </button>
        }
        <span class="fio fio-entrada" aria-hidden="true"></span>
        <span class="fio fio-saida" aria-hidden="true"></span>
        <span class="fio fio-cpu" aria-hidden="true"></span>
        <span class="fio fio-externa" aria-hidden="true"></span>
      </div>
      <p class="descricao" aria-live="polite">
        <strong>{{ atual().nome }}.</strong> {{ atual().texto }}
      </p>
      <p class="nota">Siglas como no relatório: CA, CC, M, I, O e R.</p>
    </section>
  `,
  styleUrl: './programa-armazenado.scss',
})
export class ProgramaArmazenado {
  protected readonly partes = PARTES;
  protected readonly ativa = signal('m');
  protected readonly atual = computed(() => PARTES.find((p) => p.id === this.ativa()) ?? PARTES[3]);
}
