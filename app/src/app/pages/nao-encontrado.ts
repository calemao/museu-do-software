import { Component } from '@angular/core';
import { RouterLink } from '@angular/router';

@Component({
  selector: 'app-nao-encontrado',
  imports: [RouterLink],
  template: `
    <h1>Página não encontrada</h1>
    <p class="lead">Esse caminho não existe no museu.</p>
    <p><a class="botao" routerLink="/">Voltar ao início</a></p>
  `,
})
export class NaoEncontradoPagina {}
