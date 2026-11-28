import { Component, inject, input, output } from '@angular/core';
import { RouterLink, RouterLinkActive } from '@angular/router';
import { BuscaGlobalService } from '../core/busca-global.service';

/**
 * Barra de navegacao inferior do celular, no estilo de aplicativo: os destinos principais ficam
 * ao alcance do polegar. Em telas a partir de 48rem ela some e o cabecalho assume a navegacao.
 */
@Component({
  selector: 'app-barra-app',
  imports: [RouterLink, RouterLinkActive],
  styleUrl: './barra-app.scss',
  template: `
<nav class="barra" aria-label="Navegação rápida">
  <a routerLink="/" routerLinkActive="ativo" [routerLinkActiveOptions]="{ exact: true }">
    <svg viewBox="0 0 24 24" aria-hidden="true" focusable="false"><path d="M4 10.5 12 4l8 6.5V20h-5.5v-5.5h-5V20H4z" /></svg>
    <span>Início</span>
  </a>
  <a routerLink="/linha-do-tempo" routerLinkActive="ativo">
    <svg viewBox="0 0 24 24" aria-hidden="true" focusable="false"><path d="M4.5 12.5a7.5 7.5 0 1 0 2.2-5.3" /><path d="M4 4.5v3.4h3.4" /><path d="M12 8v4.3l2.8 1.7" /></svg>
    <span>Linha do tempo</span>
  </a>
  <button type="button" (click)="busca.abrir()" aria-haspopup="dialog">
    <svg viewBox="0 0 24 24" aria-hidden="true" focusable="false"><circle cx="11" cy="11" r="6.5" /><path d="m20 20-4.2-4.2" /></svg>
    <span>Buscar</span>
  </button>
  <a routerLink="/exposicoes" routerLinkActive="ativo">
    <svg viewBox="0 0 24 24" aria-hidden="true" focusable="false"><path d="M5 19c3-1 3-5 7-6s4-5 7-6" /><circle cx="5" cy="19" r="1.8" /><circle cx="19" cy="7" r="1.8" /></svg>
    <span>Percursos</span>
  </a>
  <button type="button" aria-controls="menu-principal" [attr.aria-expanded]="menuAberto()" (click)="alternarMenu.emit()"
          [class.ativo]="menuAberto()">
    <svg viewBox="0 0 24 24" aria-hidden="true" focusable="false"><path d="M5 7h14M5 12h14M5 17h14" /></svg>
    <span>Mais</span>
  </button>
</nav>
  `,
})
export class BarraApp {
  protected readonly busca = inject(BuscaGlobalService);
  readonly menuAberto = input(false);
  readonly alternarMenu = output<void>();
}
