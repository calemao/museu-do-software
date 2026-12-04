import { provideHttpClient } from '@angular/common/http';
import { HttpTestingController, provideHttpClientTesting } from '@angular/common/http/testing';
import { TestBed } from '@angular/core/testing';
import { afterEach, beforeEach, describe, expect, it } from 'vitest';
import { InteracaoService } from './interacao.service';

/** Deixa as promessas pendentes do servico andarem um passo. */
const passo = () => new Promise((r) => setTimeout(r, 0));

describe('Registro de interacoes do visitante', () => {
  let servico: InteracaoService;
  let http: HttpTestingController;

  beforeEach(() => {
    sessionStorage.clear();
    TestBed.configureTestingModule({ providers: [provideHttpClient(), provideHttpClientTesting()] });
    servico = TestBed.inject(InteracaoService);
    http = TestBed.inject(HttpTestingController);
  });

  afterEach(() => {
    http.verify();
    TestBed.resetTestingModule();
  });

  it('cria uma unica sessao, mesmo com cliques simultaneos, e envia tipo, tela, alvo e sessao', async () => {
    servico.registrar('ABRIR_TELA', 'inicio');
    servico.registrar('ABRIR_EVENTO', 'evento', 'EVENTO', 'unix');
    await passo();

    const sessao = http.expectOne('/api/sessoes'); // expectOne falha se houver duas
    expect(sessao.request.method).toBe('POST');
    expect(['mobile', 'desktop']).toContain(sessao.request.body.dispositivo);
    sessao.flush({ id: 'sessao-1', iniciadaEm: '2026-12-03T10:00:00', dispositivo: 'desktop' });
    await passo();

    const enviados = http.match('/api/interacoes');
    expect(enviados.map((r) => r.request.body)).toEqual([
      { sessaoId: 'sessao-1', tipoEvento: 'ABRIR_TELA', tela: 'inicio', alvoTipo: null, alvoId: null },
      { sessaoId: 'sessao-1', tipoEvento: 'ABRIR_EVENTO', tela: 'evento', alvoTipo: 'EVENTO', alvoId: 'unix' },
    ]);
    enviados.forEach((r) => r.flush({}));
    expect(sessionStorage.getItem('museu.sessao')).toBe('sessao-1');
  });

  it('reaproveita a sessao guardada na aba sem criar outra', async () => {
    sessionStorage.setItem('museu.sessao', 'sessao-guardada');
    servico.registrar('BUSCAR', 'busca', 'BUSCA', 'cobol');
    await passo();

    http.expectNone('/api/sessoes');
    const req = http.expectOne('/api/interacoes');
    expect(req.request.body.sessaoId).toBe('sessao-guardada');
    req.flush({});
  });

  it('se a API estiver fora do ar, nao quebra a navegacao e tenta abrir a sessao de novo depois', async () => {
    servico.registrar('ABRIR_TELA', 'inicio');
    await passo();
    http.expectOne('/api/sessoes').flush('erro', { status: 503, statusText: 'Service Unavailable' });
    await passo();
    http.expectNone('/api/interacoes');

    servico.registrar('ABRIR_TELA', 'linha-do-tempo');
    await passo();
    http.expectOne('/api/sessoes').flush({ id: 'sessao-2', iniciadaEm: '2026-12-03T10:00:00', dispositivo: null });
    await passo();
    http.expectOne('/api/interacoes').flush({});
  });

  it('respeita os limites da API: tela com ate 60 e alvo com ate 120 caracteres', async () => {
    sessionStorage.setItem('museu.sessao', 's');
    servico.registrar('ABRIR_FONTE', 't'.repeat(80), 'EVENTO', 'a'.repeat(200));
    await passo();
    const req = http.expectOne('/api/interacoes');
    expect(req.request.body.tela.length).toBe(60);
    expect(req.request.body.alvoId.length).toBe(120);
    req.flush({});
  });
});
