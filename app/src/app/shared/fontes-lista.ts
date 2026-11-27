import { Component, inject, input } from '@angular/core';
import { Fonte } from '../core/models';
import { InteracaoService } from '../core/interacao.service';

@Component({
  selector: 'app-fontes-lista',
  template: `
    <section class="bloco" aria-labelledby="titulo-fontes">
      <h2 id="titulo-fontes">Fontes para consulta</h2>
      @if (fontes().length === 0) {
        <p class="msg">Nenhuma fonte cadastrada para este item.</p>
      } @else {
        <ol class="fontes">
          @for (f of fontes(); track $index) {
            <li>
              @if (f.autores) {
                <span class="autores">{{ f.autores }}. </span>
              }
              @if (f.url) {
                <a [href]="f.url" target="_blank" rel="noopener noreferrer" (click)="abrir(f)">{{ f.titulo }}</a>
                <span class="sr-only"> (abre em nova aba)</span>
              } @else {
                <span>{{ f.titulo }}</span>
              }
              @if (f.anoPublicacao) {
                <span>, {{ f.anoPublicacao }}</span>
              }
              @if (f.tipo) {
                <span class="tipo"> · {{ f.tipo }}</span>
              }
            </li>
          }
        </ol>
      }
    </section>
  `,
})
export class FontesLista {
  readonly fontes = input.required<Fonte[]>();
  readonly tela = input('fontes');
  private readonly interacoes = inject(InteracaoService);

  protected abrir(f: Fonte): void {
    this.interacoes.registrar('ABRIR_FONTE', this.tela(), undefined, f.url ?? f.titulo);
  }
}
