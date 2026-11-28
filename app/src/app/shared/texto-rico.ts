import { NgTemplateOutlet } from '@angular/common';
import { Component, computed, input, output } from '@angular/core';
import { Midia } from '../core/models';
import { Figura } from './figura';
import { Inline, analisar } from './texto-rico.parser';

/** Renderiza o texto ampliado de um verbete em blocos (sem innerHTML: nada do texto vira HTML). */
@Component({
  selector: 'app-texto-rico',
  imports: [Figura, NgTemplateOutlet],
  template: `
    <ng-template #trecho let-partes>
      @for (p of partes; track $index) {
        @switch (p.tipo) {
          @case ('negrito') {<strong>{{ p.t }}</strong>}
          @case ('italico') {<em>{{ p.t }}</em>}
          @case ('codigo') {<code>{{ p.t }}</code>}
          @default {{{ p.t }}}
        }
      }
    </ng-template>

    @for (b of blocos(); track $index) {
      @switch (b.tipo) {
        @case ('titulo') {
          <h2 [id]="b.id" class="secao">{{ b.texto }}</h2>
        }
        @case ('paragrafo') {
          <p><ng-container *ngTemplateOutlet="trecho; context: { $implicit: b.partes }" /></p>
        }
        @case ('lista') {
          <ul class="lista-texto">
            @for (item of b.itens; track $index) {
              <li><ng-container *ngTemplateOutlet="trecho; context: { $implicit: item }" /></li>
            }
          </ul>
        }
        @case ('destaque') {
          <aside class="curiosidade">
            <span class="icone-curiosidade" aria-hidden="true">i</span>
            <p><ng-container *ngTemplateOutlet="trecho; context: { $implicit: b.partes }" /></p>
          </aside>
        }
        @case ('marcos') {
          <ol class="marcos">
            @for (m of b.itens; track $index) {
              <li>
                <span class="marco-data">{{ m.data }}</span>
                <span class="marco-texto"><ng-container *ngTemplateOutlet="trecho; context: { $implicit: m.partes }" /></span>
              </li>
            }
          </ol>
        }
        @case ('imagem') {
          @if (midias()[b.indice]; as m) {
            <app-figura [midia]="m" (ampliar)="abrir.emit(b.indice)" />
          }
        }
        @case ('comparar') {
          @if (midias()[b.a] && midias()[b.b]) {
            <div class="comparacao">
              <app-figura [midia]="midias()[b.a]" rotulo="Antes" (ampliar)="abrir.emit(b.a)" />
              <app-figura [midia]="midias()[b.b]" rotulo="Depois" (ampliar)="abrir.emit(b.b)" />
            </div>
          }
        }
      }
    }
  `,
  styleUrl: './texto-rico.scss',
})
export class TextoRico {
  readonly texto = input<string | null>(null);
  readonly midias = input<Midia[]>([]);
  readonly abrir = output<number>();

  readonly blocos = computed(() => analisar(this.texto()));
  /** Secoes para o sumario lateral. */
  readonly secoes = computed(() =>
    this.blocos().flatMap((b) => (b.tipo === 'titulo' ? [{ id: b.id, texto: b.texto }] : [])),
  );
  /** Indices das imagens ja posicionadas no texto (as demais vao para a galeria). */
  readonly usadas = computed(
    () =>
      new Set(
        this.blocos().flatMap((b) => (b.tipo === 'imagem' ? [b.indice] : b.tipo === 'comparar' ? [b.a, b.b] : [])),
      ),
  );
}

export type { Inline };
