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
    // cor da barra do navegador e da barra de status do app instalado acompanha o tema
    document.querySelector('meta[name="theme-color"]')?.setAttribute('content', novo === 'claro' ? '#f3f0ea' : '#0a0e13');
    try {
      localStorage.setItem('museu.tema', novo);
    } catch {
      /* armazenamento indisponivel: a escolha vale so nesta visita */
    }
  }
}
