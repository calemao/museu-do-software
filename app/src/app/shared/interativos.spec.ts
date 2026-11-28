import { Type } from '@angular/core';
import { TestBed } from '@angular/core/testing';
import { describe, expect, it } from 'vitest';
import { CamadasGnuLinux } from './camadas-gnu-linux';
import { FluxoLlm } from './fluxo-llm';
import { FluxoPix } from './fluxo-pix';
import { Jvm } from './jvm';
import { TextoRico } from './texto-rico';
import { provideRouter } from '@angular/router';
import { Atencao } from './atencao';
import { CpfDigitos, digitoCpf } from './cpf-digitos';
import { Diagrama } from './diagrama';
import { DIAGRAMAS } from './diagramas';
import { Recursao } from './recursao';

function montar<T>(tipo: Type<T>) {
  const f = TestBed.configureTestingModule({ providers: [provideRouter([])] }).createComponent(tipo);
  f.detectChanges();
  return { f, el: f.nativeElement as HTMLElement };
}

const botao = (el: HTMLElement, texto: string) =>
  [...el.querySelectorAll('button')].find((b) => b.textContent?.includes(texto)) as HTMLButtonElement;

describe('interativos dos verbetes', () => {
  it('camadas GNU/Linux: troca a descrição e compara com o Android', async () => {
    const { f, el } = montar(CamadasGnuLinux);
    expect(el.querySelector('.descricao')?.textContent).toContain('Kernel Linux');
    botao(el, 'Ferramentas e bibliotecas GNU').click();
    f.detectChanges();
    expect(el.querySelector('.descricao')?.textContent).toContain('glibc');
    botao(el, 'Comparar com o Android').click();
    f.detectChanges();
    expect(el.querySelector('.descricao')?.textContent).toContain('Bionic');
    expect(el.querySelector('.chave-distro')?.textContent).toContain('Android');
  });

  it('JVM: o mesmo bytecode roda em qualquer sistema', () => {
    const { f, el } = montar(Jvm);
    expect(el.querySelector('.listagem')?.textContent).toContain('iadd');
    botao(el, 'JVM para Linux').click();
    f.detectChanges();
    expect(el.querySelector('.descricao')?.textContent).toContain('JVM para Linux executa o bytecode');
    expect(botao(el, 'JVM para Linux').getAttribute('aria-pressed')).toBe('true');
  });

  it('Pix: avança pelas seis etapas e recomeça', () => {
    const { f, el } = montar(FluxoPix);
    expect(el.querySelectorAll('.etapas button').length).toBe(6);
    for (let i = 0; i < 5; i++) {
      botao(el, 'Próxima etapa').click();
      f.detectChanges();
    }
    expect(el.querySelector('.descricao')?.textContent).toContain('Crédito ao recebedor');
    expect(el.querySelector('.ator.ativo')?.textContent).toContain('quem recebe');
    botao(el, 'Recomeçar').click();
    f.detectChanges();
    expect(el.querySelector('.descricao')?.textContent).toContain('Chave ou QR Code');
  });

  it('LLM: gera um token por vez até o fim da frase', () => {
    const { f, el } = montar(FluxoLlm);
    expect(el.textContent).toContain('ilustrativas');
    const gerar = botao(el, 'Gerar próximo token');
    for (let i = 0; i < 5; i++) {
      gerar.click();
      f.detectChanges();
    }
    const gerados = [...el.querySelectorAll('.token.gerado')].map((t) => t.textContent);
    expect(gerados).toEqual(['·Banco', '·Central', '·do', '·Brasil', '.']);
    expect(gerar.disabled).toBe(true);
  });

  it('texto rico monta o interativo pelo nome', () => {
    const f = TestBed.configureTestingModule({ providers: [provideRouter([])] }).createComponent(TextoRico);
    f.componentRef.setInput('texto', 'Antes.\n\n[[interativo fluxo-pix]]\n\n[[interativo jvm]]');
    f.componentRef.setInput('midias', []);
    f.detectChanges();
    const el = f.nativeElement as HTMLElement;
    expect(el.querySelector('app-fluxo-pix')).not.toBeNull();
    expect(el.querySelector('app-jvm')).not.toBeNull();
  });
});

describe('ilustrações e interativos novos', () => {
  it('dígitos do CPF: o número fictício 123.456.789 gera 09', () => {
    expect(digitoCpf([1, 2, 3, 4, 5, 6, 7, 8, 9]).digito).toBe(0);
    expect(digitoCpf([1, 2, 3, 4, 5, 6, 7, 8, 9, 0]).digito).toBe(9);
    const { f, el } = montar(CpfDigitos);
    expect(el.querySelector('.cpf')?.textContent).toBe('123.456.789-09');
    const campo = el.querySelector('input') as HTMLInputElement;
    campo.value = '11144477';
    campo.dispatchEvent(new Event('input'));
    f.detectChanges();
    expect(el.querySelector('.descricao')?.textContent).toContain('Faltam 1');
  });

  it('recursão: empilha até fatorial(1) e devolve 24', () => {
    const { f, el } = montar(Recursao);
    const passo = botao(el, 'Próximo passo');
    for (let i = 0; i < 4; i++) {
      passo.click();
      f.detectChanges();
    }
    expect(el.querySelectorAll('.quadro').length).toBe(4);
    for (let i = 0; i < 4; i++) {
      passo.click();
      f.detectChanges();
    }
    expect(el.querySelector('.descricao')?.textContent).toContain('fatorial(4) = 24');
    expect(passo.disabled).toBe(true);
  });

  it('atenção: "ela" olha principalmente para "caixa"', () => {
    const { el } = montar(Atencao);
    expect(el.querySelector('.descricao')?.textContent).toContain('"caixa"');
  });

  it('diagrama: todos os registrados abrem e navegam', () => {
    for (const nome of Object.keys(DIAGRAMAS)) {
      const f = TestBed.configureTestingModule({ providers: [provideRouter([])] }).createComponent(Diagrama);
      f.componentRef.setInput('nome', nome);
      f.detectChanges();
      const el = f.nativeElement as HTMLElement;
      expect(el.querySelector('h3')?.textContent, nome).toBe(DIAGRAMAS[nome].titulo);
      const pecas = el.querySelectorAll<HTMLButtonElement>('.peca');
      expect(pecas.length, nome).toBe(DIAGRAMAS[nome].abas[0].etapas.length);
      pecas[pecas.length - 1].click();
      f.detectChanges();
      const ultima = DIAGRAMAS[nome].abas[0].etapas.at(-1)!;
      expect(el.querySelector('.descricao')?.textContent, nome).toContain(ultima.texto.slice(0, 20));
      TestBed.resetTestingModule();
    }
  });

  it('diagrama com abas troca o conteúdo', () => {
    const f = TestBed.configureTestingModule({ providers: [provideRouter([])] }).createComponent(Diagrama);
    f.componentRef.setInput('nome', 'container-vm');
    f.detectChanges();
    const el = f.nativeElement as HTMLElement;
    botao(el, 'Contêiner').click();
    f.detectChanges();
    expect(el.textContent).toContain('Kernel do hospedeiro');
  });
});
