import { HttpErrorResponse } from '@angular/common/http';
import { TestBed } from '@angular/core/testing';
import { SwUpdate } from '@angular/service-worker';
import { Subject } from 'rxjs';
import { afterEach, describe, expect, it, vi } from 'vitest';
import { MENSAGEM_OFFLINE, mensagemDeErro } from './estado';
import { PwaService } from './pwa.service';

/** SwUpdate de mentira: no teste nao ha service worker registrado. */
function swFalso(habilitado = false) {
  return { isEnabled: habilitado, versionUpdates: new Subject(), unrecoverable: new Subject(), checkForUpdate: vi.fn(), activateUpdate: vi.fn() };
}

function criar() {
  TestBed.configureTestingModule({ providers: [{ provide: SwUpdate, useValue: swFalso() }] });
  return TestBed.inject(PwaService);
}

describe('PWA: conexao e instalacao', () => {
  afterEach(() => TestBed.resetTestingModule());

  it('acompanha os eventos de conexao do navegador', () => {
    const pwa = criar();
    window.dispatchEvent(new Event('offline'));
    expect(pwa.online()).toBe(false);
    window.dispatchEvent(new Event('online'));
    expect(pwa.online()).toBe(true);
  });

  it('so oferece instalar quando o navegador permite, e abre o dialogo apenas a pedido', async () => {
    const pwa = criar();
    expect(pwa.podeInstalar()).toBe(false);

    const prompt = vi.fn().mockResolvedValue(undefined);
    const evento = Object.assign(new Event('beforeinstallprompt', { cancelable: true }), {
      prompt,
      userChoice: Promise.resolve({ outcome: 'accepted' as const }),
    });
    window.dispatchEvent(evento);

    expect(evento.defaultPrevented).toBe(true); // nada de banner automatico
    expect(pwa.podeInstalar()).toBe(true);
    expect(prompt).not.toHaveBeenCalled();

    await pwa.instalar();
    expect(prompt).toHaveBeenCalledOnce();
    expect(pwa.podeInstalar()).toBe(false);
  });

  it('marca como instalado quando o navegador confirma a instalacao', () => {
    const pwa = criar();
    window.dispatchEvent(new Event('appinstalled'));
    expect(pwa.instalado()).toBe(true);
    expect(pwa.podeInstalar()).toBe(false);
  });
});

describe('mensagens de erro com e sem conexao', () => {
  const erro = (status: number) => new HttpErrorResponse({ status, url: '/api/eventos/unix' });

  it('sem internet, explica que so as paginas ja visitadas funcionam', () => {
    expect(mensagemDeErro(erro(0), false)).toBe(MENSAGEM_OFFLINE);
    expect(mensagemDeErro(erro(504), false)).toBe(MENSAGEM_OFFLINE); // resposta do service worker sem cache
  });

  it('com internet, a falha e do servidor e nao da conexao do visitante', () => {
    expect(mensagemDeErro(erro(0), true)).toContain('servidor');
    expect(mensagemDeErro(erro(404), true)).toBe('Conteúdo não encontrado.');
  });
});
