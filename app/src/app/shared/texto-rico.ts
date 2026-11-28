import { NgTemplateOutlet } from '@angular/common';
import { Component, computed, input, output } from '@angular/core';
import { Midia } from '../core/models';
import { RouterLink } from '@angular/router';
import { Figura } from './figura';
import { Atencao } from './atencao';
import { CamadasGnuLinux } from './camadas-gnu-linux';
import { CpfDigitos } from './cpf-digitos';
import { Diagrama } from './diagrama';
import { DIAGRAMAS } from './diagramas';
import { Recursao } from './recursao';
import { FluxoLlm } from './fluxo-llm';
import { FluxoPix } from './fluxo-pix';
import { Jvm } from './jvm';
import { MaquinaTuring } from './maquina-turing';
import { ProgramaArmazenado } from './programa-armazenado';
import { Inline, analisar } from './texto-rico.parser';

/** Renderiza o texto ampliado de um verbete em blocos (sem innerHTML: nada do texto vira HTML). */
@Component({
  selector: 'app-texto-rico',
  imports: [Figura, NgTemplateOutlet, RouterLink, MaquinaTuring, ProgramaArmazenado, CamadasGnuLinux, Jvm, FluxoPix, FluxoLlm, CpfDigitos, Recursao, Atencao, Diagrama],
  template: `
    <ng-template #trecho let-partes>
      @for (p of partes; track $index) {
        @switch (p.tipo) {
          @case ('negrito') {<strong>{{ p.t }}</strong>}
          @case ('italico') {<em>{{ p.t }}</em>}
          @case ('codigo') {<code>{{ p.t }}</code>}
          @case ('link') {
            @if (p.href?.startsWith('/')) {<a [routerLink]="p.href">{{ p.t }}</a>}
            @else {<a [href]="p.href" target="_blank" rel="noopener noreferrer">{{ p.t }}<span class="sr-only"> (abre em nova aba)</span></a>}
          }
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
        @case ('codigo') {
          <figure class="bloco-codigo">
            <figcaption>
              <span class="linguagem">{{ b.linguagem }}</span>
              @if (b.titulo) {<span>{{ b.titulo }}</span>}
            </figcaption>
            <pre tabindex="0"><code>@for (l of b.linhas; track $index) {<span class="linha">{{ l || ' ' }}</span>}</code></pre>
          </figure>
        }
        @case ('interativo') {
          @switch (b.nome) {
            @case ('maquina-turing') { <app-maquina-turing /> }
            @case ('programa-armazenado') { <app-programa-armazenado /> }
            @case ('camadas-gnu-linux') { <app-camadas-gnu-linux /> }
            @case ('jvm') { <app-jvm /> }
            @case ('fluxo-pix') { <app-fluxo-pix /> }
            @case ('fluxo-llm') { <app-fluxo-llm /> }
            @case ('cpf-digitos') { <app-cpf-digitos /> }
            @case ('recursao') { <app-recursao /> }
            @case ('atencao') { <app-atencao /> }
            @default {
              @if (diagramas[b.nome]) { <app-diagrama [nome]="b.nome" /> }
            }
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
  protected readonly diagramas = DIAGRAMAS;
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
