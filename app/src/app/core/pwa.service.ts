import { ApplicationRef, DestroyRef, Injectable, inject, signal } from '@angular/core';
import { SwUpdate, VersionReadyEvent } from '@angular/service-worker';
import { filter, first } from 'rxjs';

/** Evento que o Chrome e o Edge disparam quando o site pode ser instalado (ainda fora do TypeScript padrao). */
interface EventoInstalacao extends Event {
  prompt(): Promise<void>;
  readonly userChoice: Promise<{ outcome: 'accepted' | 'dismissed' }>;
}

const SEIS_HORAS = 6 * 60 * 60 * 1000;

/**
 * Comportamento de aplicativo instalavel (PWA): conexao, atualizacao e instalacao.
 * Nada aqui interrompe o visitante: os avisos sao discretos e a instalacao so acontece quando ele pede.
 */
@Injectable({ providedIn: 'root' })
export class PwaService {
  private readonly swUpdate = inject(SwUpdate);
  private eventoInstalacao: EventoInstalacao | null = null;

  /** Ha conexao com a internet (segundo o navegador). */
  readonly online = signal(navigator.onLine);
  /** Uma versao nova do museu ja foi baixada e entra ao recarregar. */
  readonly atualizacaoPronta = signal(false);
  /** O navegador ofereceu a instalacao (Chrome, Edge e Android). */
  readonly podeInstalar = signal(false);
  /** O museu esta aberto como aplicativo instalado. */
  readonly instalado = signal(this.emModoAplicativo());
  /** iPhone ou iPad: a instalacao e manual, pelo menu Compartilhar do Safari. */
  readonly ios = /iphone|ipad|ipod/i.test(navigator.userAgent) || (navigator.platform === 'MacIntel' && navigator.maxTouchPoints > 1);

  constructor() {
    const destroyRef = inject(DestroyRef);
    const ouvir = (alvo: EventTarget, nome: string, fn: (e: Event) => void) => {
      alvo.addEventListener(nome, fn);
      destroyRef.onDestroy(() => alvo.removeEventListener(nome, fn));
    };

    ouvir(window, 'online', () => this.online.set(true));
    ouvir(window, 'offline', () => this.online.set(false));
    ouvir(window, 'beforeinstallprompt', (e) => {
      e.preventDefault(); // sem o banner automatico do navegador; o convite fica no menu e na pagina Sobre
      this.eventoInstalacao = e as EventoInstalacao;
      this.podeInstalar.set(true);
    });
    ouvir(window, 'appinstalled', () => {
      this.eventoInstalacao = null;
      this.podeInstalar.set(false);
      this.instalado.set(true);
    });

    if (this.swUpdate.isEnabled) {
      this.swUpdate.versionUpdates
        .pipe(filter((e): e is VersionReadyEvent => e.type === 'VERSION_READY'))
        .subscribe(() => this.atualizacaoPronta.set(true));
      // cache corrompido ou versao removida do servidor: a unica saida segura e recarregar
      this.swUpdate.unrecoverable.subscribe(() => location.reload());

      // procura versao nova quando o app estabiliza, a cada seis horas e ao voltar para a aba
      const verificar = () => void this.swUpdate.checkForUpdate().catch(() => undefined);
      inject(ApplicationRef)
        .isStable.pipe(first((estavel) => estavel))
        .subscribe(() => {
          const id = setInterval(verificar, SEIS_HORAS);
          destroyRef.onDestroy(() => clearInterval(id));
        });
      ouvir(document, 'visibilitychange', () => {
        if (document.visibilityState === 'visible') {
          verificar();
        }
      });
    }
  }

  /** Abre o dialogo de instalacao do navegador. */
  async instalar(): Promise<void> {
    const evento = this.eventoInstalacao;
    if (!evento) {
      return;
    }
    await evento.prompt();
    const escolha = await evento.userChoice;
    if (escolha.outcome === 'accepted') {
      this.podeInstalar.set(false);
    }
    this.eventoInstalacao = null;
  }

  /** Troca para a versao nova e recarrega a pagina atual. */
  async atualizar(): Promise<void> {
    try {
      await this.swUpdate.activateUpdate();
    } finally {
      location.reload();
    }
  }

  private emModoAplicativo(): boolean {
    const nav = navigator as Navigator & { standalone?: boolean };
    // navegadores antigos (e o jsdom dos testes) nao tem matchMedia
    const standalone = typeof matchMedia === 'function' && matchMedia('(display-mode: standalone)').matches;
    return standalone || nav.standalone === true;
  }
}
