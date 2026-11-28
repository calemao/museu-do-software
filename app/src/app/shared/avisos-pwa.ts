import { Component, effect, inject, signal } from '@angular/core';
import { PwaService } from '../core/pwa.service';

/**
 * Avisos discretos do aplicativo: sem conexao, conexao de volta e versao nova disponivel.
 * Ficam no rodape da tela (acima da barra de navegacao do celular) e nunca bloqueiam o conteudo.
 */
@Component({
  selector: 'app-avisos-pwa',
  styleUrl: './avisos-pwa.scss',
  template: `
    <div class="avisos" role="status" aria-live="polite">
      @if (!pwa.online()) {
        <p class="aviso offline">
          <span class="ponto" aria-hidden="true"></span>
          Sem conexão. As páginas já visitadas continuam disponíveis.
        </p>
      } @else if (voltou()) {
        <p class="aviso">
          <span class="ponto ok" aria-hidden="true"></span>
          Conexão restabelecida.
        </p>
      }
      @if (pwa.atualizacaoPronta() && !dispensada()) {
        <p class="aviso">
          <span>Há uma versão nova do museu.</span>
          <button type="button" class="acao" (click)="pwa.atualizar()">Atualizar</button>
          <button type="button" class="fechar" (click)="dispensada.set(true)" aria-label="Dispensar aviso de atualização">×</button>
        </p>
      }
    </div>
  `,
})
export class AvisosPwa {
  protected readonly pwa = inject(PwaService);
  protected readonly voltou = signal(false);
  protected readonly dispensada = signal(false);

  constructor() {
    let estavaOffline = false;
    let id: ReturnType<typeof setTimeout> | undefined;
    effect(() => {
      const online = this.pwa.online();
      if (!online) {
        estavaOffline = true;
        this.voltou.set(false);
      } else if (estavaOffline) {
        estavaOffline = false;
        this.voltou.set(true);
        clearTimeout(id);
        id = setTimeout(() => this.voltou.set(false), 4000);
      }
    });
  }
}
