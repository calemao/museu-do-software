import { HttpErrorResponse } from '@angular/common/http';
import { Observable, catchError, map, of, startWith } from 'rxjs';

/** Estado de uma carga remota, para a tela mostrar carregando, erro ou dados. */
export interface Estado<T> {
  carregando: boolean;
  erro: string | null;
  dados: T | null;
}

export function comEstado<T>(fonte: Observable<T>): Observable<Estado<T>> {
  return fonte.pipe(
    map((dados): Estado<T> => ({ carregando: false, erro: null, dados })),
    catchError((e: unknown) => of<Estado<T>>({ carregando: false, erro: mensagemDeErro(e), dados: null })),
    startWith<Estado<T>>({ carregando: true, erro: null, dados: null }),
  );
}

export const ESTADO_VAZIO: Estado<never> = { carregando: true, erro: null, dados: null };

export const MENSAGEM_OFFLINE =
  'Você está sem conexão, e esta página ainda não foi aberta neste aparelho. ' +
  'As páginas já visitadas continuam disponíveis; esta abre assim que a internet voltar.';

/**
 * Texto do erro para a tela. `online` vem de navigator.onLine; o parametro existe para o teste.
 * Sem rede, o service worker responde 504 quando a pagina nao esta no cache; sem service worker, o status e 0.
 */
export function mensagemDeErro(e: unknown, online: boolean = navigator.onLine): string {
  if (e instanceof HttpErrorResponse) {
    if ((e.status === 0 || e.status === 504) && !online) {
      return MENSAGEM_OFFLINE;
    }
    if (e.status === 0 || e.status === 504) {
      return 'Não foi possível falar com o servidor. Verifique se a API está em execução.';
    }
    if (e.status === 404) {
      return 'Conteúdo não encontrado.';
    }
    if (e.status === 400) {
      return 'Pedido inválido.';
    }
  }
  return 'Ocorreu um erro inesperado. Tente novamente.';
}
