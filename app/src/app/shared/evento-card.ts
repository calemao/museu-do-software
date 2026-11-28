import { Component, input } from '@angular/core';
import { RouterLink } from '@angular/router';
import { EventoResumo } from '../core/models';
import { dataDoEvento, rotuloCategoria } from '../core/rotulos';

@Component({
  selector: 'app-evento-card',
  imports: [RouterLink],
  host: { class: 'celula' },
  template: `
    @let e = evento();
    <article class="cartao" [attr.data-periodo]="e.periodoSlug">
      <p class="cartao-topo">
        <span class="data">{{ data(e) }}</span>
        <span class="categoria">{{ rotulo(e.categoria) }}</span>
      </p>
      <h3><a [routerLink]="['/evento', e.slug]">{{ e.titulo }}</a></h3>
      @if (e.resumo) {
        <p class="resumo">{{ e.resumo }}</p>
      }
      <div class="cartao-rodape">
        <ul class="etiquetas" aria-label="Destaques">
          @if (e.brasil) {
            <li class="etiqueta brasil">Brasil</li>
          }
          @if (e.prioridade === 'RESERVA') {
            <li class="etiqueta suave">Complementar</li>
          }
        </ul>
        <span class="seta" aria-hidden="true">→</span>
      </div>
    </article>
  `,
})
export class EventoCard {
  readonly evento = input.required<EventoResumo>();
  protected readonly rotulo = rotuloCategoria;
  protected readonly data = dataDoEvento;
}
