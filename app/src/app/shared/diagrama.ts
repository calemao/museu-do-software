import { Component, computed, input, linkedSignal } from '@angular/core';
import { DIAGRAMAS, Etapa } from './diagramas';

/**
 * Ilustracao explicativa configuravel (fluxo, camadas, grade ou comparacao).
 * Funciona com mouse, toque e teclado; a descricao da etapa ativa e anunciada por aria-live.
 */
@Component({
  selector: 'app-diagrama',
  template: `
    @if (diagrama(); as d) {
      <section class="interativo" [attr.aria-labelledby]="idTitulo()">
        <p class="rotulo">{{ d.rotulo }}</p>
        <h3 [id]="idTitulo()">{{ d.titulo }}</h3>
        <p class="explica">{{ d.explica }}</p>

        @if (d.abas.length > 1) {
          <div class="abas" role="tablist" [attr.aria-label]="d.titulo">
            @for (a of d.abas; track a.nome; let i = $index) {
              <button type="button" role="tab" class="aba" [attr.aria-selected]="aba() === i" (click)="trocarAba(i)">{{ a.nome }}</button>
            }
          </div>
        }

        @switch (d.modo) {
          @case ('comparar') {
            <div class="comparar" role="list">
              <div class="linha cabecalho" aria-hidden="true">
                <span></span><span>{{ d.colunas?.[0] }}</span><span>{{ d.colunas?.[1] }}</span>
              </div>
              @for (e of etapas(); track e.nome; let i = $index) {
                <button type="button" class="linha peca" role="listitem" [attr.aria-pressed]="ativa() === i"
                        (click)="ativa.set(i)" (mouseenter)="ativa.set(i)" (focus)="ativa.set(i)">
                  <span class="nome">{{ e.nome }}</span>
                  <span class="lado esquerda">{{ e.esquerda }}</span>
                  <span class="lado direita">{{ e.direita }}</span>
                </button>
              }
            </div>
          }
          @default {
            <ol [class]="'etapas modo-' + d.modo">
              @for (e of etapas(); track e.nome; let i = $index; let ultimo = $last) {
                <li>
                  <button type="button" class="peca" [attr.aria-pressed]="ativa() === i" [class.feita]="d.modo === 'fluxo' && i < ativa()"
                          (click)="ativa.set(i)" (mouseenter)="ativa.set(i)" (focus)="ativa.set(i)">
                    @if (d.modo === 'fluxo') {<span class="num">{{ i + 1 }}</span>}
                    <span class="nome">{{ e.nome }}</span>
                    @if (e.sub) {<span class="sub">{{ e.sub }}</span>}
                  </button>
                  @if (d.modo === 'fluxo' && !ultimo) {<span class="seta" aria-hidden="true">→</span>}
                </li>
              }
            </ol>
          }
        }

        @if (atual(); as e) {
          <div class="descricao" aria-live="polite">
            <p><strong>{{ e.nome }}.</strong> {{ e.texto }}</p>
            @if (e.codigo) {<pre class="codigo-etapa">{{ e.codigo }}</pre>}
          </div>
        }

        @if (d.modo === 'fluxo') {
          <div class="botoes">
            <button type="button" class="botao secundario" (click)="mover(-1)" [disabled]="ativa() === 0">Anterior</button>
            @if (ativa() < etapas().length - 1) {
              <button type="button" class="botao" (click)="mover(1)">Próxima etapa</button>
            } @else {
              <button type="button" class="botao" (click)="ativa.set(0)">Recomeçar</button>
            }
          </div>
        }
        @if (d.nota) {<p class="nota">{{ d.nota }}</p>}
      </section>
    }
  `,
  styleUrls: ['./interativo.scss', './diagrama.scss'],
})
export class Diagrama {
  readonly nome = input.required<string>();
  protected readonly diagrama = computed(() => DIAGRAMAS[this.nome()]);
  protected readonly idTitulo = computed(() => 't-diagrama-' + this.nome());
  protected readonly aba = linkedSignal({ source: this.nome, computation: () => 0 });
  protected readonly etapas = computed<Etapa[]>(() => this.diagrama()?.abas[this.aba()]?.etapas ?? []);
  protected readonly ativa = linkedSignal({ source: this.etapas, computation: () => 0 });
  protected readonly atual = computed(() => this.etapas()[this.ativa()]);

  protected trocarAba(i: number): void {
    this.aba.set(i);
  }

  protected mover(delta: number): void {
    const n = this.etapas().length;
    this.ativa.set(Math.min(n - 1, Math.max(0, this.ativa() + delta)));
  }
}
