import { Injectable, signal } from '@angular/core';

export type Tema = 'claro' | 'escuro';

/** Alternancia claro/escuro. O valor inicial vem do script em index.html (sem "flash"). */
@Injectable({ providedIn: 'root' })
export class TemaService {
  readonly tema = signal<Tema>(document.documentElement.dataset['tema'] === 'claro' ? 'claro' : 'escuro');

  alternar(): void {
    const novo: Tema = this.tema() === 'claro' ? 'escuro' : 'claro';
    this.tema.set(novo);
    document.documentElement.dataset['tema'] = novo;
    try {
      localStorage.setItem('museu.tema', novo);
    } catch {
      /* armazenamento indisponivel: a escolha vale so nesta visita */
    }
  }
}
