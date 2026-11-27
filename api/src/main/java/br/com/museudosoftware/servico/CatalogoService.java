package br.com.museudosoftware.servico;

import br.com.museudosoftware.dto.Dtos.EixoDto;
import br.com.museudosoftware.dto.Dtos.EventoDetalheDto;
import br.com.museudosoftware.dto.Dtos.EventoResumoDto;
import br.com.museudosoftware.dto.Dtos.PeriodoDto;
import br.com.museudosoftware.repositorio.EixoRepository;
import br.com.museudosoftware.repositorio.EventoRepository;
import br.com.museudosoftware.repositorio.PeriodoRepository;
import java.util.List;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@Transactional(readOnly = true)
public class CatalogoService {

    private final EixoRepository eixos;
    private final PeriodoRepository periodos;
    private final EventoRepository eventos;

    public CatalogoService(EixoRepository eixos, PeriodoRepository periodos, EventoRepository eventos) {
        this.eixos = eixos;
        this.periodos = periodos;
        this.eventos = eventos;
    }

    public List<EixoDto> listarEixos() {
        return eixos.findAll(Sort.by("nome")).stream().map(EixoDto::de).toList();
    }

    public List<PeriodoDto> listarPeriodos() {
        return periodos.findAllByOrderByOrdemAsc().stream().map(PeriodoDto::de).toList();
    }

    public List<EventoResumoDto> listarEventosDoPeriodo(String periodoSlug) {
        periodos.findBySlug(periodoSlug)
                .orElseThrow(() -> new RecursoNaoEncontradoException("Periodo nao encontrado: " + periodoSlug));
        return eventos.findByPeriodoSlugOrderByAnoAscIdAsc(periodoSlug).stream()
                .map(EventoResumoDto::de).toList();
    }

    public List<EventoResumoDto> filtrarEventos(Boolean brasil, String eixoSlug) {
        return eventos.findAllByOrderByAnoAscIdAsc().stream()
                .filter(e -> brasil == null || e.isBrasil() == brasil)
                .filter(e -> eixoSlug == null || eixoSlug.isBlank() || e.getEixo().getSlug().equals(eixoSlug))
                .map(EventoResumoDto::de).toList();
    }

    public EventoDetalheDto buscarEvento(String slug) {
        return eventos.findBySlug(slug)
                .map(EventoDetalheDto::de)
                .orElseThrow(() -> new RecursoNaoEncontradoException("Evento nao encontrado: " + slug));
    }
}
