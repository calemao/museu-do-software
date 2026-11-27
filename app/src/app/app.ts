import { Component, DestroyRef, inject, signal } from '@angular/core';
import { takeUntilDestroyed } from '@angular/core/rxjs-interop';
import { NavigationEnd, Router, RouterLink, RouterLinkActive, RouterOutlet } from '@angular/router';
import { filter } from 'rxjs';

@Component({
  imports: [RouterOutlet, RouterLink, RouterLinkActive],
  selector: 'app-root',
  styleUrl: './app.scss',
  templateUrl: './app.html',
})
export class App {
  private readonly router = inject(Router);

  protected readonly menuAberto = signal(false);

  constructor() {
    let primeira = true;
    this.router.events
      .pipe(
        filter((e): e is NavigationEnd => e instanceof NavigationEnd),
        takeUntilDestroyed(inject(DestroyRef)),
      )
      .subscribe(() => {
        this.menuAberto.set(false);
        if (primeira) {
          primeira = false;
          return;
        }
        // leva o foco ao conteudo apos trocar de pagina (leitores de tela e teclado)
        document.getElementById('conteudo')?.focus({ preventScroll: true });
      });
  }

  protected alternarMenu(): void {
    this.menuAberto.update((v) => !v);
  }
}
