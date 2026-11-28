import { Component } from '@angular/core';

/** Ilustracao original do heroi: um monitor CRT generico com janelas de codigo flutuando ao redor. */
@Component({
  selector: 'app-computador',
  template: `
    <svg viewBox="0 0 520 364" role="img"
         aria-label="Ilustração de um monitor antigo exibindo código, cercado por janelas de software flutuantes">
      <defs>
        <radialGradient id="brilho-tela" cx="50%" cy="45%" r="60%">
          <stop offset="0" stop-color="var(--cor-acento)" stop-opacity="0.35" />
          <stop offset="1" stop-color="var(--cor-acento)" stop-opacity="0" />
        </radialGradient>
      </defs>

      <!-- janelas flutuantes -->
      <g class="flutua a">
        <rect x="14" y="70" width="150" height="92" rx="8" class="janela" />
        <path d="M14 94h150" class="traco" />
        <circle cx="30" cy="82" r="3.5" class="ponto" />
        <circle cx="43" cy="82" r="3.5" class="ponto" />
        <rect x="28" y="108" width="70" height="6" rx="3" class="linha ac" />
        <rect x="28" y="122" width="110" height="6" rx="3" class="linha" />
        <rect x="28" y="136" width="52" height="6" rx="3" class="linha hist" />
      </g>
      <g class="flutua b">
        <rect x="372" y="30" width="134" height="84" rx="8" class="janela" />
        <path d="M372 54h134" class="traco" />
        <circle cx="388" cy="42" r="3.5" class="ponto" />
        <circle cx="401" cy="42" r="3.5" class="ponto" />
        <text x="386" y="86" class="codigo">01001000 01101001</text>
        <text x="386" y="102" class="codigo hist">{{ '{' }} … {{ '}' }}</text>
      </g>
      <g class="flutua c">
        <rect x="392" y="262" width="118" height="82" rx="8" class="janela" />
        <path d="M392 286h118" class="traco" />
        <circle cx="408" cy="274" r="3.5" class="ponto" />
        <rect x="406" y="298" width="88" height="6" rx="3" class="linha ac" />
        <rect x="406" y="312" width="64" height="6" rx="3" class="linha" />
        <rect x="406" y="326" width="76" height="6" rx="3" class="linha" />
      </g>

      <!-- monitor -->
      <g class="monitor">
        <rect x="132" y="70" width="256" height="224" rx="26" class="corpo" />
        <rect x="152" y="90" width="216" height="168" rx="16" class="tela" />
        <rect x="152" y="90" width="216" height="168" rx="16" fill="url(#brilho-tela)" />
        <text x="170" y="122" class="codigo ac">$ museu --abrir historia</text>
        <text x="170" y="146" class="codigo">function memoria() {{ '{' }}</text>
        <text x="186" y="168" class="codigo hist">return 1950;</text>
        <text x="170" y="190" class="codigo">{{ '}' }}</text>
        <rect x="170" y="206" width="9" height="16" class="cursor" />
        <rect x="170" y="238" width="120" height="5" rx="2.5" class="linha" />
        <circle cx="352" cy="276" r="4" class="led" />
        <rect x="190" y="266" width="86" height="6" rx="3" class="grade-botoes" />
        <rect x="196" y="294" width="128" height="20" rx="6" class="corpo" />
        <rect x="170" y="312" width="180" height="46" rx="10" class="corpo" />
        <path d="M200 334h120" class="traco" />
      </g>
    </svg>
  `,
  styles: `
    :host {
      display: block;
    }

    svg {
      width: 100%;
      height: auto;
      overflow: visible;
    }

    .sombra {
      fill: color-mix(in srgb, var(--cor-texto) 10%, transparent);
    }

    .corpo {
      fill: var(--cor-superficie-2);
      stroke: var(--cor-borda-forte);
      stroke-width: 2;
    }

    .tela {
      fill: color-mix(in srgb, var(--cor-fundo) 92%, var(--cor-acento));
      stroke: var(--cor-acento);
      stroke-opacity: 0.5;
      stroke-width: 2;
    }

    .janela {
      fill: color-mix(in srgb, var(--cor-superficie) 88%, transparent);
      stroke: var(--cor-borda-forte);
      stroke-width: 1.5;
    }

    .traco {
      stroke: var(--cor-borda-forte);
      stroke-width: 1.5;
      fill: none;
    }

    .ponto {
      fill: var(--cor-borda-forte);
    }

    .linha {
      fill: color-mix(in srgb, var(--cor-suave) 55%, transparent);

      &.ac {
        fill: var(--cor-acento);
      }

      &.hist {
        fill: var(--cor-historia);
      }
    }

    .grade-botoes {
      fill: none;
    }

    .led {
      fill: var(--cor-historia);
    }

    .codigo {
      font-family: var(--fonte-codigo);
      font-size: 13px;
      fill: var(--cor-texto);

      &.ac {
        fill: var(--cor-acento);
      }

      &.hist {
        fill: var(--cor-historia);
      }
    }

    .cursor {
      fill: var(--cor-acento);
      animation: piscar 1.1s steps(2, start) infinite;
    }

    .flutua {
      animation: flutuar 7s ease-in-out infinite;
    }

    .b {
      animation-delay: -2.3s;
    }

    .c {
      animation-delay: -4.6s;
    }

    @keyframes flutuar {
      50% {
        transform: translateY(-9px);
      }
    }

    @keyframes piscar {
      to {
        visibility: hidden;
      }
    }
  `,
})
export class Computador {}
