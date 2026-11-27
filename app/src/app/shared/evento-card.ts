import { Component, input } from '@angular/core';
import { RouterLink } from '@angular/router';
import { EventoResumo } from '../core/models';
import { rotuloCategoria } from '../core/rotulos';

@Component({
  selector: 'app-evento-card',
  imports: [RouterLink],
  template: `
    @let e = evento();
    <article class="cartao evento" [attr.data-periodo]="e.periodoSlug">
      <p class="data">{{ e.dataExibicao }}</p>
      <h3>
        <a [routerLink]="['/evento', e.slug]">{{ e.titulo }}</a>
      </h3>
      @if (e.resumo) {
        <p class="resumo">{{ e.resumo }}</p>
      }
      <ul class="etiquetas" aria-label="Classificação">
        <li class="etiqueta">{{ rotulo(e.categoria) }}</li>
        @if (e.brasil) {
          <li class="etiqueta brasil">Brasil</li>
        }
        @if (e.prioridade === 'RESERVA') {
          <li class="etiqueta suave">Complementar</li>
        }
      </ul>
    </article>
  `,
})
export class EventoCard {
  readonly evento = input.required<EventoResumo>();
  protected readonly rotulo = rotuloCategoria;
}
