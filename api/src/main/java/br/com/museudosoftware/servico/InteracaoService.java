package br.com.museudosoftware.servico;

import br.com.museudosoftware.dominio.Interacao;
import br.com.museudosoftware.dominio.Sessao;
import br.com.museudosoftware.dto.Dtos.EstatisticasDto;
import br.com.museudosoftware.dto.Dtos.InteracaoRequest;
import br.com.museudosoftware.dto.Dtos.InteracaoResponse;
import br.com.museudosoftware.dto.Dtos.SessaoRequest;
import br.com.museudosoftware.dto.Dtos.SessaoResponse;
import br.com.museudosoftware.repositorio.InteracaoRepository;
import br.com.museudosoftware.repositorio.SessaoRepository;
import java.time.Clock;
import java.time.LocalDateTime;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class InteracaoService {

    private final SessaoRepository sessoes;
    private final InteracaoRepository interacoes;
    private final Clock relogio;

    public InteracaoService(SessaoRepository sessoes, InteracaoRepository interacoes, Clock relogio) {
        this.sessoes = sessoes;
        this.interacoes = interacoes;
        this.relogio = relogio;
    }

    @Transactional
    public SessaoResponse iniciarSessao(SessaoRequest pedido) {
        String dispositivo = pedido == null ? null : pedido.dispositivo();
        Sessao sessao = new Sessao(UUID.randomUUID().toString(), agora(), dispositivo);
        return SessaoResponse.de(sessoes.save(sessao));
    }

    @Transactional
    public InteracaoResponse registrar(InteracaoRequest pedido) {
        if (!sessoes.existsById(pedido.sessaoId())) {
            throw new RecursoNaoEncontradoException("Sessao nao encontrada: " + pedido.sessaoId());
        }
        Interacao interacao = new Interacao(pedido.sessaoId(), pedido.tipoEvento(), pedido.tela(),
                pedido.alvoTipo(), pedido.alvoId(), agora());
        return InteracaoResponse.de(interacoes.save(interacao));
    }

    @Transactional(readOnly = true)
    public EstatisticasDto estatisticas() {
        return new EstatisticasDto(sessoes.count(), interacoes.count(),
                paraMapa(interacoes.contarPorTipoEvento()), paraMapa(interacoes.contarPorTela()));
    }

    private LocalDateTime agora() {
        return LocalDateTime.now(relogio);
    }

    private static Map<String, Long> paraMapa(List<Object[]> linhas) {
        Map<String, Long> mapa = new LinkedHashMap<>();
        for (Object[] linha : linhas) {
            mapa.put(String.valueOf(linha[0]), ((Number) linha[1]).longValue());
        }
        return mapa;
    }
}
