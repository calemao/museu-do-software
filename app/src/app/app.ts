import { Component, DestroyRef, inject, signal } from '@angular/core';
import { takeUntilDestroyed } from '@angular/core/rxjs-interop';
import { NavigationEnd, Router, RouterLink, RouterLinkActive, RouterOutlet } from '@angular/router';
import { filter } from 'rxjs';
import { BuscaGlobalService } from './core/busca-global.service';
import { TemaService } from './core/tema.service';
import { BuscaGlobal } from './shared/busca-global';

@Component({
  imports: [RouterOutlet, RouterLink, RouterLinkActive, BuscaGlobal],
  selector: 'app-root',
  styleUrl: './app.scss',
  templateUrl: './app.html',
})
export class App {
  private readonly router = inject(Router);
  protected readonly tema = inject(TemaService);
  protected readonly busca = inject(BuscaGlobalService);

  protected readonly menuAberto = signal(false);
  protected readonly rolou = signal(false);
  protected readonly exato = { paths: 'exact', queryParams: 'exact', fragment: 'ignored', matrixParams: 'ignored' } as const;

  constructor() {
    const destroyRef = inject(DestroyRef);

    let primeira = true;
    this.router.events
      .pipe(
        filter((e): e is NavigationEnd => e instanceof NavigationEnd),
        takeUntilDestroyed(destroyRef),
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

    // progresso de rolagem + cabecalho que fica solido ao rolar
    const aoRolar = () => {
      const raiz = document.documentElement;
      const max = raiz.scrollHeight - raiz.clientHeight;
      raiz.style.setProperty('--rolagem', String(max > 0 ? Math.min(1, raiz.scrollTop / max) : 0));
      this.rolou.set(raiz.scrollTop > 8);
    };
    addEventListener('scroll', aoRolar, { passive: true });
    destroyRef.onDestroy(() => removeEventListener('scroll', aoRolar));

    // iluminacao que acompanha o mouse nos cartoes (so ponteiro "mouse"; teclado/toque usam :focus-within)
    const aoMover = (e: PointerEvent) => {
      if (e.pointerType !== 'mouse') {
        return;
      }
      const cartao = (e.target as Element | null)?.closest?.<HTMLElement>('.cartao');
      if (cartao) {
        const r = cartao.getBoundingClientRect();
        cartao.style.setProperty('--mx', `${e.clientX - r.left}px`);
        cartao.style.setProperty('--my', `${e.clientY - r.top}px`);
      }
    };
    addEventListener('pointermove', aoMover, { passive: true });
    destroyRef.onDestroy(() => removeEventListener('pointermove', aoMover));
  }

  protected alternarMenu(): void {
    this.menuAberto.update((v) => !v);
  }
}
