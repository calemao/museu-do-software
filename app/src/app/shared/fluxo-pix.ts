import { Component, computed, signal } from '@angular/core';

type Ator = 'pagador' | 'bc' | 'recebedor';

interface Etapa {
  ator: Ator;
  sistema: string;
  titulo: string;
  texto: string;
}

/** Fluxo simplificado de um Pix, conforme a descricao do SPI e do DICT publicada pelo Banco Central. */
const ETAPAS: Etapa[] = [
  { ator: 'pagador', sistema: 'App da instituição', titulo: 'Chave ou QR Code', texto: 'Quem paga digita a chave Pix do recebedor (CPF, CNPJ, e-mail, celular ou chave aleatória) ou lê um QR Code no aplicativo da sua instituição.' },
  { ator: 'bc', sistema: 'DICT', titulo: 'Consulta ao diretório', texto: 'A instituição do pagador consulta o DICT, no Banco Central, que traduz a chave nos dados da conta: instituição, agência, número e nome do titular.' },
  { ator: 'pagador', sistema: 'App da instituição', titulo: 'Confirmação', texto: 'O pagador vê o nome do recebedor, confere o valor e confirma, com a autenticação exigida pela sua instituição.' },
  { ator: 'bc', sistema: 'SPI via RSFN', titulo: 'Ordem de pagamento', texto: 'A instituição do pagador envia a ordem ao SPI, o sistema de liquidação do Banco Central, pela Rede do Sistema Financeiro Nacional.' },
  { ator: 'bc', sistema: 'SPI · Contas PI', titulo: 'Liquidação', texto: 'O SPI debita a Conta PI da instituição do pagador e credita a da instituição do recebedor, ambas mantidas no Banco Central. A liquidação é bruta, em tempo real e não pode ser desfeita pelo sistema.' },
  { ator: 'recebedor', sistema: 'App da instituição', titulo: 'Crédito ao recebedor', texto: 'A instituição do recebedor credita a conta do cliente, e pagador e recebedor são avisados. Tudo leva poucos segundos, a qualquer hora, inclusive em fins de semana e feriados.' },
];

const ATORES: { id: Ator; nome: string }[] = [
  { id: 'pagador', nome: 'Instituição de quem paga' },
  { id: 'bc', nome: 'Banco Central' },
  { id: 'recebedor', nome: 'Instituição de quem recebe' },
];

@Component({
  selector: 'app-fluxo-pix',
  template: `
    <section class="interativo" aria-labelledby="t-pix">
      <p class="rotulo">Siga o pagamento</p>
      <h3 id="t-pix">O caminho de um Pix em seis etapas</h3>
      <p class="explica">Use os botões ou toque numa etapa. O destaque mostra em qual participante o pagamento está.</p>

      <div class="atores" aria-hidden="true">
        @for (a of atores; track a.id) {
          <div class="ator" [class.ativo]="atual().ator === a.id" [class.bc]="a.id === 'bc'">
            <span class="nome">{{ a.nome }}</span>
            @if (a.id === 'bc') {<span class="sub">DICT · SPI</span>}
          </div>
        }
      </div>

      <ol class="etapas">
        @for (e of etapas; track $index) {
          <li>
            <button type="button" class="peca" [class.feita]="$index < indice()" [attr.aria-pressed]="$index === indice()"
                    [attr.aria-label]="'Etapa ' + ($index + 1) + ': ' + e.titulo" (click)="indice.set($index)">
              <span class="num">{{ $index + 1 }}</span>
              <span class="nome">{{ e.titulo }}</span>
              <span class="sub">{{ e.sistema }}</span>
            </button>
          </li>
        }
      </ol>

      <p class="descricao" aria-live="polite">
        <strong>{{ indice() + 1 }}. {{ atual().titulo }}.</strong> {{ atual().texto }}
      </p>

      <div class="botoes">
        <button type="button" class="botao secundario" (click)="indice.set(indice() - 1)" [disabled]="indice() === 0">Anterior</button>
        @if (indice() < etapas.length - 1) {
          <button type="button" class="botao" (click)="indice.set(indice() + 1)">Próxima etapa</button>
        } @else {
          <button type="button" class="botao" (click)="indice.set(0)">Recomeçar</button>
        }
      </div>
      <p class="nota">Fluxo simplificado, para fins didáticos. Valores e regras de segurança variam conforme a instituição.</p>
    </section>
  `,
  styleUrls: ['./interativo.scss', './fluxo-pix.scss'],
})
export class FluxoPix {
  protected readonly etapas = ETAPAS;
  protected readonly atores = ATORES;
  protected readonly indice = signal(0);
  protected readonly atual = computed(() => ETAPAS[this.indice()]);
}
