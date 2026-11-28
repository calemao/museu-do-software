import { Component, inject } from '@angular/core';
import { RouterLink } from '@angular/router';
import { InteracaoService } from '../core/interacao.service';
import { PwaService } from '../core/pwa.service';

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

    <h2 id="instalar">Instalar o museu no celular ou no computador</h2>
    @if (pwa.instalado()) {
      <p>O museu já está aberto como aplicativo neste aparelho.</p>
    } @else if (pwa.podeInstalar()) {
      <p>
        Este navegador permite instalar o museu como aplicativo: ele ganha um ícone na tela inicial e abre em
        janela própria, sem a barra do navegador.
      </p>
      <p><button type="button" class="botao" (click)="pwa.instalar()">Instalar o aplicativo</button></p>
    } @else if (pwa.ios) {
      <p>No iPhone e no iPad, a instalação é feita pelo Safari:</p>
      <ol>
        <li>Toque no botão Compartilhar (o quadrado com uma seta para cima).</li>
        <li>Escolha “Adicionar à Tela de Início”.</li>
        <li>Confirme em “Adicionar”. O museu passa a abrir em tela cheia, como um aplicativo.</li>
      </ol>
    } @else {
      <p>
        No Android, use o Chrome e escolha “Instalar app” ou “Adicionar à tela inicial” no menu de três pontos.
        No computador, o Chrome e o Edge mostram um ícone de instalação na barra de endereço. No iPhone, use o
        Safari, toque em Compartilhar e depois em “Adicionar à Tela de Início”.
      </p>
    }
    <p>
      Depois de aberto uma vez com internet, o museu guarda a própria interface no aparelho. As páginas que você
      já visitou continuam disponíveis sem conexão; as demais, a busca e os registros de uso precisam de
      internet, e as fotografias, que vêm de acervos externos, só aparecem com conexão.
    </p>

    <h2>Privacidade</h2>
    <p>
      O museu registra, de forma anônima, quais telas e verbetes são abertos, para estudar o uso. Não há
      cadastro nem dados pessoais. Os números aparecem em <a routerLink="/uso">Uso do museu</a>.
    </p>

    <h2>Créditos técnicos</h2>
    <p>
      Front-end em Angular e TypeScript, instalável como aplicativo (PWA); API em Java com Spring Boot. Tipografia: Fraunces, Inter e
      JetBrains Mono, distribuídas sob a licença SIL Open Font License 1.1.
    </p>
  `,
})
export class SobrePagina {
  protected readonly pwa = inject(PwaService);

  constructor() {
    inject(InteracaoService).registrar('ABRIR_TELA', 'sobre');
  }
}
