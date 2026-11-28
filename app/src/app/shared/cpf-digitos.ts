import { Component, computed, signal } from '@angular/core';

/** Calcula um digito verificador do CPF: soma ponderada, resto da divisao por 11. */
export function digitoCpf(digitos: number[]): { soma: number; resto: number; digito: number } {
  const pesoInicial = digitos.length + 1;
  const soma = digitos.reduce((s, d, i) => s + d * (pesoInicial - i), 0);
  const resto = soma % 11;
  return { soma, resto, digito: resto < 2 ? 0 : 11 - resto };
}

/** Demonstra o calculo dos dois digitos verificadores do CPF a partir de nove algarismos. */
@Component({
  selector: 'app-cpf-digitos',
  template: `
    <section class="interativo" aria-labelledby="t-cpf">
      <p class="rotulo">Experimente</p>
      <h3 id="t-cpf">Como são calculados os dígitos verificadores</h3>
      <p class="explica">Digite nove algarismos quaisquer. O exemplo usa um número fictício.</p>

      <label class="campo">
        <span>Nove primeiros dígitos</span>
        <input type="text" inputmode="numeric" maxlength="9" autocomplete="off" [value]="base()"
               (input)="alterar($any($event.target).value)" aria-describedby="cpf-resultado" />
      </label>

      @if (completo()) {
        <ol class="passos">
          <li>
            <strong>1º dígito.</strong> Multiplique os nove algarismos pelos pesos 10, 9, 8... 2 e some:
            <code>{{ d1().soma }}</code>. Resto da divisão por 11: <code>{{ d1().resto }}</code>.
            {{ d1().resto < 2 ? 'Como o resto é menor que 2, o dígito é 0.' : 'O dígito é 11 menos o resto: ' + d1().digito + '.' }}
          </li>
          <li>
            <strong>2º dígito.</strong> Repita com os dez algarismos (incluindo o 1º dígito) e pesos 11... 2:
            soma <code>{{ d2().soma }}</code>, resto <code>{{ d2().resto }}</code>, dígito <code>{{ d2().digito }}</code>.
          </li>
        </ol>
      }

      <p id="cpf-resultado" class="descricao" aria-live="polite">
        @if (completo()) {
          CPF completo: <code class="cpf">{{ formatado() }}</code>. Troque um algarismo e veja os dígitos mudarem.
        } @else {
          Faltam {{ 9 - base().length }} algarismo(s).
        }
      </p>
      <p class="nota">Os dígitos verificadores detectam erros de digitação; não garantem que o CPF exista.</p>
    </section>
  `,
  styleUrls: ['./interativo.scss'],
  styles: `
    .campo { display: grid; gap: 0.3rem; max-width: 18rem; font-size: 0.9rem; }
    .campo input {
      padding: 0.55rem 0.75rem; border: 2px solid var(--cor-borda-forte); border-radius: var(--raio);
      background: var(--cor-fundo); color: var(--cor-texto); font-family: var(--fonte-codigo); font-size: 1.1rem; letter-spacing: 0.15em;
    }
    .campo input:focus-visible { outline: 3px solid var(--cor-foco); outline-offset: 2px; }
    .passos { margin: 1rem 0 0; padding-left: 1.25rem; display: grid; gap: 0.5rem; font-size: 0.92rem; }
    .cpf { font-size: 1rem; }
  `,
})
export class CpfDigitos {
  protected readonly base = signal('123456789');
  protected readonly completo = computed(() => /^\d{9}$/.test(this.base()));
  private readonly nove = computed(() => this.base().split('').map(Number));
  protected readonly d1 = computed(() => digitoCpf(this.nove()));
  protected readonly d2 = computed(() => digitoCpf([...this.nove(), this.d1().digito]));
  protected readonly formatado = computed(() => {
    const b = this.base();
    return `${b.slice(0, 3)}.${b.slice(3, 6)}.${b.slice(6, 9)}-${this.d1().digito}${this.d2().digito}`;
  });

  protected alterar(valor: string): void {
    this.base.set(valor.replace(/\D/g, '').slice(0, 9));
  }
}
