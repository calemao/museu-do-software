import { Component, computed, inject } from '@angular/core';
import { toSignal } from '@angular/core/rxjs-interop';
import { ApiService } from '../core/api.service';
import { ESTADO_VAZIO, comEstado } from '../core/estado';
import { InteracaoService } from '../core/interacao.service';
import { Carga } from '../shared/carga';

interface Barra {
  nome: string;
  valor: number;
  percentual: number;
}

function barras(mapa: Record<string, number> | undefined): Barra[] {
  const itens = Object.entries(mapa ?? {}).sort((a, b) => b[1] - a[1]);
  const maior = itens.length > 0 ? itens[0][1] : 1;
  return itens.map(([nome, valor]) => ({ nome, valor, percentual: Math.max(2, (valor / maior) * 100) }));
}

@Component({
  selector: 'app-estatisticas',
  imports: [Carga],
  template: `
    <h1>Uso do museu</h1>
    <p class="lead">Contagem anônima de sessões e interações registradas nesta instalação.</p>
    <app-carga [estado]="estado()">
      @if (estado().dados; as e) {
        <dl class="totais">
          <div class="cartao"><dt>Sessões</dt><dd>{{ e.totalSessoes }}</dd></div>
          <div class="cartao"><dt>Interações</dt><dd>{{ e.totalInteracoes }}</dd></div>
        </dl>

        <section class="bloco" aria-labelledby="g-tipo">
          <h2 id="g-tipo">Por tipo de interação</h2>
          <ul class="barras">
            @for (b of porTipo(); track b.nome) {
              <li>
                <span class="nome">{{ b.nome }}</span>
                <span class="trilho" aria-hidden="true"><span class="preenchido" [style.width.%]="b.percentual"></span></span>
                <span class="valor">{{ b.valor }}</span>
              </li>
            } @empty {
              <li>Sem registros ainda.</li>
            }
          </ul>
        </section>

        <section class="bloco" aria-labelledby="g-tela">
          <h2 id="g-tela">Por tela</h2>
          <ul class="barras">
            @for (b of porTela(); track b.nome) {
              <li>
                <span class="nome">{{ b.nome }}</span>
                <span class="trilho" aria-hidden="true"><span class="preenchido" [style.width.%]="b.percentual"></span></span>
                <span class="valor">{{ b.valor }}</span>
              </li>
            } @empty {
              <li>Sem registros ainda.</li>
            }
          </ul>
        </section>
      }
    </app-carga>
  `,
})
export class EstatisticasPagina {
  private readonly api = inject(ApiService);
  private readonly interacoes = inject(InteracaoService);

  protected readonly estado = toSignal(comEstado(this.api.estatisticas()), { initialValue: ESTADO_VAZIO });
  protected readonly porTipo = computed(() => barras(this.estado().dados?.porTipoEvento));
  protected readonly porTela = computed(() => barras(this.estado().dados?.porTela));

  constructor() {
    this.interacoes.registrar('ABRIR_TELA', 'estatisticas');
  }
}
