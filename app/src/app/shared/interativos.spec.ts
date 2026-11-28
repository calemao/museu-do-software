import { Type } from '@angular/core';
import { TestBed } from '@angular/core/testing';
import { describe, expect, it } from 'vitest';
import { CamadasGnuLinux } from './camadas-gnu-linux';
import { FluxoLlm } from './fluxo-llm';
import { FluxoPix } from './fluxo-pix';
import { Jvm } from './jvm';
import { TextoRico } from './texto-rico';
import { provideRouter } from '@angular/router';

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
