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

export function mensagemDeErro(e: unknown): string {
  if (e instanceof HttpErrorResponse) {
    if (e.status === 0) {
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
