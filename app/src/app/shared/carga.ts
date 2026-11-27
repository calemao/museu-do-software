import { Component, input } from '@angular/core';
import { Estado } from '../core/estado';

/** Mostra "carregando" ou o erro; o conteudo pronto e projetado quando nao ha nenhum dos dois. */
@Component({
  selector: 'app-carga',
  template: `
    @if (estado().carregando) {
      <p class="msg" role="status">Carregando…</p>
    } @else if (estado().erro) {
      <p class="msg erro" role="alert">{{ estado().erro }}</p>
    } @else {
      <ng-content />
    }
  `,
})
export class Carga {
  readonly estado = input.required<Estado<unknown>>();
}
