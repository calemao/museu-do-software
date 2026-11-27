import { HttpClient } from '@angular/common/http';
import { Injectable, inject } from '@angular/core';
import { firstValueFrom } from 'rxjs';
import { AlvoTipo, Sessao, TipoEvento } from './models';

const CHAVE_SESSAO = 'museu.sessao';

/**
 * Registra as interacoes do visitante (requisito de acompanhamento de uso).
 * O registro e anonimo e nunca atrapalha a navegacao: qualquer falha e ignorada.
 */
@Injectable({ providedIn: 'root' })
export class InteracaoService {
  private readonly http = inject(HttpClient);
  private sessao: Promise<string | null> | null = null;

  registrar(tipoEvento: TipoEvento, tela: string, alvoTipo?: AlvoTipo, alvoId?: string): void {
    void this.enviar(tipoEvento, tela, alvoTipo, alvoId);
  }

  private async enviar(
    tipoEvento: TipoEvento,
    tela: string,
    alvoTipo?: AlvoTipo,
    alvoId?: string,
  ): Promise<void> {
    try {
      const sessaoId = await this.garantirSessao();
      if (!sessaoId) {
        return;
      }
      await firstValueFrom(
        this.http.post('/api/interacoes', {
          sessaoId,
          tipoEvento,
          tela: tela.slice(0, 60),
          alvoTipo: alvoTipo ?? null,
          alvoId: alvoId ? alvoId.slice(0, 120) : null,
        }),
      );
    } catch {
      // o registro de uso e acessorio; a navegacao segue normalmente
    }
  }

  private garantirSessao(): Promise<string | null> {
    this.sessao ??= this.abrirSessao();
    return this.sessao;
  }

  private async abrirSessao(): Promise<string | null> {
    try {
      const guardada = sessionStorage.getItem(CHAVE_SESSAO);
      if (guardada) {
        return guardada;
      }
    } catch {
      // armazenamento indisponivel: segue com sessao apenas em memoria
    }
    try {
      const dispositivo = window.innerWidth < 768 ? 'mobile' : 'desktop';
      const criada = await firstValueFrom(
        this.http.post<Sessao>('/api/sessoes', { dispositivo }),
      );
      try {
        sessionStorage.setItem(CHAVE_SESSAO, criada.id);
      } catch {
        // idem
      }
      return criada.id;
    } catch {
      this.sessao = null; // tenta de novo na proxima interacao
      return null;
    }
  }
}
