import { Component, inject } from '@angular/core';
import { toSignal } from '@angular/core/rxjs-interop';
import { ApiService } from '../core/api.service';
import { ESTADO_VAZIO, comEstado } from '../core/estado';
import { InteracaoService } from '../core/interacao.service';
import { Carga } from '../shared/carga';
import { FontesLista } from '../shared/fontes-lista';

@Component({
  selector: 'app-fontes',
  imports: [Carga, FontesLista],
  template: `
    <h1>Referências</h1>
    <p class="lead">
      Todo verbete do museu aponta para ao menos uma fonte que você pode consultar. Estas são todas as
      fontes do acervo.
    </p>
    <app-carga [estado]="lista()">
      <app-fontes-lista [fontes]="lista().dados ?? []" tela="fontes" />
    </app-carga>
  `,
})
export class FontesPagina {
  private readonly api = inject(ApiService);
  private readonly interacoes = inject(InteracaoService);

  protected readonly lista = toSignal(comEstado(this.api.fontes()), { initialValue: ESTADO_VAZIO });

  constructor() {
    this.interacoes.registrar('ABRIR_TELA', 'fontes');
  }
}
