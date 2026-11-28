import { Component, inject } from '@angular/core';
import { RouterLink } from '@angular/router';
import { InteracaoService } from '../core/interacao.service';

@Component({
  selector: 'app-sobre',
  imports: [RouterLink],
  template: `
    <p class="rotulo">Sobre o museu</p>
    <h1>Um arquivo vivo da história do software</h1>
    <p class="lead">
      O Museu do Software é um museu web responsivo, produzido como Projeto Integrador 2026/2 do curso de
      Engenharia de Software do SENAI FATESG (Abordagem 1, eixo Software).
    </p>

    <h2>Como o acervo é organizado</h2>
    <p>
      A história é dividida em cinco períodos: Primórdios (antes de 1950), Fundação (1950 a 1970), Expansão
      (1970 a 1990), Internet (1990 a 2010) e Era Digital e Inteligência Artificial (2010 até hoje). Em
      cada um há verbetes, pessoas e organizações, tecnologias e percursos guiados, e o recorte do que
      aconteceu no Brasil pode ser filtrado na <a routerLink="/linha-do-tempo" [queryParams]="{ brasil: 1 }">linha do tempo</a>.
    </p>

    <h2>Critérios editoriais</h2>
    <ul>
      <li>O foco é a história do software. Itens de hardware aparecem apenas como “Contexto (hardware)”.</li>
      <li>Todo verbete aponta para ao menos uma fonte consultável; veja as <a routerLink="/referencias">referências</a>.</li>
      <li>Datas que ainda não foram confirmadas em fonte aparecem marcadas como não verificadas, em vez de estimadas.</li>
      <li>As ilustrações são originais e evocam cada época; não são registros históricos.</li>
    </ul>

    <h2>Privacidade</h2>
    <p>
      O museu registra, de forma anônima, quais telas e verbetes são abertos, para estudar o uso. Não há
      cadastro nem dados pessoais. Os números aparecem em <a routerLink="/uso">Uso do museu</a>.
    </p>

    <h2>Créditos técnicos</h2>
    <p>
      Front-end em Angular e TypeScript; API em Java com Spring Boot. Tipografia: Fraunces, Inter e
      JetBrains Mono, distribuídas sob a licença SIL Open Font License 1.1.
    </p>
  `,
})
export class SobrePagina {
  constructor() {
    inject(InteracaoService).registrar('ABRIR_TELA', 'sobre');
  }
}
