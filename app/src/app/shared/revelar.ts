import { Directive, ElementRef, OnDestroy, OnInit, inject } from '@angular/core';

/** Faz o elemento aparecer suavemente ao entrar na tela. Sem IntersectionObserver ou com movimento reduzido, ja nasce visivel. */
@Directive({ selector: '[appRevelar]' })
export class Revelar implements OnInit, OnDestroy {
  private readonly el = inject<ElementRef<HTMLElement>>(ElementRef).nativeElement;
  private observador?: IntersectionObserver;

  ngOnInit(): void {
    const reduzido = matchMedia('(prefers-reduced-motion: reduce)').matches;
    if (reduzido || typeof IntersectionObserver === 'undefined') {
      return;
    }
    this.el.classList.add('revelar');
    this.observador = new IntersectionObserver(
      (entradas) => {
        if (entradas.some((e) => e.isIntersecting)) {
          this.el.classList.add('visivel');
          this.observador?.disconnect();
        }
      },
      { rootMargin: '0px 0px -8% 0px', threshold: 0.05 },
    );
    this.observador.observe(this.el);
  }

  ngOnDestroy(): void {
    this.observador?.disconnect();
  }
}
