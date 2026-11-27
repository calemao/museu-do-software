package br.com.museudosoftware.servico;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

import br.com.museudosoftware.dominio.AlvoTipo;
import br.com.museudosoftware.dominio.Interacao;
import br.com.museudosoftware.dominio.TipoEvento;
import br.com.museudosoftware.dto.Dtos.InteracaoRequest;
import br.com.museudosoftware.dto.Dtos.InteracaoResponse;
import br.com.museudosoftware.repositorio.InteracaoRepository;
import br.com.museudosoftware.repositorio.SessaoRepository;
import java.time.Clock;
import java.time.Instant;
import java.time.LocalDateTime;
import java.time.ZoneId;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.ArgumentCaptor;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

@ExtendWith(MockitoExtension.class)
class InteracaoServiceTest {

    @Mock
    private SessaoRepository sessoes;

    @Mock
    private InteracaoRepository interacoes;

    private InteracaoService servico;

    @BeforeEach
    void preparar() {
        Clock relogioFixo = Clock.fixed(Instant.parse("2026-12-01T15:00:00Z"), ZoneId.of("UTC"));
        servico = new InteracaoService(sessoes, interacoes, relogioFixo);
    }

    @Test
    void registraInteracaoComDataEHoraDoRelogio() {
        when(sessoes.existsById("sessao-1")).thenReturn(true);
        when(interacoes.save(any(Interacao.class))).thenAnswer(chamada -> chamada.getArgument(0));

        InteracaoResponse resposta = servico.registrar(new InteracaoRequest(
                "sessao-1", TipoEvento.ABRIR_PERIODO, "periodo", AlvoTipo.PERIODO, "internet"));

        ArgumentCaptor<Interacao> capturado = ArgumentCaptor.forClass(Interacao.class);
        verify(interacoes).save(capturado.capture());
        assertEquals(LocalDateTime.of(2026, 12, 1, 15, 0), capturado.getValue().getOcorridoEm());
        assertEquals(TipoEvento.ABRIR_PERIODO, resposta.tipoEvento());
        assertEquals("internet", resposta.alvoId());
    }

    @Test
    void rejeitaInteracaoDeSessaoInexistente() {
        when(sessoes.existsById("fantasma")).thenReturn(false);

        assertThrows(RecursoNaoEncontradoException.class, () -> servico.registrar(new InteracaoRequest(
                "fantasma", TipoEvento.ABRIR_TELA, "inicio", null, null)));

        verify(interacoes, never()).save(any(Interacao.class));
    }
}
