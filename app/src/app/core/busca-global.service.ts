import { Injectable, signal } from '@angular/core';

/** Controla a abertura do painel de busca (cabecalho, atalho Ctrl+K ou "/", campo da home). */
@Injectable({ providedIn: 'root' })
export class BuscaGlobalService {
  readonly aberta = signal(false);
  readonly termoInicial = signal('');

  abrir(termo = ''): void {
    this.termoInicial.set(termo);
    this.aberta.set(true);
  }

  fechar(): void {
    this.aberta.set(false);
  }
}
